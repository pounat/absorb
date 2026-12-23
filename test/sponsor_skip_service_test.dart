import 'dart:convert';

import 'package:absorb/services/player_settings.dart';
import 'package:absorb/services/sponsor_skip_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SponsorSkipService.classifyTitle', () {
    test('detects sponsor and ad titles without false positives', () {
      expect(
        SponsorSkipService.classifyTitle('Sponsor: NordVPN'),
        SponsorSegmentKind.sponsor,
      );
      expect(
        SponsorSkipService.classifyTitle('Mid-roll Ad Break'),
        SponsorSegmentKind.sponsor,
      );
      expect(
        SponsorSkipService.classifyTitle('Brought to you by Acme'),
        SponsorSegmentKind.sponsor,
      );
      expect(
        SponsorSkipService.classifyTitle('Paid Partnership'),
        SponsorSegmentKind.sponsor,
      );
      // Should not false-positive on "ad" inside normal words.
      expect(SponsorSkipService.classifyTitle('Podcast Shadowing'), isNull);
      expect(SponsorSkipService.classifyTitle('Advanced Topics'), isNull);
    });

    test('respects includeIntroOutro flag', () {
      expect(SponsorSkipService.classifyTitle('Intro'), isNull);
      expect(SponsorSkipService.classifyTitle('Outro & Credits'), isNull);
      expect(
        SponsorSkipService.classifyTitle('Intro', includeIntroOutro: true),
        SponsorSegmentKind.introOutro,
      );
      expect(
        SponsorSkipService.classifyTitle(
          'End Credits',
          includeIntroOutro: true,
        ),
        SponsorSegmentKind.introOutro,
      );
    });

    test('matches custom keywords', () {
      expect(
        SponsorSkipService.classifyTitle(
          'Patreon Shoutouts',
          customKeywords: const ['patreon', 'merch'],
        ),
        SponsorSegmentKind.custom,
      );
    });
  });

  group('SponsorSkipService.detectSegments', () {
    test('extracts and merges adjacent sponsor chapters', () {
      final chapters = [
        {'title': 'Intro', 'start': 0.0, 'end': 30.0},
        {'title': 'Pre-roll Sponsor', 'start': 30.0, 'end': 90.0},
        {'title': 'Ad Read: Squarespace', 'start': 90.0, 'end': 150.0},
        {'title': 'Main Discussion', 'start': 150.0, 'end': 900.0},
      ];

      final segments = SponsorSkipService.detectSegments(chapters: chapters);
      expect(segments, hasLength(1));
      expect(segments.first.start, 30.0);
      expect(segments.first.end, 150.0);
    });

    test('falls back to HTML show-notes timestamps when chapters lack sponsors',
        () {
      const html = '''
        <p>00:00 Welcome<br/>
        02:15 - Sponsor: Factor Meals<br/>
        04:00 Deep Dive<br/>
        [15:00 - 16:30] Ad Break<br/>
        16:30 Q&amp;A</p>
      ''';

      final segments = SponsorSkipService.detectSegments(
        chapters: const [],
        description: html,
        totalDuration: 1800,
      );
      expect(segments, hasLength(2));
      expect(segments[0].start, 135.0);
      expect(segments[0].end, 240.0);
      expect(segments[1].start, 900.0);
      expect(segments[1].end, 990.0);
    });

    test('findSegmentAt respects end buffer', () {
      const seg = SponsorSegment(
        start: 30.0,
        end: 90.0,
        label: 'Sponsor',
        kind: SponsorSegmentKind.sponsor,
      );
      expect(SponsorSkipService.findSegmentAt([seg], 29.9), isNull);
      expect(SponsorSkipService.findSegmentAt([seg], 30.0), isNotNull);
      expect(SponsorSkipService.findSegmentAt([seg], 89.4), isNotNull);
      expect(SponsorSkipService.findSegmentAt([seg], 89.6), isNull);
    });
  });

  group('Opt-in settings and per-show overrides', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('global sponsor skip defaults to false (opt-in)', () async {
      expect(await PlayerSettings.getPodcastSponsorSkipEnabled(), isFalse);
      expect(await SponsorSkipService.isEnabledForShow('show-1'), isFalse);

      await PlayerSettings.setPodcastSponsorSkipEnabled(true);
      expect(await SponsorSkipService.isEnabledForShow('show-1'), isTrue);

      await PlayerSettings.setPodcastSponsorSkipOverride('show-1', false);
      expect(await SponsorSkipService.isEnabledForShow('show-1'), isFalse);

      await PlayerSettings.setPodcastSponsorSkipOverride('show-1', null);
      expect(await SponsorSkipService.isEnabledForShow('show-1'), isTrue);
    });

    test('SponsorBlock settings default to enabled with sponsor & selfpromo',
        () async {
      expect(
        await PlayerSettings.getPodcastSponsorSkipSponsorBlock(),
        isTrue,
      );
      expect(
        await PlayerSettings.getPodcastSponsorBlockCategories(),
        equals(['sponsor', 'selfpromo']),
      );

      await PlayerSettings.setPodcastSponsorSkipSponsorBlock(false);
      expect(
        await PlayerSettings.getPodcastSponsorSkipSponsorBlock(),
        isFalse,
      );

      await PlayerSettings.setPodcastSponsorBlockCategories(
        ['sponsor', 'interaction', 'filler'],
      );
      expect(
        await PlayerSettings.getPodcastSponsorBlockCategories(),
        equals(['sponsor', 'interaction', 'filler']),
      );
    });
  });

  group('YouTube ID extraction', () {
    test('extractYouTubeVideoId supports common YouTube URL and guid formats',
        () {
      expect(
        SponsorSkipService.extractYouTubeVideoId(
          'https://www.youtube.com/watch?v=dQw4w9WgXcQ&t=42s',
        ),
        'dQw4w9WgXcQ',
      );
      expect(
        SponsorSkipService.extractYouTubeVideoId(
          'https://youtu.be/abcDEF_1234?si=xyz',
        ),
        'abcDEF_1234',
      );
      expect(
        SponsorSkipService.extractYouTubeVideoId(
          'https://www.youtube.com/live/LiveId12345',
        ),
        'LiveId12345',
      );
      expect(
        SponsorSkipService.extractYouTubeVideoId('yt:video:FeedVid1234'),
        'FeedVid1234',
      );
      expect(
        SponsorSkipService.extractYouTubeVideoId(
          'Podcast Episode [YtDlpId1234].m4a',
          allowBracketId: true,
        ),
        'YtDlpId1234',
      );
      expect(
        SponsorSkipService.extractYouTubeVideoId(
          'https://example.com/podcast/episode-1.mp3',
        ),
        isNull,
      );
    });

    test('extractYouTubeVideoIdFromEpisode checks enclosure, guid, filename, and description',
        () {
      expect(
        SponsorSkipService.extractYouTubeVideoIdFromEpisode({
          'enclosure': {'url': 'https://youtu.be/EncId123456'},
          'description': 'Watch https://youtube.com/watch?v=DescId12345',
        }),
        'EncId123456',
      );

      expect(
        SponsorSkipService.extractYouTubeVideoIdFromEpisode({
          'guid': 'yt:video:GuidId12345',
        }),
        'GuidId12345',
      );

      expect(
        SponsorSkipService.extractYouTubeVideoIdFromEpisode({
          'audioFile': {
            'metadata': {'filename': 'Ep 42 [FileId12345].opus'},
          },
        }),
        'FileId12345',
      );

      expect(
        SponsorSkipService.extractYouTubeVideoIdFromEpisode({
          'description':
              '<p>Watch on YouTube: <a href="https://www.youtube.com/watch?v=DescId12345">link</a></p>',
        }),
        'DescId12345',
      );
    });
  });

  group('SponsorBlock API parsing and client', () {
    setUp(() {
      SponsorSkipService.clearSponsorBlockCache();
    });

    test('parseSponsorBlockResponse filters by videoID and skip actionType', () {
      final body = jsonEncode([
        {
          'videoID': 'otherVid1234',
          'segments': [
            {
              'segment': [10.0, 20.0],
              'category': 'sponsor',
              'actionType': 'skip',
            },
          ],
        },
        {
          'videoID': 'dQw4w9WgXcQ',
          'segments': [
            {
              'segment': [0.0, 1800.0],
              'category': 'sponsor',
              'actionType': 'full',
            },
            {
              'segment': [30.0, 75.5],
              'category': 'sponsor',
              'actionType': 'skip',
            },
            {
              'segment': [120.0, 150.0],
              'category': 'selfpromo',
              'actionType': 'skip',
            },
            {
              'segment': [200.0, 200.0],
              'category': 'poi_highlight',
              'actionType': 'poi',
            },
          ],
        },
      ]);

      final segments =
          SponsorSkipService.parseSponsorBlockResponse(body, 'dQw4w9WgXcQ');
      expect(segments, hasLength(2));
      expect(segments[0].start, 30.0);
      expect(segments[0].end, 75.5);
      expect(segments[0].label, 'Sponsor');
      expect(segments[0].kind, SponsorSegmentKind.sponsor);
      expect(segments[1].start, 120.0);
      expect(segments[1].end, 150.0);
      expect(segments[1].label, 'Self-promotion');
    });

    test('fetchSponsorBlockSegments queries hash-prefix endpoint and handles 404',
        () async {
      Uri? capturedUri;
      final mockOk = MockClient((req) async {
        capturedUri = req.url;
        return http.Response(
          jsonEncode([
            {
              'videoID': 'dQw4w9WgXcQ',
              'segments': [
                {
                  'segment': [45.0, 95.0],
                  'category': 'sponsor',
                  'actionType': 'skip',
                },
                {
                  'segment': [0.0, 15.0],
                  'category': 'intro',
                  'actionType': 'skip',
                },
              ],
            },
          ]),
          200,
        );
      });

      final segments = await SponsorSkipService.fetchSponsorBlockSegments(
        'dQw4w9WgXcQ',
        categories: const ['sponsor', 'selfpromo'],
        includeIntroOutro: true,
        client: mockOk,
      );

      expect(capturedUri, isNotNull);
      expect(capturedUri!.host, 'sponsor.ajay.app');
      expect(capturedUri!.path, startsWith('/api/skipSegments/'));
      // sha256('dQw4w9WgXcQ') prefix is 4 hex chars
      expect(capturedUri!.path.split('/').last.length, 4);
      expect(
        capturedUri!.queryParametersAll['category'],
        containsAll(['sponsor', 'selfpromo', 'intro', 'outro']),
      );
      expect(segments, hasLength(2));
      expect(segments[0].kind, SponsorSegmentKind.introOutro);
      expect(segments[1].kind, SponsorSegmentKind.sponsor);

      final mock404 = MockClient((_) async => http.Response('Not Found', 404));
      final empty = await SponsorSkipService.fetchSponsorBlockSegments(
        'dQw4w9WgXcQ',
        client: mock404,
      );
      expect(empty, isEmpty);
    });

    test('extracts YouTube IDs from metaTags, HTML-encoded URLs, folder paths, and bare IDs', () {
      expect(
        SponsorSkipService.extractYouTubeVideoId(
          'https://www.youtube.com/watch?app=desktop&amp;v=dQw4w9WgXcQ',
        ),
        'dQw4w9WgXcQ',
      );
      expect(
        SponsorSkipService.extractYouTubeVideoId(
          'dQw4w9WgXcQ',
          allowBareId: true,
        ),
        'dQw4w9WgXcQ',
      );
      expect(
        SponsorSkipService.extractYouTubeVideoIdFromEpisode({
          'audioFile': {
            'metadata': {
              'path': '/podcasts/Show/Episode [9bZkp7q19f0]/audio.m4a',
            },
          },
        }),
        '9bZkp7q19f0',
      );
      expect(
        SponsorSkipService.extractYouTubeVideoIdFromEpisode({
          'audioFile': {
            'metaTags': {
              'tagPurl': 'https://youtu.be/jNQXAC9IVRw',
            },
          },
        }),
        'jNQXAC9IVRw',
      );
    });

    test('parseYouTubeSearchResponse matches full episode by title and duration', () {
      const fakeHtml = '''
<html><script>var ytInitialData = {
  "contents": {
    "twoColumnSearchResultsRenderer": {
      "primaryContents": {
        "sectionListRenderer": {
          "contents": [
            {
              "itemSectionRenderer": {
                "contents": [
                  {
                    "videoRenderer": {
                      "videoId": "shortClip11",
                      "title": {"runs": [{"text": "Great Tech Episode Highlight"}]},
                      "lengthText": {"simpleText": "2:15"}
                    }
                  },
                  {
                    "videoRenderer": {
                      "videoId": "fullEpId123",
                      "title": {"runs": [{"text": "Great Tech Episode - Full Podcast"}]},
                      "lengthText": {"simpleText": "1:02:10"}
                    }
                  }
                ]
              }
            }
          ]
        }
      }
    }
  }
};</script></html>
''';
      expect(
        SponsorSkipService.parseYouTubeSearchResponse(
          fakeHtml,
          episodeTitle: 'Great Tech Episode',
          expectedDurationSeconds: 3700,
        ),
        'fullEpId123',
      );
    });

    test('PlayerSettings stores per-episode YouTube ID override', () async {
      await PlayerSettings.setPodcastEpisodeYouTubeId(
        'item1',
        'ep1',
        'dQw4w9WgXcQ',
      );
      expect(
        await PlayerSettings.getPodcastEpisodeYouTubeId('item1', 'ep1'),
        'dQw4w9WgXcQ',
      );
      await PlayerSettings.setPodcastEpisodeYouTubeId('item1', 'ep1', null);
      expect(
        await PlayerSettings.getPodcastEpisodeYouTubeId('item1', 'ep1'),
        isNull,
      );
    });

    test('alignSponsorBlockSegments splits ~60s Megaphone DAI into 30s pre-roll + 30s post-roll', () {
      const sbBody = '''
[
  {
    "videoID": "Z8Jzv3eXy30",
    "segments": [
      {
        "category": "sponsor",
        "actionType": "skip",
        "segment": [129.0, 140.0],
        "videoDuration": 14758.0
      }
    ]
  }
]
''';
      final ytDur = SponsorSkipService.parseSponsorBlockVideoDuration(
        sbBody,
        'Z8Jzv3eXy30',
      );
      expect(ytDur, 14758.0);

      final raw = SponsorSkipService.parseSponsorBlockResponse(
        sbBody,
        'Z8Jzv3eXy30',
      );
      final aligned = SponsorSkipService.alignSponsorBlockSegments(
        raw,
        episodeDurationSeconds: 14818.0, // +60s Megaphone (30s pre + 30s post)
        ytVideoDurationSeconds: ytDur,
      );
      expect(aligned, hasLength(3));
      expect(aligned[0].start, 0.0);
      expect(aligned[0].end, 30.0);
      expect(aligned[0].label, 'Pre-roll ad');
      expect(aligned[1].start, 159.0);
      expect(aligned[1].end, 170.0);
      expect(aligned[2].start, 14788.0);
      expect(aligned[2].end, 14818.0);
      expect(aligned[2].label, 'Post-roll ad');
    });

    test('computeAlignment handles no-DAI, pre-roll-only, symmetric DAI, and manual override', () {
      // No DAI (delta 0.1s)
      final none = SponsorSkipService.computeAlignment(
        episodeDurationSeconds: 15321.5,
        ytVideoDurationSeconds: 15321.4,
      );
      expect(none.preRollOffsetSeconds, 0.0);
      expect(none.postRollDurationSeconds, 0.0);
      expect(none.isManualOverride, isFalse);

      // Single 30s pre-roll only (delta 30s)
      final preOnly = SponsorSkipService.computeAlignment(
        episodeDurationSeconds: 10030.0,
        ytVideoDurationSeconds: 10000.0,
      );
      expect(preOnly.preRollOffsetSeconds, 30.0);
      expect(preOnly.postRollDurationSeconds, 0.0);

      // Asymmetric Megaphone pod (56.2s = 30s pre + 26.2s post)
      final asym = SponsorSkipService.computeAlignment(
        episodeDurationSeconds: 11214.9,
        ytVideoDurationSeconds: 11158.7,
      );
      expect(asym.preRollOffsetSeconds, 30.0);
      expect(asym.postRollDurationSeconds, closeTo(26.2, 0.05));

      // Manual override (+15s) keeps remaining post-roll
      final manual = SponsorSkipService.computeAlignment(
        episodeDurationSeconds: 11214.9,
        ytVideoDurationSeconds: 11158.7,
        manualOffsetSeconds: 15.0,
      );
      expect(manual.preRollOffsetSeconds, 15.0);
      expect(manual.postRollDurationSeconds, closeTo(41.2, 0.05));
      expect(manual.isManualOverride, isTrue);
    });

    test('shiftChapters shifts YouTube chapters by pre-roll offset cleanly', () {
      final raw = [
        {'id': 0, 'title': 'Intro', 'start': 0.0, 'end': 60.0},
        {'id': 1, 'title': 'Main Topic', 'start': 60.0, 'end': 3600.0},
      ];
      final shifted = SponsorSkipService.shiftChapters(
        raw,
        offsetSeconds: 30.0,
        totalDuration: 3660.0,
      );
      expect(shifted[0]['start'], 30.0);
      expect(shifted[0]['end'], 90.0);
      expect(shifted[1]['start'], 90.0);
      expect(shifted[1]['end'], 3630.0);
    });

    test('PlayerSettings stores cached auto YouTube ID and per-episode sync offset', () async {
      await PlayerSettings.setPodcastCachedYouTubeId('item1', 'ep1', 'O5Hv6InVoG8');
      expect(await PlayerSettings.getPodcastCachedYouTubeId('item1', 'ep1'), 'O5Hv6InVoG8');
      await PlayerSettings.setPodcastCachedYouTubeId('item1', 'ep1', null);
      expect(await PlayerSettings.getPodcastCachedYouTubeId('item1', 'ep1'), isNull);

      await PlayerSettings.setPodcastSponsorOffset('item1', 'ep1', 25.0);
      expect(await PlayerSettings.getPodcastSponsorOffset('item1', 'ep1'), 25.0);
      await PlayerSettings.setPodcastSponsorOffset('item1', 'ep1', null);
      expect(await PlayerSettings.getPodcastSponsorOffset('item1', 'ep1'), isNull);
    });
  });

  group('YouTube chapter extraction', () {
    setUp(() {
      SponsorSkipService.clearSponsorBlockCache();
    });

    test('parses structured chapterRenderer entries from ytInitialData', () {
      const html = '''
<html><script>var ytInitialData = {
  "playerOverlays": {
    "playerOverlayRenderer": {
      "decoratedPlayerBarRenderer": {
        "decoratedPlayerBarRenderer": {
          "playerBar": {
            "multiMarkersPlayerBarRenderer": {
              "markersMap": [{
                "value": {
                  "chapters": [
                    {"chapterRenderer": {"title": {"simpleText": "Intro"}, "timeRangeStartMillis": 0}},
                    {"chapterRenderer": {"title": {"simpleText": "Sponsor: Acme"}, "timeRangeStartMillis": 60000}},
                    {"chapterRenderer": {"title": {"simpleText": "Main Topic"}, "timeRangeStartMillis": 150000}}
                  ]
                }
              }]
            }
          }
        }
      }
    }
  }
};</script></html>
''';
      final chapters = SponsorSkipService.parseYouTubeChaptersFromHtml(
        html,
        totalDuration: 3600,
      );
      expect(chapters, hasLength(3));
      expect(chapters[0], {'id': 0, 'title': 'Intro', 'start': 0.0, 'end': 60.0});
      expect(
        chapters[1],
        {'id': 1, 'title': 'Sponsor: Acme', 'start': 60.0, 'end': 150.0},
      );
      expect(
        chapters[2],
        {'id': 2, 'title': 'Main Topic', 'start': 150.0, 'end': 3600.0},
      );
    });

    test('falls back to ytInitialPlayerResponse shortDescription timestamps', () {
      const html = '''
<html><script>var ytInitialPlayerResponse = {
  "videoDetails": {
    "shortDescription": "Show notes\\n00:00 Welcome\\n12:30 News roundup\\n1:02:15 Deep dive"
  }
};</script></html>
''';
      final chapters = SponsorSkipService.parseYouTubeChaptersFromHtml(
        html,
        totalDuration: 4500,
      );
      expect(chapters, hasLength(3));
      expect(chapters[0]['title'], 'Welcome');
      expect(chapters[0]['start'], 0.0);
      expect(chapters[0]['end'], 750.0);
      expect(chapters[1]['title'], 'News roundup');
      expect(chapters[1]['start'], 750.0);
      expect(chapters[1]['end'], 3735.0);
      expect(chapters[2]['title'], 'Deep dive');
      expect(chapters[2]['start'], 3735.0);
      expect(chapters[2]['end'], 4500.0);
    });

    test('fetchYouTubeChapters fetches watch page and caches result', () async {
      int calls = 0;
      final client = MockClient((req) async {
        calls++;
        expect(req.url.host, 'www.youtube.com');
        expect(req.url.queryParameters['v'], 'dQw4w9WgXcQ');
        return http.Response(
          '<html><script>var ytInitialData = {"chapters":[{"chapterRenderer":{"title":{"simpleText":"Start"},"timeRangeStartMillis":0}},{"chapterRenderer":{"title":{"simpleText":"Part 2"},"timeRangeStartMillis":120000}}]};</script></html>',
          200,
        );
      });

      final chapters = await SponsorSkipService.fetchYouTubeChapters(
        'dQw4w9WgXcQ',
        totalDuration: 600,
        client: client,
      );
      expect(calls, 1);
      expect(chapters, hasLength(2));
      expect(chapters[0]['title'], 'Start');
      expect(chapters[1]['title'], 'Part 2');
    });

    test('PlayerSettings stores YouTube chapters toggle and cache', () async {
      expect(await PlayerSettings.getPodcastYouTubeChaptersEnabled(), isTrue);
      await PlayerSettings.setPodcastYouTubeChaptersEnabled(false);
      expect(await PlayerSettings.getPodcastYouTubeChaptersEnabled(), isFalse);
      await PlayerSettings.setPodcastYouTubeChaptersEnabled(true);
      expect(await PlayerSettings.getPodcastYouTubeChaptersEnabled(), isTrue);

      await PlayerSettings.setPodcastYouTubeChaptersCache(
        'item1',
        'ep1',
        '{"checkedAtMs":123,"videoId":"abc","chapters":[]}',
      );
      expect(
        await PlayerSettings.getPodcastYouTubeChaptersCache('item1', 'ep1'),
        '{"checkedAtMs":123,"videoId":"abc","chapters":[]}',
      );
    });
  });
}
