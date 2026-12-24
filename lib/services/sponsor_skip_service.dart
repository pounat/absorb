import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'player_settings.dart';

enum SponsorSegmentKind { sponsor, introOutro, custom }

/// Describes how YouTube SponsorBlock and chapter timestamps align to a
/// podcast RSS audio file (accounting for dynamic pre-roll and post-roll ads).
class SponsorAlignment {
  final double preRollOffsetSeconds;
  final double postRollDurationSeconds;
  final bool isManualOverride;
  final double rawDeltaSeconds;

  const SponsorAlignment({
    this.preRollOffsetSeconds = 0.0,
    this.postRollDurationSeconds = 0.0,
    this.isManualOverride = false,
    this.rawDeltaSeconds = 0.0,
  });

  static const SponsorAlignment zero = SponsorAlignment();

  bool get hasShift => preRollOffsetSeconds.abs() >= 0.5;
}

class SponsorSegment {
  final double start;
  final double end;
  final String label;
  final SponsorSegmentKind kind;

  const SponsorSegment({
    required this.start,
    required this.end,
    required this.label,
    required this.kind,
  });

  double get duration => (end - start).clamp(0.0, double.infinity);

  String get key => '${start.toStringAsFixed(1)}-${end.toStringAsFixed(1)}';

  @override
  String toString() =>
      'SponsorSegment($start..$end, "$label", kind=${kind.name})';
}

/// Detects sponsor, ad, and optional intro/outro segments in podcast episodes
/// from embedded chapters and timestamped show-notes descriptions.
class SponsorSkipService {
  static final List<RegExp> _sponsorPatterns = [
    RegExp(r'\bsponsor(?:s|ed|ship|ing)?\b', caseSensitive: false),
    RegExp(
      r'\bad(?:s|vertisement|vertisements|vert|orial)?\b',
      caseSensitive: false,
    ),
    RegExp(
      r'\bad\s*[-–—]?\s*(?:break|read|spot|segment|block)\b',
      caseSensitive: false,
    ),
    RegExp(r'\bcommercials?\b', caseSensitive: false),
    RegExp(r'\b(?:pre|mid|post)\s*[-–—]?\s*roll\b', caseSensitive: false),
    RegExp(
      r'\bpaid\s+(?:partnership|promotion|promo|sponsor(?:ship)?)\b',
      caseSensitive: false,
    ),
    RegExp(
      r'\bpromo(?:\s+code|\s+break|\s+segment|tion)?\b',
      caseSensitive: false,
    ),
    RegExp(r'\bbrought\s+to\s+you\s+by\b', caseSensitive: false),
    RegExp(r'\bthanks\s+to\s+our\s+sponsor\b', caseSensitive: false),
    RegExp(r'\bword\s+from\s+our\s+sponsor\b', caseSensitive: false),
  ];

  static final RegExp _introOutroPattern = RegExp(
    r'\b(?:intro|introduction|opening|outro|closing|end\s+credits|credits)\b',
    caseSensitive: false,
  );

  static final RegExp _rangeLineRegex = RegExp(
    r'^\s*(?:[-*•]\s*)?[\[(]?((?:\d{1,2}:)?\d{1,2}:\d{2})[\])]?\s*(?:-|–|—|\bto\b)\s*[\[(]?((?:\d{1,2}:)?\d{1,2}:\d{2})[\])]?\s*[:\-–—|]?\s*(.+?)\s*$',
    caseSensitive: false,
  );

  static final RegExp _singleTimestampLineRegex = RegExp(
    r'^\s*(?:[-*•]\s*)?[\[(]?((?:\d{1,2}:)?\d{1,2}:\d{2})[\])]?\s*[:\-–—|]?\s*(.+?)\s*$',
  );

  static List<String> parseCustomKeywords(String raw) {
    if (raw.trim().isEmpty) return const [];
    return raw
        .split(RegExp(r'[,\n]+'))
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
  }

  static Future<bool> isEnabledForShow(String? showId) async {
    if (showId != null && showId.isNotEmpty) {
      final override =
          await PlayerSettings.getPodcastSponsorSkipOverride(showId);
      if (override != null) return override;
    }
    return PlayerSettings.getPodcastSponsorSkipEnabled();
  }

  static SponsorSegmentKind? classifyTitle(
    String title, {
    bool includeIntroOutro = false,
    List<String> customKeywords = const [],
  }) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return null;

    for (final pattern in _sponsorPatterns) {
      if (pattern.hasMatch(trimmed)) {
        return SponsorSegmentKind.sponsor;
      }
    }

    for (final kw in customKeywords) {
      final k = kw.trim();
      if (k.isEmpty) continue;
      final isWordLike = RegExp(r'^[\w\s]+$').hasMatch(k);
      if (isWordLike) {
        final re = RegExp(
          '\\b${RegExp.escape(k)}\\b',
          caseSensitive: false,
        );
        if (re.hasMatch(trimmed)) return SponsorSegmentKind.custom;
      } else if (trimmed.toLowerCase().contains(k.toLowerCase())) {
        return SponsorSegmentKind.custom;
      }
    }

    if (includeIntroOutro && _introOutroPattern.hasMatch(trimmed)) {
      return SponsorSegmentKind.introOutro;
    }

    return null;
  }

  static double? parseTimestampSeconds(String ts) {
    final parts = ts.trim().split(':');
    if (parts.length < 2 || parts.length > 3) return null;
    final nums = <int>[];
    for (final p in parts) {
      final n = int.tryParse(p);
      if (n == null || n < 0) return null;
      nums.add(n);
    }
    if (nums.length == 2) {
      if (nums[1] >= 60) return null;
      return (nums[0] * 60 + nums[1]).toDouble();
    }
    if (nums[1] >= 60 || nums[2] >= 60) return null;
    return (nums[0] * 3600 + nums[1] * 60 + nums[2]).toDouble();
  }

  static String _htmlToPlainLines(String html) {
    var text = html
        .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
        .replaceAll(
          RegExp(r'</(?:p|div|li|h[1-6]|tr)>', caseSensitive: false),
          '\n',
        )
        .replaceAll(RegExp(r'<[^>]+>'), ' ');
    text = text
        .replaceAll('&amp;', '&')
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&apos;', "'")
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&ndash;', '–')
        .replaceAll('&mdash;', '—');
    return text;
  }

  static List<SponsorSegment> extractFromChapters(
    List<dynamic> chapters, {
    double totalDuration = 0,
    bool includeIntroOutro = false,
    List<String> customKeywords = const [],
  }) {
    if (chapters.isEmpty) return const [];
    final out = <SponsorSegment>[];
    for (final raw in chapters) {
      if (raw is! Map) continue;
      final title = (raw['title'] as String?)?.trim() ?? '';
      final start = (raw['start'] as num?)?.toDouble() ?? 0.0;
      var end = (raw['end'] as num?)?.toDouble() ?? totalDuration;
      if (end <= 0 && totalDuration > 0) end = totalDuration;
      if (end <= start + 1.0) continue;

      final kind = classifyTitle(
        title,
        includeIntroOutro: includeIntroOutro,
        customKeywords: customKeywords,
      );
      if (kind != null) {
        out.add(
          SponsorSegment(start: start, end: end, label: title, kind: kind),
        );
      }
    }
    return out;
  }

  static List<SponsorSegment> extractFromDescription(
    String description, {
    double totalDuration = 0,
    bool includeIntroOutro = false,
    List<String> customKeywords = const [],
  }) {
    if (description.trim().isEmpty) return const [];
    final plain = _htmlToPlainLines(description);
    final lines = plain.split('\n');

    final explicitRanges = <SponsorSegment>[];
    final singleMarkers = <({double start, String label})>[];

    for (final rawLine in lines) {
      final line = rawLine.trim();
      if (line.isEmpty) continue;

      final rangeMatch = _rangeLineRegex.firstMatch(line);
      if (rangeMatch != null) {
        final start = parseTimestampSeconds(rangeMatch.group(1)!);
        final end = parseTimestampSeconds(rangeMatch.group(2)!);
        final label = rangeMatch.group(3)!.trim();
        if (start != null && end != null && end > start + 1.0) {
          final kind = classifyTitle(
            label,
            includeIntroOutro: includeIntroOutro,
            customKeywords: customKeywords,
          );
          if (kind != null) {
            explicitRanges.add(
              SponsorSegment(
                start: start,
                end: end,
                label: label,
                kind: kind,
              ),
            );
          }
          continue;
        }
      }

      final singleMatch = _singleTimestampLineRegex.firstMatch(line);
      if (singleMatch != null) {
        final start = parseTimestampSeconds(singleMatch.group(1)!);
        final label = singleMatch.group(2)!.trim();
        if (start != null && label.isNotEmpty) {
          singleMarkers.add((start: start, label: label));
        }
      }
    }

    final inferred = <SponsorSegment>[];
    if (singleMarkers.length >= 2) {
      singleMarkers.sort((a, b) => a.start.compareTo(b.start));
      for (int i = 0; i < singleMarkers.length; i++) {
        final cur = singleMarkers[i];
        double? end;
        if (i + 1 < singleMarkers.length) {
          final nextStart = singleMarkers[i + 1].start;
          if (nextStart > cur.start + 1.0) {
            end = nextStart;
          }
        } else if (totalDuration > cur.start + 1.0 &&
            totalDuration - cur.start <= 300) {
          end = totalDuration;
        }
        if (end == null) continue;

        final kind = classifyTitle(
          cur.label,
          includeIntroOutro: includeIntroOutro,
          customKeywords: customKeywords,
        );
        if (kind != null) {
          inferred.add(
            SponsorSegment(
              start: cur.start,
              end: end,
              label: cur.label,
              kind: kind,
            ),
          );
        }
      }
    }

    return [...explicitRanges, ...inferred];
  }

  static List<SponsorSegment> mergeSegments(List<SponsorSegment> segments) {
    if (segments.length <= 1) return List<SponsorSegment>.from(segments);
    final sorted = List<SponsorSegment>.from(segments)
      ..sort((a, b) => a.start.compareTo(b.start));
    final merged = <SponsorSegment>[sorted.first];
    for (int i = 1; i < sorted.length; i++) {
      final cur = sorted[i];
      final prev = merged.last;
      if (cur.start <= prev.end + 1.0) {
        final combinedEnd = cur.end > prev.end ? cur.end : prev.end;
        final combinedLabel =
            prev.label.toLowerCase() == cur.label.toLowerCase()
                ? prev.label
                : '${prev.label} / ${cur.label}';
        merged[merged.length - 1] = SponsorSegment(
          start: prev.start,
          end: combinedEnd,
          label: combinedLabel,
          kind: prev.kind,
        );
      } else {
        merged.add(cur);
      }
    }
    return merged;
  }

  static List<SponsorSegment> detectSegments({
    required List<dynamic> chapters,
    String? description,
    double totalDuration = 0,
    bool includeIntroOutro = false,
    List<String> customKeywords = const [],
  }) {
    final fromChapters = extractFromChapters(
      chapters,
      totalDuration: totalDuration,
      includeIntroOutro: includeIntroOutro,
      customKeywords: customKeywords,
    );
    if (fromChapters.isNotEmpty) {
      return mergeSegments(fromChapters);
    }
    if (description != null && description.trim().isNotEmpty) {
      final fromDesc = extractFromDescription(
        description,
        totalDuration: totalDuration,
        includeIntroOutro: includeIntroOutro,
        customKeywords: customKeywords,
      );
      return mergeSegments(fromDesc);
    }
    return const [];
  }

  static SponsorSegment? findSegmentAt(
    List<SponsorSegment> segments,
    double positionSeconds,
  ) {
    for (final seg in segments) {
      if (positionSeconds >= seg.start && positionSeconds < seg.end - 0.5) {
        return seg;
      }
    }
    return null;
  }

  // ── YouTube / SponsorBlock API support ──

  static const List<String> selectableSponsorBlockCategories = [
    'sponsor',
    'selfpromo',
    'interaction',
    'preview',
    'filler',
    'music_offtopic',
  ];

  static final RegExp _ytUrlRegex = RegExp(
    r'(?:youtube(?:-nocookie)?\.com/(?:watch\?(?:[^#\s]*&)?v=|live/|shorts/|embed/|v/)|youtu\.be/)([A-Za-z0-9_-]{11})(?![A-Za-z0-9_-])',
    caseSensitive: false,
  );

  static final RegExp _ytGuidRegex = RegExp(
    r'\byt:video:([A-Za-z0-9_-]{11})(?![A-Za-z0-9_-])',
    caseSensitive: false,
  );

  static final RegExp _ytBracketIdRegex = RegExp(
    r'\[([A-Za-z0-9_-]{11})\](?:\.[a-zA-Z0-9]{2,5})?(?:[/\s._-]|$)',
  );

  static final RegExp _ytBareIdRegex = RegExp(r'^[A-Za-z0-9_-]{11}$');

  static final Map<String, List<SponsorSegment>> _sponsorBlockCache = {};
  static final Map<String, double> _sponsorBlockDurationCache = {};
  static final Map<String, String> _ytSearchCache = {};
  static final Map<String, List<Map<String, dynamic>>> _ytChaptersCache = {};

  /// Clears the in-memory SponsorBlock and YouTube search/chapters caches (useful for tests).
  static void clearSponsorBlockCache() {
    _sponsorBlockCache.clear();
    _sponsorBlockDurationCache.clear();
    _ytSearchCache.clear();
    _ytChaptersCache.clear();
  }

  /// Extracts an 11-character YouTube video ID from a URL, `yt:video:` guid,
  /// or `yt-dlp`-style `[videoId]` filename, or returns `null` if none found.
  static String? extractYouTubeVideoId(
    String? text, {
    bool allowBracketId = false,
    bool allowBareId = false,
  }) {
    if (text == null) return null;
    final trimmed = text.trim();
    if (trimmed.isEmpty) return null;

    if (allowBareId && _ytBareIdRegex.hasMatch(trimmed)) {
      return trimmed;
    }

    final normalized = trimmed.replaceAll('&amp;', '&');
    final urlMatch = _ytUrlRegex.firstMatch(normalized);
    if (urlMatch != null) return urlMatch.group(1);

    final guidMatch = _ytGuidRegex.firstMatch(normalized);
    if (guidMatch != null) return guidMatch.group(1);

    if (allowBracketId) {
      final bracketMatch = _ytBracketIdRegex.firstMatch(normalized);
      if (bracketMatch != null) return bracketMatch.group(1);
    }
    return null;
  }

  /// Extracts a YouTube video ID from an Audiobookshelf podcast episode map.
  static String? extractYouTubeVideoIdFromEpisode(Map<dynamic, dynamic> episode) {
    final enclosure = episode['enclosure'];
    if (enclosure is Map) {
      final id = extractYouTubeVideoId(enclosure['url']?.toString());
      if (id != null) return id;
    }

    for (final key in const ['link', 'url', 'guid']) {
      final id = extractYouTubeVideoId(episode[key]?.toString());
      if (id != null) return id;
    }

    final audioFile = episode['audioFile'];
    if (audioFile is Map) {
      final metadata = audioFile['metadata'];
      if (metadata is Map) {
        for (final key in const ['filename', 'path']) {
          final id = extractYouTubeVideoId(
            metadata[key]?.toString(),
            allowBracketId: true,
          );
          if (id != null) return id;
        }
      }
      final metaTags = audioFile['metaTags'];
      if (metaTags is Map) {
        for (final val in metaTags.values) {
          final id = extractYouTubeVideoId(val?.toString());
          if (id != null) return id;
        }
      }
    }

    for (final key in const ['description', 'descriptionHtml', 'subtitle']) {
      final id = extractYouTubeVideoId(episode[key]?.toString());
      if (id != null) return id;
    }
    return null;
  }

  static String _sponsorBlockCategoryLabel(String category) {
    switch (category) {
      case 'sponsor':
        return 'Sponsor';
      case 'selfpromo':
        return 'Self-promotion';
      case 'interaction':
        return 'Interaction reminder';
      case 'intro':
        return 'Intro';
      case 'outro':
        return 'Outro';
      case 'preview':
        return 'Preview / Recap';
      case 'filler':
        return 'Filler';
      case 'music_offtopic':
        return 'Off-topic music';
      default:
        return 'Sponsor';
    }
  }

  static SponsorSegmentKind _sponsorBlockCategoryKind(String category) {
    switch (category) {
      case 'intro':
      case 'outro':
      case 'preview':
        return SponsorSegmentKind.introOutro;
      case 'filler':
      case 'music_offtopic':
        return SponsorSegmentKind.custom;
      case 'sponsor':
      case 'selfpromo':
      case 'interaction':
      default:
        return SponsorSegmentKind.sponsor;
    }
  }

  /// Parses the JSON response from SponsorBlock's `/api/skipSegments/<prefix>`
  /// (or `/api/skipSegments?videoID=...`) endpoint for [videoId].
  static List<SponsorSegment> parseSponsorBlockResponse(
    String body,
    String videoId,
  ) {
    if (body.trim().isEmpty) return const [];
    final decoded = jsonDecode(body);
    if (decoded is! List) return const [];

    final rawSegments = <dynamic>[];
    for (final item in decoded) {
      if (item is! Map) continue;
      if (item.containsKey('videoID') && item.containsKey('segments')) {
        if (item['videoID'] == videoId && item['segments'] is List) {
          rawSegments.addAll(item['segments'] as List);
        }
      } else if (item.containsKey('segment')) {
        rawSegments.add(item);
      }
    }

    final out = <SponsorSegment>[];
    for (final raw in rawSegments) {
      if (raw is! Map) continue;
      final actionType = raw['actionType']?.toString();
      if (actionType != null && actionType != 'skip') continue;

      final bounds = raw['segment'];
      if (bounds is! List || bounds.length < 2) continue;
      final start = (bounds[0] as num?)?.toDouble();
      final end = (bounds[1] as num?)?.toDouble();
      if (start == null || end == null || end <= start + 0.5) continue;

      final category = raw['category']?.toString() ?? 'sponsor';
      out.add(
        SponsorSegment(
          start: start,
          end: end,
          label: _sponsorBlockCategoryLabel(category),
          kind: _sponsorBlockCategoryKind(category),
        ),
      );
    }
    return mergeSegments(out);
  }

  /// Extracts YouTube's `videoDuration` (in seconds) from a SponsorBlock
  /// response for [videoId], or returns `null` if unavailable.
  static double? parseSponsorBlockVideoDuration(String body, String videoId) {
    if (body.trim().isEmpty) return null;
    try {
      final decoded = jsonDecode(body);
      if (decoded is! List) return null;
      for (final item in decoded) {
        if (item is! Map) continue;
        final segs = (item.containsKey('videoID') && item['videoID'] == videoId)
            ? item['segments']
            : (item.containsKey('segment') ? [item] : null);
        if (segs is List) {
          for (final raw in segs) {
            if (raw is Map) {
              final dur = (raw['videoDuration'] as num?)?.toDouble();
              if (dur != null && dur > 0) return dur;
            }
          }
        }
      }
    } catch (_) {}
    return null;
  }

  /// Returns the cached YouTube video duration (in seconds) from a prior
  /// SponsorBlock lookup for [videoId], or `null` if unknown.
  static double? getCachedVideoDuration(String videoId) =>
      _sponsorBlockDurationCache[videoId];

  /// Computes the pre-roll shift and post-roll duration needed to align
  /// YouTube timestamps to a podcast RSS audio file.
  ///
  /// Dynamic ad insertion (DAI, e.g. Megaphone/Libsyn/Acast) commonly injects:
  /// - 0s when `delta < 8s` (no DAI)
  /// - A single pre-roll ad when `8s <= delta <= 42s`
  /// - A symmetric ~30s pre-roll + ~20-45s post-roll pod when `42s < delta <= 75s`
  /// - A split pre/post pod (`delta / 2` each) when `75s < delta <= 240s`
  ///
  /// When [manualOffsetSeconds] is provided, it overrides the auto pre-roll
  /// shift directly while preserving any remaining post-roll duration.
  static SponsorAlignment computeAlignment({
    required double episodeDurationSeconds,
    required double? ytVideoDurationSeconds,
    double? manualOffsetSeconds,
  }) {
    final hasValidDurs = episodeDurationSeconds > 60 &&
        ytVideoDurationSeconds != null &&
        ytVideoDurationSeconds > 60;
    final rawDelta =
        hasValidDurs ? (episodeDurationSeconds - ytVideoDurationSeconds) : 0.0;

    if (manualOffsetSeconds != null) {
      final postRoll = (hasValidDurs &&
              rawDelta > manualOffsetSeconds + 8.0 &&
              rawDelta <= 240.0)
          ? (rawDelta - manualOffsetSeconds).clamp(0.0, 120.0)
          : 0.0;
      return SponsorAlignment(
        preRollOffsetSeconds: manualOffsetSeconds,
        postRollDurationSeconds: postRoll,
        isManualOverride: true,
        rawDeltaSeconds: rawDelta,
      );
    }

    if (!hasValidDurs || rawDelta < 8.0 || rawDelta > 240.0) {
      return SponsorAlignment(rawDeltaSeconds: rawDelta);
    }

    if (rawDelta <= 42.0) {
      return SponsorAlignment(
        preRollOffsetSeconds: rawDelta,
        postRollDurationSeconds: 0.0,
        rawDeltaSeconds: rawDelta,
      );
    }

    if (rawDelta <= 75.0) {
      // Standard podcast DAI (e.g. Megaphone) injects a 30s pre-roll ad plus
      // a 20-45s post-roll ad (total delta ~50-75s).
      final preRoll = rawDelta >= 50.0 ? 30.0 : rawDelta / 2.0;
      final postRoll = (rawDelta - preRoll).clamp(0.0, 60.0);
      return SponsorAlignment(
        preRollOffsetSeconds: preRoll,
        postRollDurationSeconds: postRoll,
        rawDeltaSeconds: rawDelta,
      );
    }

    final half = rawDelta / 2.0;
    return SponsorAlignment(
      preRollOffsetSeconds: half,
      postRollDurationSeconds: half,
      rawDeltaSeconds: rawDelta,
    );
  }

  /// Aligns YouTube SponsorBlock segments to a podcast RSS audio file using
  /// [computeAlignment], shifting all YouTube timestamps by `+preRoll` and
  /// adding pre-roll / post-roll ad skip segments when DAI is detected.
  static List<SponsorSegment> alignSponsorBlockSegments(
    List<SponsorSegment> segments, {
    required double episodeDurationSeconds,
    required double? ytVideoDurationSeconds,
    double? manualOffsetSeconds,
  }) {
    if (segments.isEmpty) return segments;
    final alignment = computeAlignment(
      episodeDurationSeconds: episodeDurationSeconds,
      ytVideoDurationSeconds: ytVideoDurationSeconds,
      manualOffsetSeconds: manualOffsetSeconds,
    );

    final preRoll = alignment.preRollOffsetSeconds;
    final postRoll = alignment.postRollDurationSeconds;
    if (preRoll.abs() < 0.5 && postRoll < 5.0) {
      return segments;
    }

    final maxDur = episodeDurationSeconds > 0
        ? episodeDurationSeconds
        : double.infinity;

    final aligned = <SponsorSegment>[
      if (preRoll >= 5.0)
        SponsorSegment(
          start: 0.0,
          end: preRoll.clamp(0.0, maxDur),
          label: 'Pre-roll ad',
          kind: SponsorSegmentKind.sponsor,
        ),
      for (final s in segments)
        if ((s.end + preRoll).clamp(0.0, maxDur) >
            (s.start + preRoll).clamp(0.0, maxDur) + 0.5)
          SponsorSegment(
            start: (s.start + preRoll).clamp(0.0, maxDur),
            end: (s.end + preRoll).clamp(0.0, maxDur),
            label: s.label,
            kind: s.kind,
          ),
      if (postRoll >= 5.0 &&
          episodeDurationSeconds > postRoll + 10.0)
        SponsorSegment(
          start: (episodeDurationSeconds - postRoll)
              .clamp(0.0, episodeDurationSeconds),
          end: episodeDurationSeconds,
          label: 'Post-roll ad',
          kind: SponsorSegmentKind.sponsor,
        ),
    ];
    return mergeSegments(aligned);
  }

  /// Shifts YouTube-sourced chapters by [offsetSeconds] so chapter timestamps
  /// stay in sync with aligned SponsorBlock segments on DAI podcasts.
  static List<Map<String, dynamic>> shiftChapters(
    List<Map<String, dynamic>> chapters, {
    required double offsetSeconds,
    double totalDuration = 0,
  }) {
    if (chapters.isEmpty || offsetSeconds.abs() < 0.5) {
      return chapters.map((c) => Map<String, dynamic>.from(c)).toList();
    }
    final maxDur = totalDuration > 0 ? totalDuration : double.infinity;
    final shifted = <Map<String, dynamic>>[];
    for (int i = 0; i < chapters.length; i++) {
      final c = chapters[i];
      final rawStart = (c['start'] as num?)?.toDouble() ?? 0.0;
      final rawEnd = (c['end'] as num?)?.toDouble() ?? (rawStart + 60.0);
      final start = (rawStart + offsetSeconds).clamp(0.0, maxDur);
      final end = (rawEnd + offsetSeconds).clamp(start + 1.0, maxDur > start + 1.0 ? maxDur : start + 1.0);
      shifted.add({
        ...c,
        'id': i,
        'start': start,
        'end': end,
      });
    }
    return shifted;
  }

  /// Queries SponsorBlock's privacy-preserving hash-prefix API for [videoId].
  /// Returns an empty list on 404, network error, or timeout.
  static Future<List<SponsorSegment>> fetchSponsorBlockSegments(
    String videoId, {
    List<String> categories = PlayerSettings.defaultSponsorBlockCategories,
    bool includeIntroOutro = false,
    double episodeDurationSeconds = 0,
    double? manualOffsetSeconds,
    bool applyAlignment = true,
    http.Client? client,
  }) async {
    final effectiveCats = <String>{
      ...categories.map((c) => c.trim()).where((c) => c.isNotEmpty),
      if (includeIntroOutro) ...const ['intro', 'outro'],
    }.toList()
      ..sort();

    if (effectiveCats.isEmpty) return const [];

    final cacheKey = '$videoId|${effectiveCats.join(',')}';
    if (client == null && _sponsorBlockCache.containsKey(cacheKey)) {
      final raw = _sponsorBlockCache[cacheKey]!;
      if (!applyAlignment) return raw;
      return alignSponsorBlockSegments(
        raw,
        episodeDurationSeconds: episodeDurationSeconds,
        ytVideoDurationSeconds: _sponsorBlockDurationCache[videoId],
        manualOffsetSeconds: manualOffsetSeconds,
      );
    }

    final hashPrefix =
        sha256.convert(utf8.encode(videoId)).toString().substring(0, 4);
    final uri = Uri.https(
      'sponsor.ajay.app',
      '/api/skipSegments/$hashPrefix',
      {'category': effectiveCats},
    );

    final httpClient = client ?? http.Client();
    try {
      final resp = await httpClient
          .get(
            uri,
            headers: const {'User-Agent': 'Absorb/1.0 (Podcast SponsorBlock)'},
          )
          .timeout(const Duration(seconds: 6));

      if (resp.statusCode == 404) {
        if (client == null) _cacheSponsorBlockResult(cacheKey, const []);
        return const [];
      }
      if (resp.statusCode != 200) {
        debugPrint(
          '[SponsorBlock] HTTP ${resp.statusCode} for $videoId ($hashPrefix)',
        );
        return const [];
      }

      final segments = parseSponsorBlockResponse(resp.body, videoId);
      final ytDuration = parseSponsorBlockVideoDuration(resp.body, videoId);
      if (client == null) {
        _cacheSponsorBlockResult(cacheKey, segments);
        if (ytDuration != null) {
          _sponsorBlockDurationCache[videoId] = ytDuration;
        }
      }
      if (!applyAlignment) return segments;
      return alignSponsorBlockSegments(
        segments,
        episodeDurationSeconds: episodeDurationSeconds,
        ytVideoDurationSeconds: ytDuration,
        manualOffsetSeconds: manualOffsetSeconds,
      );
    } catch (e) {
      debugPrint('[SponsorBlock] Failed to fetch segments for $videoId: $e');
      return const [];
    } finally {
      if (client == null) {
        httpClient.close();
      }
    }
  }

  static void _cacheSponsorBlockResult(
    String key,
    List<SponsorSegment> segments,
  ) {
    if (_sponsorBlockCache.length >= 200) {
      _sponsorBlockCache.remove(_sponsorBlockCache.keys.first);
    }
    _sponsorBlockCache[key] = segments;
  }

  /// Searches YouTube for a podcast episode when the episode metadata does not
  /// contain a YouTube URL/ID, matching by title and duration.
  static Future<String?> searchYouTubeVideoId({
    String? showTitle,
    required String episodeTitle,
    double expectedDurationSeconds = 0,
    http.Client? client,
  }) async {
    final cleanEpisode = episodeTitle.trim();
    if (cleanEpisode.isEmpty) return null;
    final cleanShow = showTitle?.trim() ?? '';
    final cacheKey = '$cleanShow|$cleanEpisode';
    if (client == null && _ytSearchCache.containsKey(cacheKey)) {
      final cached = _ytSearchCache[cacheKey]!;
      return cached.isEmpty ? null : cached;
    }

    // Avoid duplicating show title words that already appear in episodeTitle
    // (e.g. show "The WAN Show" + episode "... - WAN Show December 18, 2026").
    final epNorm = _normalizeForMatch(cleanEpisode);
    final showTokens = _significantTokens(cleanShow);
    final showAlreadyInEp = showTokens.isNotEmpty &&
        showTokens.every((t) => epNorm.contains(t));

    final queries = <String>[
      if (cleanShow.isNotEmpty && !showAlreadyInEp) '$cleanShow $cleanEpisode',
      if (showAlreadyInEp ||
          cleanShow.isEmpty ||
          _significantTokens(cleanEpisode).length >= 3)
        cleanEpisode,
      if (cleanShow.isNotEmpty && showAlreadyInEp) '$cleanShow $cleanEpisode',
    ];

    final httpClient = client ?? http.Client();
    bool sawValidSearchPage = false;
    try {
      for (final query in queries) {
        final uri = Uri.https('www.youtube.com', '/results', {
          'search_query': query,
          'hl': 'en',
        });
        final resp = await httpClient
            .get(
              uri,
              headers: const {
                'User-Agent':
                    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36',
                'Accept-Language': 'en-US,en;q=0.9',
                'Cookie': 'CONSENT=YES+cb; SOCS=CAI',
              },
            )
            .timeout(const Duration(seconds: 8));
        if (resp.statusCode != 200) {
          debugPrint('[SponsorBlock] YouTube search HTTP ${resp.statusCode}');
          continue;
        }
        if (_extractYtInitialDataJson(resp.body) != null) {
          sawValidSearchPage = true;
        }
        final videoId = parseYouTubeSearchResponse(
          resp.body,
          episodeTitle: cleanEpisode,
          expectedDurationSeconds: expectedDurationSeconds,
        );
        if (videoId != null) {
          if (client == null) {
            if (_ytSearchCache.length >= 200) {
              _ytSearchCache.remove(_ytSearchCache.keys.first);
            }
            _ytSearchCache[cacheKey] = videoId;
          }
          return videoId;
        }
      }
      // Only cache a negative miss if YouTube actually served valid search data
      // (avoid poisoning the cache on consent pages or transient network errors).
      if (client == null && sawValidSearchPage) {
        if (_ytSearchCache.length >= 200) {
          _ytSearchCache.remove(_ytSearchCache.keys.first);
        }
        _ytSearchCache[cacheKey] = '';
      }
      return null;
    } catch (e) {
      debugPrint('[SponsorBlock] YouTube search failed: $e');
      return null;
    } finally {
      if (client == null) {
        httpClient.close();
      }
    }
  }

  /// Parses YouTube search HTML (`ytInitialData`) and picks the best matching
  /// video ID for [episodeTitle] and optional [expectedDurationSeconds].
  static String? parseYouTubeSearchResponse(
    String html, {
    required String episodeTitle,
    double expectedDurationSeconds = 0,
  }) {
    final jsonStr = _extractYtInitialDataJson(html);
    if (jsonStr == null) return null;

    dynamic decoded;
    try {
      decoded = jsonDecode(jsonStr);
    } catch (_) {
      return null;
    }

    final renderers = <Map<String, dynamic>>[];
    _collectVideoRenderers(decoded, renderers);
    if (renderers.isEmpty) return null;

    final targetNorm = _normalizeForMatch(episodeTitle);
    final targetTokens = _significantTokens(episodeTitle);
    if (targetNorm.isEmpty || targetTokens.isEmpty) return null;

    String? bestId;
    double bestScore = 0.0;

    for (final r in renderers) {
      final videoId = r['videoId']?.toString();
      if (videoId == null || !_ytBareIdRegex.hasMatch(videoId)) continue;

      final titleText = _extractYtRunsText(r['title']);
      if (titleText == null || titleText.isEmpty) continue;

      final candNorm = _normalizeForMatch(titleText);
      final candTokens = _significantTokens(titleText).toSet();

      int overlap = 0;
      for (final t in targetTokens) {
        if (candTokens.contains(t)) overlap++;
      }
      final tokenRecall = overlap / targetTokens.length;
      final substringMatch =
          candNorm.contains(targetNorm) || targetNorm.contains(candNorm);
      double durationScore = 0.0;
      bool closeDuration = false;
      final lengthText = (r['lengthText'] is Map)
          ? (r['lengthText'] as Map)['simpleText']?.toString()
          : null;
      final candDur = _parseColonDuration(lengthText);
      if (expectedDurationSeconds > 60 && candDur != null && candDur > 0) {
        final diff = (candDur - expectedDurationSeconds).abs();
        if (diff > 300 && diff > expectedDurationSeconds * 0.25) {
          // Likely a short clip/highlight rather than the full episode.
          continue;
        }
        if (diff <= 120) {
          durationScore = 0.35;
          closeDuration = true;
        } else {
          durationScore = 0.15;
        }
      }

      final minRecall = targetTokens.length >= 2
          ? (closeDuration ? 0.45 : 0.6)
          : 1.0;
      if (!substringMatch && tokenRecall < minRecall) {
        continue;
      }

      final score =
          (substringMatch ? 1.0 : tokenRecall) + durationScore;
      if (score > bestScore) {
        bestScore = score;
        bestId = videoId;
      }
    }

    return bestId;
  }

  static String? _extractYtInitialDataJson(String html) {
    const markers = [
      'var ytInitialData = ',
      'window["ytInitialData"] = ',
      "window['ytInitialData'] = ",
    ];
    int startIdx = -1;
    for (final m in markers) {
      final idx = html.indexOf(m);
      if (idx != -1) {
        startIdx = idx + m.length;
        break;
      }
    }
    if (startIdx == -1) return null;
    while (startIdx < html.length && html[startIdx] != '{') {
      if (html[startIdx].trim().isNotEmpty) return null;
      startIdx++;
    }
    if (startIdx >= html.length) return null;

    int depth = 0;
    bool inString = false;
    bool escaped = false;
    for (int i = startIdx; i < html.length; i++) {
      final ch = html.codeUnitAt(i);
      if (escaped) {
        escaped = false;
        continue;
      }
      if (ch == 92 /* \ */ && inString) {
        escaped = true;
        continue;
      }
      if (ch == 34 /* " */) {
        inString = !inString;
        continue;
      }
      if (!inString) {
        if (ch == 123 /* { */) {
          depth++;
        } else if (ch == 125 /* } */) {
          depth--;
          if (depth == 0) {
            return html.substring(startIdx, i + 1);
          }
        }
      }
    }
    return null;
  }

  static void _collectVideoRenderers(
    dynamic node,
    List<Map<String, dynamic>> out,
  ) {
    if (out.length >= 15) return;
    if (node is Map) {
      final vr = node['videoRenderer'];
      if (vr is Map<String, dynamic>) {
        out.add(vr);
      } else {
        for (final val in node.values) {
          _collectVideoRenderers(val, out);
          if (out.length >= 15) return;
        }
      }
    } else if (node is List) {
      for (final item in node) {
        _collectVideoRenderers(item, out);
        if (out.length >= 15) return;
      }
    }
  }

  static String? _extractYtRunsText(dynamic titleNode) {
    if (titleNode is Map) {
      final simple = titleNode['simpleText']?.toString();
      if (simple != null && simple.isNotEmpty) return simple;
      final runs = titleNode['runs'];
      if (runs is List) {
        return runs
            .whereType<Map>()
            .map((r) => r['text']?.toString() ?? '')
            .join();
      }
    }
    return null;
  }

  static double? _parseColonDuration(String? text) {
    if (text == null || text.trim().isEmpty) return null;
    final parts = text.trim().split(':');
    if (parts.length < 2 || parts.length > 3) return null;
    final nums = parts.map((p) => int.tryParse(p.trim())).toList();
    if (nums.any((n) => n == null)) return null;
    if (nums.length == 2) {
      return nums[0]! * 60.0 + nums[1]!;
    }
    return nums[0]! * 3600.0 + nums[1]! * 60.0 + nums[2]!;
  }

  static String _normalizeForMatch(String input) => input
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9\s]'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();

  static const Set<String> _stopWords = {
    'the',
    'and',
    'for',
    'with',
    'from',
    'this',
    'that',
    'episode',
    'ep',
    'podcast',
  };

  static List<String> _significantTokens(String input) {
    final norm = _normalizeForMatch(input);
    final all = norm.split(' ').where((w) => w.length >= 2).toList();
    final filtered = all.where((w) => !_stopWords.contains(w)).toList();
    return filtered.isNotEmpty ? filtered : all;
  }

  /// Fetches chapters for a YouTube video [videoId] by reading its watch page
  /// (`ytInitialData` chapter markers first, then timestamped description).
  static Future<List<Map<String, dynamic>>> fetchYouTubeChapters(
    String videoId, {
    double totalDuration = 0,
    bool forceRefresh = false,
    http.Client? client,
  }) async {
    final cleanId = videoId.trim();
    if (!_ytBareIdRegex.hasMatch(cleanId)) return const [];

    if (!forceRefresh &&
        client == null &&
        _ytChaptersCache.containsKey(cleanId)) {
      return _ytChaptersCache[cleanId]!
          .map((c) => Map<String, dynamic>.from(c))
          .toList();
    }

    final uri = Uri.https('www.youtube.com', '/watch', {
      'v': cleanId,
      'hl': 'en',
    });

    final httpClient = client ?? http.Client();
    try {
      final resp = await httpClient
          .get(
            uri,
            headers: const {
              'User-Agent':
                  'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36',
              'Accept-Language': 'en-US,en;q=0.9',
              'Cookie': 'CONSENT=YES+cb',
            },
          )
          .timeout(const Duration(seconds: 8));
      if (resp.statusCode != 200) {
        debugPrint('[YTChapters] HTTP ${resp.statusCode} for $cleanId');
        return const [];
      }
      final chapters = parseYouTubeChaptersFromHtml(
        resp.body,
        totalDuration: totalDuration,
      );
      if (client == null) {
        if (_ytChaptersCache.length >= 200) {
          _ytChaptersCache.remove(_ytChaptersCache.keys.first);
        }
        _ytChaptersCache[cleanId] = chapters;
      }
      return chapters;
    } catch (e) {
      debugPrint('[YTChapters] Failed to fetch chapters for $cleanId: $e');
      return const [];
    } finally {
      if (client == null) {
        httpClient.close();
      }
    }
  }

  /// Parses chapters from a YouTube watch page HTML.
  /// Prefers structured `chapterRenderer` / `macroMarkersListItemRenderer`
  /// entries in `ytInitialData`, falling back to timestamped lines in the
  /// video description.
  static List<Map<String, dynamic>> parseYouTubeChaptersFromHtml(
    String html, {
    double totalDuration = 0,
  }) {
    final initialDataStr = _extractYtInitialDataJson(html);
    if (initialDataStr != null) {
      try {
        final decoded = jsonDecode(initialDataStr);
        final rawMarkers = <({double start, String title})>[];
        _collectYouTubeChapterMarkers(decoded, rawMarkers);
        if (rawMarkers.isNotEmpty) {
          return _buildChapterList(rawMarkers, totalDuration: totalDuration);
        }
        final desc = _extractAttributedDescription(decoded);
        if (desc != null && desc.isNotEmpty) {
          final fromDesc = extractTimestampedChaptersFromText(
            desc,
            totalDuration: totalDuration,
          );
          if (fromDesc.isNotEmpty) return fromDesc;
        }
      } catch (_) {}
    }

    final playerRespStr = _extractJsonObjectAfterMarker(html, const [
      'var ytInitialPlayerResponse = ',
      'window["ytInitialPlayerResponse"] = ',
    ]);
    if (playerRespStr != null) {
      try {
        final decoded = jsonDecode(playerRespStr);
        if (decoded is Map) {
          final vd = decoded['videoDetails'];
          if (vd is Map) {
            final shortDesc = vd['shortDescription']?.toString() ?? '';
            if (shortDesc.isNotEmpty) {
              return extractTimestampedChaptersFromText(
                shortDesc,
                totalDuration: totalDuration,
              );
            }
          }
        }
      } catch (_) {}
    }
    return const [];
  }

  /// Extracts timestamped chapters (e.g. `00:00 Intro`, `12:34 Topic`) from
  /// plain text or HTML description lines. Requires at least 2 markers.
  static List<Map<String, dynamic>> extractTimestampedChaptersFromText(
    String text, {
    double totalDuration = 0,
  }) {
    if (text.trim().isEmpty) return const [];
    final plain = _htmlToPlainLines(text);
    final markers = <({double start, String title})>[];
    for (final rawLine in plain.split('\n')) {
      final line = rawLine.trim();
      if (line.isEmpty) continue;
      final m = _singleTimestampLineRegex.firstMatch(line);
      if (m == null) continue;
      final start = parseTimestampSeconds(m.group(1)!);
      final title = m.group(2)!.trim();
      if (start != null && title.isNotEmpty) {
        markers.add((start: start, title: title));
      }
    }
    if (markers.length < 2) return const [];
    return _buildChapterList(markers, totalDuration: totalDuration);
  }

  static List<Map<String, dynamic>> _buildChapterList(
    List<({double start, String title})> rawMarkers, {
    double totalDuration = 0,
  }) {
    if (rawMarkers.isEmpty) return const [];
    final sorted = List<({double start, String title})>.from(rawMarkers)
      ..sort((a, b) => a.start.compareTo(b.start));

    final deduped = <({double start, String title})>[];
    for (final m in sorted) {
      if (deduped.isNotEmpty && (m.start - deduped.last.start).abs() < 0.5) {
        if (deduped.last.title.toLowerCase() == 'chapters' &&
            m.title.toLowerCase() != 'chapters') {
          deduped[deduped.length - 1] = m;
        }
        continue;
      }
      deduped.add(m);
    }
    if (deduped.length < 2) return const [];

    final chapters = <Map<String, dynamic>>[];
    for (int i = 0; i < deduped.length; i++) {
      final cur = deduped[i];
      double end;
      if (i + 1 < deduped.length) {
        end = deduped[i + 1].start;
      } else {
        end = totalDuration > cur.start ? totalDuration : cur.start + 60.0;
      }
      if (end <= cur.start) end = cur.start + 1.0;
      chapters.add({
        'id': i,
        'title': cur.title,
        'start': cur.start,
        'end': end,
      });
    }
    return chapters;
  }

  static void _collectYouTubeChapterMarkers(
    dynamic node,
    List<({double start, String title})> out,
  ) {
    if (out.length >= 250) return;
    if (node is Map) {
      final marker = node['chapterRenderer'] ?? node['macroMarkersListItemRenderer'];
      if (marker is Map) {
        final ms = marker['timeRangeStartMillis'];
        final startMs = ms is num ? ms.toDouble() : double.tryParse('$ms');
        final title = _extractYtRunsText(marker['title'])?.trim();
        if (startMs != null && startMs >= 0 && title != null && title.isNotEmpty) {
          out.add((start: startMs / 1000.0, title: title));
          return;
        }
      }
      for (final val in node.values) {
        _collectYouTubeChapterMarkers(val, out);
        if (out.length >= 250) return;
      }
    } else if (node is List) {
      for (final item in node) {
        _collectYouTubeChapterMarkers(item, out);
        if (out.length >= 250) return;
      }
    }
  }

  static String? _extractAttributedDescription(dynamic node) {
    if (node is Map) {
      final attr = node['attributedDescription'];
      if (attr is Map) {
        final content = attr['content']?.toString();
        if (content != null && content.isNotEmpty) return content;
      }
      for (final val in node.values) {
        final found = _extractAttributedDescription(val);
        if (found != null) return found;
      }
    } else if (node is List) {
      for (final item in node) {
        final found = _extractAttributedDescription(item);
        if (found != null) return found;
      }
    }
    return null;
  }

  static String? _extractJsonObjectAfterMarker(
    String html,
    List<String> markers,
  ) {
    int startIdx = -1;
    for (final m in markers) {
      final idx = html.indexOf(m);
      if (idx != -1) {
        startIdx = idx + m.length;
        break;
      }
    }
    if (startIdx == -1) return null;
    while (startIdx < html.length && html[startIdx] != '{') {
      if (html[startIdx].trim().isNotEmpty) return null;
      startIdx++;
    }
    if (startIdx >= html.length) return null;

    int depth = 0;
    bool inString = false;
    bool escaped = false;
    for (int i = startIdx; i < html.length; i++) {
      final ch = html.codeUnitAt(i);
      if (escaped) {
        escaped = false;
        continue;
      }
      if (ch == 92 && inString) {
        escaped = true;
        continue;
      }
      if (ch == 34) {
        inString = !inString;
        continue;
      }
      if (!inString) {
        if (ch == 123) {
          depth++;
        } else if (ch == 125) {
          depth--;
          if (depth == 0) {
            return html.substring(startIdx, i + 1);
          }
        }
      }
    }
    return null;
  }
}
