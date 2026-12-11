import 'dart:io';

import 'package:file/memory.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

/// A browser has no files, and the reader is written around them: the book,
/// its saved page positions, the narration timings. In a browser `File` and
/// `Directory` are kept in memory instead, for as long as the tab is open.
void useMemoryFilesInBrowser() {
  if (kIsWeb) IOOverrides.global = _MemoryFiles();
}

/// Where the app keeps its own files. In a browser this is a folder in
/// memory, since there is no system folder to ask for.
Future<Directory> appSupportFolder() async {
  if (!kIsWeb) return getApplicationSupportDirectory();
  final dir = Directory('/absorb');
  if (!dir.existsSync()) dir.createSync(recursive: true);
  return dir;
}

final class _MemoryFiles extends IOOverrides {
  final MemoryFileSystem _files = MemoryFileSystem();

  @override
  Directory createDirectory(String path) => _files.directory(path);

  @override
  File createFile(String path) => _files.file(path);

  @override
  Link createLink(String path) => _files.link(path);

  @override
  Directory getCurrentDirectory() => _files.currentDirectory;

  @override
  Directory getSystemTempDirectory() => _files.systemTempDirectory;

  @override
  Future<FileStat> stat(String path) => _files.stat(path);

  @override
  FileStat statSync(String path) => _files.statSync(path);

  @override
  Future<bool> fseIdentical(String path1, String path2) => _files.identical(path1, path2);

  @override
  bool fseIdenticalSync(String path1, String path2) => _files.identicalSync(path1, path2);

  @override
  Future<FileSystemEntityType> fseGetType(String path, bool followLinks) =>
      _files.type(path, followLinks: followLinks);

  @override
  FileSystemEntityType fseGetTypeSync(String path, bool followLinks) =>
      _files.typeSync(path, followLinks: followLinks);
}
