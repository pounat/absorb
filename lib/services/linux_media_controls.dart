import 'dart:async';
import 'dart:convert';

import 'package:audio_service/audio_service.dart';
import 'package:dbus/dbus.dart';
import 'package:flutter/foundation.dart';

import 'audio_player_service.dart';

/// Exposes the existing player to Linux desktop media keys over MPRIS.
class LinuxMediaControls extends DBusObject {
  LinuxMediaControls(this._player, this._handler)
    : super(DBusObjectPath(_rootPath));

  static const _root = 'org.mpris.MediaPlayer2';
  static const _playerInterface = '$_root.Player';
  static const _busName = '$_root.com.barnabas.absorb';
  static const _rootPath = '/org/mpris/MediaPlayer2';
  static const _minimumRate = 0.5;
  static const _maximumRate = 5.0;
  static const _buttons = [
    'Play',
    'Pause',
    'PlayPause',
    'Stop',
    'Next',
    'Previous',
  ];
  static final _offset = DBusIntrospectArgument(
    DBusSignature('x'),
    DBusArgumentDirection.in_,
    name: 'Offset',
  );
  static final _track = DBusIntrospectArgument(
    DBusSignature('o'),
    DBusArgumentDirection.in_,
    name: 'TrackId',
  );
  static final _position = DBusIntrospectArgument(
    DBusSignature('x'),
    DBusArgumentDirection.in_,
    name: 'Position',
  );

  final AudioPlayerService _player;
  final AudioHandler _handler;
  Map<String, DBusValue> _lastPublished = {};
  int get _length =>
      (_player.totalDuration * Duration.microsecondsPerSecond).round();
  bool get _canSeek =>
      _player.hasBook &&
      _length > 0 &&
      _handler.playbackState.value.systemActions.contains(MediaAction.seek);

  Future<void> start() async {
    DBusClient? bus;
    try {
      bus = DBusClient.session();
      await bus.registerObject(this);
      final reply = await bus.requestName(
        _busName,
        flags: {DBusRequestNameFlag.doNotQueue},
      );
      if (reply != DBusRequestNameReply.primaryOwner) {
        await bus.close();
        return;
      }
      _player.addListener(_publish);
      _publish();
    } catch (error) {
      debugPrint('[MediaControls] MPRIS registration failed: $error');
      await bus?.close();
    }
  }

  DBusObjectPath get _trackId {
    final id = '${_player.currentItemId}:${_player.currentEpisodeId ?? ''}';
    final key = utf8
        .encode(id)
        .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
        .join();
    return DBusObjectPath('$_rootPath/track/$key');
  }

  Map<String, DBusValue> _properties(
    String interface, {
    bool includePosition = true,
  }) {
    if (interface == _root) {
      return {
        'Identity': const DBusString('Absorb'),
        'DesktopEntry': const DBusString('com.barnabas.absorb'),
        'CanQuit': const DBusBoolean(false),
        'CanRaise': const DBusBoolean(false),
        'HasTrackList': const DBusBoolean(false),
        'SupportedUriSchemes': DBusArray.string([]),
        'SupportedMimeTypes': DBusArray.string([]),
      };
    }
    final hasBook = _player.hasBook;
    final available = DBusBoolean(hasBook);
    return {
      'PlaybackStatus': DBusString(
        _player.isPlaying
            ? 'Playing'
            : hasBook
            ? 'Paused'
            : 'Stopped',
      ),
      'Metadata': DBusDict.stringVariant({
        if (hasBook) ...{
          'mpris:trackid': _trackId,
          'mpris:length': DBusInt64(_length),
          'xesam:title': DBusString(_player.currentTitle ?? ''),
          'xesam:artist': DBusArray.string([_player.currentAuthor ?? '']),
        },
      }),
      if (includePosition)
        'Position': DBusInt64(_player.position.inMicroseconds),
      'Rate': DBusDouble(_player.speed),
      'MinimumRate': const DBusDouble(_minimumRate),
      'MaximumRate': const DBusDouble(_maximumRate),
      'Volume': DBusDouble(_player.volume),
      'CanControl': const DBusBoolean(true),
      'CanPlay': available,
      'CanPause': available,
      'CanGoNext': available,
      'CanGoPrevious': available,
      'CanSeek': DBusBoolean(_canSeek),
    };
  }

  void _publish() {
    final properties = _properties(_playerInterface, includePosition: false);
    final changed = {
      for (final entry in properties.entries)
        if (_lastPublished[entry.key] != entry.value) entry.key: entry.value,
    };
    _lastPublished = properties;
    if (changed.isEmpty) return;
    unawaited(
      emitPropertiesChanged(
        _playerInterface,
        changedProperties: changed,
      ).catchError(
        (Object error) =>
            debugPrint('[MediaControls] MPRIS update failed: $error'),
      ),
    );
  }

  List<DBusIntrospectProperty> _introspectProperties(String interface) => [
    for (final entry in _properties(interface).entries)
      DBusIntrospectProperty(
        entry.key,
        entry.value.signature,
        access: entry.key == 'Rate' || entry.key == 'Volume'
            ? DBusPropertyAccess.readwrite
            : DBusPropertyAccess.read,
        annotations: [
          if (entry.key == 'Position')
            DBusIntrospectAnnotation(
              'org.freedesktop.DBus.Property.EmitsChangedSignal',
              'false',
            ),
        ],
      ),
  ];

  @override
  List<DBusIntrospectInterface> introspect() => [
    DBusIntrospectInterface(_root, properties: _introspectProperties(_root)),
    DBusIntrospectInterface(
      _playerInterface,
      methods: [
        for (final button in _buttons) DBusIntrospectMethod(button),
        DBusIntrospectMethod('Seek', args: [_offset]),
        DBusIntrospectMethod('SetPosition', args: [_track, _position]),
      ],
      signals: [
        DBusIntrospectSignal(
          'Seeked',
          args: [
            DBusIntrospectArgument(
              DBusSignature('x'),
              DBusArgumentDirection.out,
              name: 'Position',
            ),
          ],
        ),
      ],
      properties: _introspectProperties(_playerInterface),
    ),
  ];

  bool _isMpris(String interface) =>
      interface == _root || interface == _playerInterface;

  @override
  Future<DBusMethodResponse> getAllProperties(String interface) async =>
      _isMpris(interface)
      ? DBusGetAllPropertiesResponse(_properties(interface))
      : DBusMethodErrorResponse.unknownInterface();

  @override
  Future<DBusMethodResponse> getProperty(String interface, String name) async {
    if (!_isMpris(interface)) return DBusMethodErrorResponse.unknownInterface();
    final value = _properties(interface)[name];
    return value == null
        ? DBusMethodErrorResponse.unknownProperty()
        : DBusGetPropertyResponse(value);
  }

  @override
  Future<DBusMethodResponse> setProperty(
    String interface,
    String name,
    DBusValue value,
  ) async {
    if (!_isMpris(interface)) return DBusMethodErrorResponse.unknownInterface();
    if (interface != _playerInterface || (name != 'Rate' && name != 'Volume')) {
      return DBusMethodErrorResponse.propertyReadOnly();
    }
    if (value is! DBusDouble || !value.value.isFinite)
      return DBusMethodErrorResponse.invalidArgs();
    final number = value.value;
    if (_player.hasBook) {
      if (name == 'Volume') {
        await _player.setVolume(number.clamp(0.0, 1.0));
      } else if (number == 0) {
        await _handler.pause();
      } else if (number >= _minimumRate && number <= _maximumRate) {
        await _player.setSpeed(number);
      } else {
        return DBusMethodErrorResponse.invalidArgs();
      }
      _publish();
    }
    return DBusMethodSuccessResponse();
  }

  @override
  Future<DBusMethodResponse> handleMethodCall(DBusMethodCall methodCall) async {
    if (!_isMpris(methodCall.interface ?? '')) {
      return DBusMethodErrorResponse.unknownInterface();
    }
    final signature = switch (methodCall.name) {
      'Seek' => 'x',
      'SetPosition' => 'ox',
      _ when _buttons.contains(methodCall.name) => '',
      _ => null,
    };
    if (methodCall.interface != _playerInterface || signature == null) {
      return DBusMethodErrorResponse.unknownMethod();
    }
    if (methodCall.signature != DBusSignature(signature)) {
      return DBusMethodErrorResponse.invalidArgs();
    }
    if (!_player.hasBook) return DBusMethodSuccessResponse();

    switch (methodCall.name) {
      case 'Play':
        if (!_player.isPlaying) await _handler.play();
      case 'Pause':
        if (_player.isPlaying) await _handler.pause();
      case 'PlayPause':
        await (_player.isPlaying ? _handler.pause() : _handler.play());
      case 'Stop':
        await _player.stop();
      case 'Next':
        await _handler.fastForward();
        await _emitSeeked();
      case 'Previous':
        await _handler.rewind();
        await _emitSeeked();
      case 'Seek':
        final offset = Duration(
          microseconds: (methodCall.values.single as DBusInt64).value,
        );
        if (_canSeek) await _seek(_player.position + offset);
      case 'SetPosition':
        final position = (methodCall.values[1] as DBusInt64).value;
        if (_canSeek &&
            methodCall.values.first == _trackId &&
            position >= 0 &&
            position <= _length) {
          await _seek(Duration(microseconds: position));
        }
    }
    return DBusMethodSuccessResponse();
  }

  Future<void> _seek(Duration position) async {
    await _player.seekTo(
      Duration(microseconds: position.inMicroseconds.clamp(0, _length)),
    );
    await _emitSeeked();
  }

  Future<void> _emitSeeked() => emitSignal(_playerInterface, 'Seeked', [
    DBusInt64(_player.position.inMicroseconds),
  ]);
}
