library just_audio_media_kit;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:just_audio_media_kit/just_audio_media_kit.dart';
import 'package:just_audio_platform_interface/just_audio_platform_interface.dart';
import 'package:logging/logging.dart';
import 'package:media_kit/media_kit.dart';
import 'src/set_property.dart';

/// An [AudioPlayerPlatform] which wraps `package:media_kit`'s [Player]
class MediaKitPlayer extends AudioPlayerPlatform {
  static const kErrorCode = 1;

  /// `package:media_kit`'s [Player]
  late final Player _player;

  /// The subscriptions that have to be disposed
  late final List<StreamSubscription> _streamSubscriptions;

  final _readyCompleter = Completer<void>();

  /// Completes when the player is ready
  Future<void> ready() => _readyCompleter.future;

  static final _logger = Logger('MediaKitPlayer');

  final _eventController = StreamController<PlaybackEventMessage>.broadcast();
  final _dataController = StreamController<PlayerDataMessage>.broadcast();

  ProcessingStateMessage _processingState = ProcessingStateMessage.idle;
  Duration _bufferedPosition = Duration.zero;
  Duration _position = Duration.zero;
  Duration? _duration;
  bool _playing = false;
  bool _mediaOpened = false;
  int? _errorCode;
  String? _errorMessage;
  Completer<Duration?>? _loadCompleter;

  /// The index that's currently playing
  int _currentIndex = 0;

  /// [LoadRequest.initialPosition] or [seek] request before [Player.play] was called and/or finished loading.
  Duration? _setPosition;

  /// Where a [seek] into another file should start it, read as that file loads.
  ({int index, Duration position})? _jumpTarget;

  /// Longest wait between reconnects, in seconds. Rides out about 25s in all,
  /// where mpv's own limit of 7 gives up after 11s.
  static const _reconnectDelayMax = 30;

  static const _endTolerance = Duration(seconds: 5);

  /// Where a stream last ended early. Ending there again means the length was
  /// wrong, it is only an estimate for some MP3s.
  ({int index, Duration position})? _lastCut;

  /// The last position played, mpv has moved on by the time a file ends.
  ({int index, Duration position, Duration duration})? _heard;

  /// The file a [load] or [seek] asked for, until it opens.
  int? _requestedIndex;

  /// mpv gave up on the stream, its events are ignored until a [load] or [seek].
  bool _streamLost = false;
  String _lostReason = '';

  Media? get _currentMedia {
    var medias = _player.state.playlist.medias;
    if (medias.isEmpty) return null;
    return medias[_player.state.playlist.index];
  }

  MediaKitPlayer(super.id) {
    _player = Player(
        configuration: PlayerConfiguration(
      pitch: JustAudioMediaKit.pitch,
      protocolWhitelist: JustAudioMediaKit.protocolWhitelist,
      title: JustAudioMediaKit.title,
      bufferSize: JustAudioMediaKit.bufferSize,
      logLevel: JustAudioMediaKit.mpvLogLevel,
      ready: () => _readyCompleter.complete(),
    ));

    if (JustAudioMediaKit.prefetchPlaylist) {
      setProperty(_player, 'prefetch-playlist', 'yes');
    }
    setProperty(_player, 'stream-lavf-o',
        'reconnect_delay_max=$_reconnectDelayMax');
    addLoadHook(_player, _onFileOpening);

    _streamSubscriptions = [
      _player.stream.duration.listen((duration) {
        if (_streamLost) return;
        if (_currentMedia?.extras?['overrideDuration'] != null) return;

        if (_setPosition != null && duration.inSeconds > 0) {
          unawaited(_player.seek(_setPosition!));
          _setPosition = null;
        }
        _updateDuration(duration);
        _updatePlaybackEvent();
      }),
      _player.stream.position.listen((position) {
        if (_streamLost) return;
        if (position > Duration.zero) {
          _heard = (
            index: _currentIndex,
            position: position,
            duration: _player.state.duration,
          );
        }
        _position = position;
        final start = _currentMedia?.start;
        if (start != null) _position -= start;
        if (_position < Duration.zero) _position = Duration.zero;
        _updatePlaybackEvent();
      }),
      _player.stream.buffering.listen((isBuffering) {
        if (_streamLost) return;
        final start = _currentMedia?.start;
        if (!isBuffering && start != null && _bufferedPosition <= start) {
          // Not ready yet, will be triggered by _player.stream.buffer
          return;
        }
        if (_processingState == ProcessingStateMessage.loading) {
          if (!isBuffering && _mediaOpened) {
            _processingState = ProcessingStateMessage.ready;
            if (_loadCompleter?.isCompleted != true) {
              _loadCompleter?.complete(_duration);
            }
          }
        } else if (_processingState != ProcessingStateMessage.completed ||
            isBuffering) {
          _processingState = isBuffering
              ? ProcessingStateMessage.buffering
              : ProcessingStateMessage.ready;
          if (_duration == null) {
            _updateDuration(_player.state.duration);
          }
        }
        _errorCode = null;
        _errorMessage = null;
        _updatePlaybackEvent();
      }),
      _player.stream.buffer.listen((buffer) {
        if (_streamLost) return;
        _bufferedPosition = buffer;
        // Detect ready for clipping audio source
        final start = _currentMedia?.start;
        if (!_player.state.buffering &&
            _mediaOpened &&
            start != null &&
            _bufferedPosition > start) {
          _processingState = ProcessingStateMessage.ready;
          if (_loadCompleter?.isCompleted != true) {
            _loadCompleter?.complete(_duration);
          }
        }
        _updatePlaybackEvent();
      }),
      _player.stream.volume.listen((volume) {
        _dataController.add(PlayerDataMessage(volume: volume / 100.0));
      }),
      _player.stream.completed.listen((completed) {
        if (_streamLost) return;
        if (completed && _checkEndedEarly()) {
          _loseStream('Stream ended early');
          return;
        }
        // False comes before the next file's index, the old one is still shown.
        if (completed) _bufferedPosition = _position = Duration.zero;
        if (completed &&
            // is at the end of the [Playlist]
            _currentIndex == _player.state.playlist.medias.length - 1 &&
            // is not looping (technically this shouldn't be fired if the player is looping)
            _player.state.playlistMode == PlaylistMode.none) {
          _processingState = ProcessingStateMessage.completed;
        }
        _errorCode = null;
        _errorMessage = null;

        _updatePlaybackEvent();
      }),
      _player.stream.error.listen((error) {
        _logger.severe('ERROR OCCURRED: $error');
        if (_streamLost) return;
        final errorUri = RegExp(r'Failed to open (.*)\.').firstMatch(error)?[1];
        if (errorUri != null && errorUri != _currentMedia?.uri) return;
        final loaded = _processingState == ProcessingStateMessage.ready ||
            _processingState == ProcessingStateMessage.buffering;
        // Absorb patch: mpv carries on after a failed reconnect or a bad packet.
        // Going idle here dropped the player while the app still showed playing.
        if (errorUri == null && (loaded || error.startsWith('tcp:'))) return;
        if (loaded) {
          _loseStream(error);
          return;
        }
        _processingState = ProcessingStateMessage.idle;
        _errorCode = kErrorCode;
        _errorMessage = error;
        _updatePlaybackEvent();
        if (_loadCompleter?.isCompleted == false) {
          _loadCompleter!.completeError(
              PlatformException(code: '$kErrorCode', message: error));
        }
      }),
      _player.stream.playlist.listen((playlist) {
        if (_streamLost || _movedOnEarly(playlist.index)) return;
        if (_currentIndex != playlist.index) {
          if (_currentIndex == _jumpTarget?.index) _jumpTarget = null;
          _bufferedPosition = _position = Duration.zero;
          _currentIndex = playlist.index;
        }
        _duration = _currentMedia?.extras?['overrideDuration'];
        _updatePlaybackEvent();
      }),
      _player.stream.playlistMode.listen((playlistMode) {
        _dataController.add(
            PlayerDataMessage(loopMode: _playlistModeToLoopMode(playlistMode)));
      }),
      _player.stream.pitch.listen((pitch) {
        _dataController.add(PlayerDataMessage(pitch: pitch));
      }),
      _player.stream.rate.listen((rate) {
        _dataController.add(PlayerDataMessage(speed: rate));
      }),
      _player.stream.log.listen((event) {
        // ignore: avoid_print
        print("MPV: [${event.level}] ${event.prefix}: ${event.text}");
      }),
    ];
  }

  /// Whether a dropped connection cut the stream off. mpv reports that as a
  /// normal end, so the length has to tell.
  bool _checkEndedEarly() {
    final heard = _heard;
    if (heard == null || heard.index >= _player.state.playlist.medias.length) {
      return false;
    }
    final media = _player.state.playlist.medias[heard.index];
    if (!media.uri.startsWith('http') || media.end != null) return false;
    if (heard.position >= heard.duration - _endTolerance) return false;
    final last = _lastCut;
    _lastCut = (index: heard.index, position: heard.position);
    return last == null ||
        last.index != heard.index ||
        (last.position - heard.position).abs() > const Duration(seconds: 2);
  }

  /// mpv takes a cut off file for a finished one and starts the next.
  bool _movedOnEarly(int index) {
    if (index == _requestedIndex || index != (_heard?.index ?? index) + 1) {
      return false;
    }
    if (!_checkEndedEarly()) {
      _heard = null;
      return false;
    }
    _loseStream('Stream ended early');
    return true;
  }

  /// Holds the spot and tells the app, which starts a fresh stream from there.
  void _loseStream(String reason) {
    _streamLost = true;
    _lostReason = reason;
    final heard = _heard;
    if (heard != null && heard.index == _currentIndex) {
      _position = heard.position - (_currentMedia?.start ?? Duration.zero);
    }
    _processingState = ProcessingStateMessage.buffering;
    _updatePlaybackEvent();
    unawaited(_player.pause());
    // The app's retry starts playing, so a paused one waits for [play].
    if (_playing) _reportLostStream();
  }

  // Worded like Android's error, which is what the app retries on.
  void _reportLostStream() => _eventController.addError(
      PlatformException(code: '0', message: 'Source error: $_lostReason'));

  Future<void> _onFileOpening(int index) async {
    if (!_streamLost && !_movedOnEarly(index)) {
      _heard = null;
      if (index == _requestedIndex) _requestedIndex = null;
    }
    await _applyJumpTarget(index);
  }

  // Kept after use: quick jumps load the same file twice, and the first load
  // must not use up the spot.
  Future<void> _applyJumpTarget(int index) async {
    final target = _jumpTarget;
    final position = target?.index == index ? target!.position : null;
    await setProperty(_player, 'start',
        position == null ? 'none' : '${position.inMilliseconds / 1000}');
  }

  void _updateDuration(Duration duration) {
    final start = _currentMedia?.start;
    final end = _currentMedia?.end;
    if (end != null) duration = end;
    if (start != null) duration -= start;
    _duration = duration;
  }

  PlaylistMode _loopModeToPlaylistMode(LoopModeMessage loopMode) {
    return switch (loopMode) {
      LoopModeMessage.off => PlaylistMode.none,
      LoopModeMessage.one => PlaylistMode.single,
      LoopModeMessage.all => PlaylistMode.loop,
    };
  }

  LoopModeMessage _playlistModeToLoopMode(PlaylistMode playlistMode) {
    return switch (playlistMode) {
      PlaylistMode.none => LoopModeMessage.off,
      PlaylistMode.single => LoopModeMessage.one,
      PlaylistMode.loop => LoopModeMessage.all,
    };
  }

  @override
  Stream<PlaybackEventMessage> get playbackEventMessageStream =>
      _eventController.stream;

  @override
  Stream<PlayerDataMessage> get playerDataMessageStream =>
      _dataController.stream;

  /// Updates the playback event
  void _updatePlaybackEvent() {
    _eventController.add(PlaybackEventMessage(
      processingState: _processingState,
      updateTime: DateTime.now(),
      updatePosition: _position,
      bufferedPosition: _bufferedPosition,
      duration: _duration,
      icyMetadata: null,
      currentIndex: _currentIndex,
      androidAudioSessionId: null,
      errorCode: _errorCode,
      errorMessage: _errorMessage,
    ));
  }

  @override
  Future<LoadResponse> load(LoadRequest request) async {
    _logger.finest('load(${request.toMap()})');
    _mediaOpened = false;
    _loadCompleter = Completer();
    _loadCompleter!.future.ignore();
    _jumpTarget = null;
    _streamLost = false;
    _heard = null;
    _currentIndex = request.initialIndex ?? 0;
    _requestedIndex = _currentIndex;
    _bufferedPosition = Duration.zero;
    _position = Duration.zero;
    _duration = null;
    _processingState = ProcessingStateMessage.loading;
    _errorCode = null;
    _errorMessage = null;
    _updatePlaybackEvent();

    if (request.audioSourceMessage is ConcatenatingAudioSourceMessage) {
      final audioSource =
          request.audioSourceMessage as ConcatenatingAudioSourceMessage;
      final playable = Playlist(
          audioSource.children.map(_convertAudioSourceIntoMediaKit).toList(),
          index: _currentIndex);

      await _player.open(playable, play: _playing);
    } else {
      final playable =
          _convertAudioSourceIntoMediaKit(request.audioSourceMessage);
      _logger.finest('playable is ${playable.toString()}');
      await _player.open(playable, play: _playing);
    }
    _mediaOpened = true;

    if (request.initialPosition != null) {
      _setPosition = _position = request.initialPosition!;
    }

    _updatePlaybackEvent();
    final duration = await _loadCompleter?.future;
    return LoadResponse(duration: duration);
  }

  @override
  Future<PlayResponse> play(PlayRequest request) async {
    _playing = true;
    if (_streamLost) {
      _reportLostStream();
    } else if (_mediaOpened) {
      await _player.play();
    }
    return PlayResponse();
  }

  @override
  Future<PauseResponse> pause(PauseRequest request) async {
    _playing = false;
    if (_mediaOpened) {
      await _player.pause();
    }
    return PauseResponse();
  }

  @override
  Future<SetVolumeResponse> setVolume(SetVolumeRequest request) {
    return _player
        .setVolume(request.volume * 100.0)
        .then((value) => SetVolumeResponse());
  }

  @override
  Future<SetSpeedResponse> setSpeed(SetSpeedRequest request) {
    return _player.setRate(request.speed).then((_) => SetSpeedResponse());
  }

  @override
  Future<SetPitchResponse> setPitch(SetPitchRequest request) =>
      _player.setPitch(request.pitch).then((_) => SetPitchResponse());

  @override
  Future<SetLoopModeResponse> setLoopMode(SetLoopModeRequest request) async {
    await _player.setPlaylistMode(_loopModeToPlaylistMode(request.loopMode));
    return SetLoopModeResponse();
  }

  @override
  Future<SetShuffleModeResponse> setShuffleMode(
      SetShuffleModeRequest request) async {
    bool shuffling = request.shuffleMode != ShuffleModeMessage.none;
    await _player.setShuffle(shuffling);

    _dataController.add(PlayerDataMessage(
        shuffleMode:
            shuffling ? ShuffleModeMessage.all : ShuffleModeMessage.none));
    return SetShuffleModeResponse();
  }

  @override
  Future<SeekResponse> seek(SeekRequest request) async {
    _logger.finest('seek(${request.toMap()})');
    final index = request.index;
    final medias = _player.state.playlist.medias;
    final moving = index != null && index != _player.state.playlist.index;
    final position = request.position;
    final wasLost = _streamLost;
    _streamLost = false;
    var nativePosition = position;
    var clipped = false;
    if (position != null) {
      final target = index != null && index >= 0 && index < medias.length
          ? medias[index]
          : _currentMedia;
      final start = target?.start;
      if (start != null) {
        nativePosition = position + start;
        clipped = true;
      }
    }

    // Absorb patch: a position applied straight after the jump is lost, the
    // old file is still open. Waiting for the new duration fails too, it is
    // never announced when both files are equally long. So the new file opens
    // at the position, with nothing heard from its top first. A clip has its
    // own start applied on load and still waits for the duration.
    if (moving) {
      _setPosition = null;
      _jumpTarget = null;
      _requestedIndex = index;
      if (nativePosition != null && nativePosition > Duration.zero) {
        if (clipped) {
          _setPosition = nativePosition;
        } else {
          _jumpTarget = (index: index, position: nativePosition);
        }
      }
    }
    if (index != null) {
      await _player.jump(index);
      if (!_playing) await _player.pause();
    }

    if (position != null) {
      _position = position;
      if (moving) {
        // Handled above, or the new file simply starts at its top.
      } else if (_player.state.duration.inSeconds > 0) {
        await _player.seek(nativePosition!);
      } else {
        _setPosition = nativePosition;
      }
    } else {
      _position = Duration.zero;
    }

    if (wasLost && _playing) await _player.play();

    // reset position on seek
    _updatePlaybackEvent();
    return SeekResponse();
  }

  @override
  Future<ConcatenatingInsertAllResponse> concatenatingInsertAll(
      ConcatenatingInsertAllRequest request) async {
    // _logger.fine('concatenatingInsertAll(${request.toMap()})');
    for (final source in request.children) {
      await _player.add(_convertAudioSourceIntoMediaKit(source));

      final length = _player.state.playlist.medias.length;

      if (length == 0 || length == 1) continue;

      if (request.index < (length - 1) && request.index >= 0) {
        await _player.move(length, request.index);
      }
    }

    return ConcatenatingInsertAllResponse();
  }

  @override
  Future<ConcatenatingRemoveRangeResponse> concatenatingRemoveRange(
      ConcatenatingRemoveRangeRequest request) async {
    for (var i = request.startIndex; i < request.endIndex; i++) {
      await _player.remove(request.startIndex);
    }

    return ConcatenatingRemoveRangeResponse();
  }

  @override
  Future<ConcatenatingMoveResponse> concatenatingMove(
      ConcatenatingMoveRequest request) {
    return _player
        .move(
            request.currentIndex,
            // not sure why, but apparently there's an underlying difference between just_audio's move implementation
            // and media_kit, so let's fix it
            request.currentIndex > request.newIndex
                ? request.newIndex
                : request.newIndex + 1)
        .then((_) => ConcatenatingMoveResponse());
  }

  /// Release the resources used by this player.
  Future<void> release() async {
    _logger.info('releasing player resources');
    _mediaOpened = false;
    await _player.dispose();
    // cancel all stream subscriptions
    for (final StreamSubscription subscription in _streamSubscriptions) {
      unawaited(subscription.cancel());
    }
    _streamSubscriptions.clear();
  }

  /// Converts an [AudioSourceMessage] into a [Media] for playback
  Media _convertAudioSourceIntoMediaKit(AudioSourceMessage audioSource) {
    switch (audioSource) {
      case final UriAudioSourceMessage uriSource:
        return Media(uriSource.uri, httpHeaders: audioSource.headers);

      // removed because it doesn't seem to be actually working.
      // Related media-kit issue: https://github.com/media-kit/media-kit/issues/28
      // case final SilenceAudioSourceMessage silenceSource:
      //   // from https://github.com/bleonard252/just_audio_mpv/blob/main/lib/src/mpv_player.dart#L137
      //   return Media(
      //     'av://lavfi:anullsrc=d=${silenceSource.duration.inMilliseconds}ms',
      //     extras: {'overrideDuration': silenceSource.duration},
      //   );

      case final ClippingAudioSourceMessage clippingSource:
        return Media(clippingSource.child.uri,
            start: clippingSource.start, end: clippingSource.end);

      default:
        throw UnsupportedError(
            '${audioSource.runtimeType} is currently not supported');
    }
  }
}
