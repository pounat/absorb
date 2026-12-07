import 'dart:convert';
import 'dart:io';

import 'package:absorb/utils/passage_match.dart';
import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';

String _writeTempEpub(Directory dir, Map<String, String> files) {
  final archive = Archive();
  for (final entry in files.entries) {
    final bytes = utf8.encode(entry.value);
    archive.addFile(ArchiveFile(entry.key, bytes.length, bytes));
  }
  final out = File('${dir.path}/test.epub');
  out.writeAsBytesSync(ZipEncoder().encode(archive));
  return out.path;
}

void main() {
  test('correctFromEpub matches Japanese passage and snaps to Japanese sentences', () {
    final tmp = Directory.systemTemp.createTempSync('passage_match_jp_');
    addTearDown(() => tmp.deleteSync(recursive: true));

    final xhtml = '''
<html><body>
<p>まえがき。これは関係のない文章です。テストのための段落です。ここに十分な長さの前置きを入れて、セクション全体の文字数がしきい値を超えるようにしておきます。さらに少しだけ文章を足して、現実の電子書籍の章に近い長さにします。</p>
<p>吾輩は猫である。名前はまだ無い。どこで生れたかとんと見当がつかぬ。何でも薄暗いじめじめした所でニャーニャー泣いていた事だけは記憶している。</p>
<p>あとがき。別の文章が続きます。物語はこのあとさらに続いていきますが、これはテスト用の本文なのでここで締めくくります。</p>
</body></html>
''';
    final epubPath = _writeTempEpub(tmp, {'OEBPS/ch1.xhtml': xhtml});
    final matched = correctFromEpub((
      epubPath: epubPath,
      transcript: '吾輩は猫である名前はまだないどこで生れたかとんと見当がつかぬ',
    ));

    expect(matched, isNotNull);
    expect(matched, contains('吾輩は猫である。'));
    expect(matched, contains('名前はまだ無い。'));
  });

  test('correctFromEpub still matches English passage accurately', () {
    final tmp = Directory.systemTemp.createTempSync('passage_match_en_');
    addTearDown(() => tmp.deleteSync(recursive: true));

    final xhtml = '''
<html><body>
<p>It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife. However little known the feelings or views of such a man may be on his first entering a neighbourhood, this truth is so well fixed in the minds of the surrounding families.</p>
</body></html>
''';
    final epubPath = _writeTempEpub(tmp, {'OEBPS/ch1.xhtml': xhtml});
    final matched = correctFromEpub((
      epubPath: epubPath,
      transcript: 'It is a truth universally acknowledged that a single man in possession of a good fortune must be in want of a wife',
    ));

    expect(matched, isNotNull);
    expect(matched, startsWith('It is a truth universally acknowledged'));
  });
}
