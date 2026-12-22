import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// One show on the Add a show suggestions list. Apple's chart gives its
/// [itunesId]; Spotify's only gives a name, so the feed is found by
/// searching Apple for it.
class PodcastChartEntry {
  final String name;
  final String artist;
  final String imageUrl;
  final String category;
  final String? itunesId;

  const PodcastChartEntry({
    required this.name,
    required this.artist,
    required this.imageUrl,
    required this.category,
    this.itunesId,
  });

  /// What the page keys a lookup in progress by.
  String get key => itunesId ?? 'name:$name';
}

/// Shows to suggest: Apple's top chart for the listener's country, or what
/// is climbing on Spotify there.
class PodcastCharts {
  PodcastCharts._();

  /// The chip that asks for Spotify's trending list instead of a genre.
  static const trending = -1;

  @visibleForTesting
  static http.Client? testClient;

  static Future<http.Response> _get(Uri uri, {Map<String, String>? headers}) =>
      (testClient?.get(uri, headers: headers) ?? http.get(uri, headers: headers))
          .timeout(const Duration(seconds: 15));

  /// The device's country as Apple and Spotify spell it, US when unknown.
  static String get country {
    final code = PlatformDispatcher.instance.locale.countryCode?.toLowerCase();
    return code != null && RegExp(r'^[a-z]{2}$').hasMatch(code) ? code : 'us';
  }

  /// Up to 25 shows: Spotify's trending list for [genre] == [trending], else
  /// Apple's chart for the genre (0 for all). A country Apple or Spotify has
  /// no chart for falls back to the US chart.
  static Future<List<PodcastChartEntry>> load({required int genre, String? countryCode}) async {
    final cc = countryCode ?? country;
    if (genre == trending) {
      try {
        final list = await _spotifyTrending(cc);
        if (list.isNotEmpty) return list;
      } catch (e) {
        debugPrint('[PodcastCharts] Spotify trending failed: $e');
      }
      return load(genre: 0, countryCode: cc);
    }
    final list = await _apple(genre, cc);
    if (list.isEmpty && cc != 'us') return _apple(genre, 'us');
    return list;
  }

  static Future<List<PodcastChartEntry>> _spotifyTrending(String cc) async {
    final r = await _get(Uri.https('podcastcharts.byspotify.com', '/api/charts/trending', {'region': cc}));
    if (r.statusCode != 200) throw Exception('HTTP ${r.statusCode}');
    final shows = jsonDecode(utf8.decode(r.bodyBytes));
    if (shows is! List) return const [];
    return [
      for (final s in shows.whereType<Map<String, dynamic>>().take(25))
        if ('${s['showName'] ?? ''}'.trim().isNotEmpty)
          PodcastChartEntry(
            name: '${s['showName']}'.trim(),
            artist: '${s['showPublisher'] ?? ''}',
            imageUrl: '${s['showImageUrl'] ?? ''}',
            category: '',
          ),
    ];
  }

  static Future<List<PodcastChartEntry>> _apple(int genre, String cc) async {
    final genrePart = genre > 0 ? 'genre=$genre/' : '';
    final r = await _get(Uri.parse('https://itunes.apple.com/$cc/rss/toppodcasts/${genrePart}limit=25/json'));
    if (r.statusCode != 200) return const [];
    final entries = (jsonDecode(utf8.decode(r.bodyBytes))['feed']?['entry'] as List?) ?? const [];
    return [
      for (final e in entries.whereType<Map<String, dynamic>>())
        PodcastChartEntry(
          name: e['im:name']?['label'] as String? ?? '',
          artist: e['im:artist']?['label'] as String? ?? '',
          imageUrl: () {
            final images = e['im:image'] as List? ?? const [];
            return images.isNotEmpty ? (images.last['label'] as String? ?? '') : '';
          }(),
          category: e['category']?['attributes']?['label'] as String? ?? '',
          itunesId: e['id'] is Map ? (e['id']['attributes']?['im:id'] as String?) : null,
        ),
    ];
  }

  /// Apple's entry for [entry]: looked up by its id, or for a show from
  /// Spotify, searched by name and publisher in [cc]'s store. Null when
  /// Apple has no such show (a Spotify-only one has no feed to subscribe to).
  static Future<Map<String, dynamic>?> appleShow(PodcastChartEntry entry, {String? countryCode}) async {
    final id = entry.itunesId;
    if (id != null) {
      final r = await _get(Uri.parse('https://itunes.apple.com/lookup?id=$id&entity=podcast'));
      if (r.statusCode != 200) return null;
      final results = (jsonDecode(utf8.decode(r.bodyBytes))['results'] as List?) ?? const [];
      return results.whereType<Map<String, dynamic>>().firstOrNull;
    }
    final r = await _get(Uri.https('itunes.apple.com', '/search', {
      'media': 'podcast',
      'term': entry.name,
      'country': countryCode ?? country,
      'limit': '10',
    }));
    if (r.statusCode != 200) return null;
    final results = ((jsonDecode(utf8.decode(r.bodyBytes))['results'] as List?) ?? const [])
        .whereType<Map<String, dynamic>>()
        .where((s) => '${s['feedUrl'] ?? ''}'.isNotEmpty)
        .toList();
    return bestMatch(entry, results);
  }

  /// The search result that is this show: the same name, and the same
  /// publisher when there are several. Null rather than a guess, so a pick
  /// never subscribes to some other show with a similar name.
  @visibleForTesting
  static Map<String, dynamic>? bestMatch(PodcastChartEntry entry, List<Map<String, dynamic>> results) {
    String plain(Object? s) => '${s ?? ''}'.toLowerCase().replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), '');
    final name = plain(entry.name);
    final named = results.where((s) => plain(s['collectionName'] ?? s['trackName']) == name).toList();
    if (named.isEmpty) return null;
    final artist = plain(entry.artist);
    return named.where((s) => artist.isNotEmpty && plain(s['artistName']) == artist).firstOrNull ?? named.first;
  }
}
