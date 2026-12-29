import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/book_dock.dart';
import 'adaptive_modal.dart';
import 'overlay_toast.dart';

/// Asks which library a Book Dock file goes into. [targetLibraryId] and
/// [targetFolderId] mark the one BookOrbit already set for the file.
Future<BookDockDestination?> pickBookDockDestination(
  BuildContext context,
  List<BookDockDestination> destinations, {
  String? targetLibraryId,
  String? targetFolderId,
}) {
  final l = AppLocalizations.of(context)!;
  final cs = Theme.of(context).colorScheme;
  final tt = Theme.of(context).textTheme;
  // A library with more than one folder names the folder too.
  final folderCount = <String, int>{};
  for (final d in destinations) {
    folderCount[d.libraryId] = (folderCount[d.libraryId] ?? 0) + 1;
  }
  return showAdaptiveActionMenu<BookDockDestination>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    desktopScrollWrap: false,
    builder: (ctx) => SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.of(ctx).size.height * 0.6),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(l.bookDockPickLibrary, style: tt.titleLarge?.copyWith(fontWeight: FontWeight.w600)),
            ),
          ),
          Flexible(
            child: ListView(shrinkWrap: true, padding: const EdgeInsets.only(bottom: 16), children: [
              for (final d in destinations)
                ListTile(
                  leading: Icon(Icons.auto_stories_rounded, color: cs.onSurfaceVariant),
                  title: Text(d.libraryName),
                  subtitle: (folderCount[d.libraryId] ?? 0) > 1 ? Text(d.folderName) : null,
                  trailing: d.libraryId == targetLibraryId && d.folderId == targetFolderId
                      ? Icon(Icons.check_circle_rounded, color: cs.primary)
                      : null,
                  onTap: () => Navigator.pop(ctx, d),
                ),
            ]),
          ),
        ]),
      ),
    ),
  );
}

/// What the selection bar does in the Book Dock, one file after another so
/// each goes through the same steps as its own page. Every action answers
/// true when the whole selection is dealt with, false when some of it is
/// left, and null when it was called off.
abstract final class BookDockBatch {
  static String _id(Map<String, dynamic> item) => item['id'] as String? ?? '';

  /// Files the server is still reading or looking up can't be filed or
  /// looked up again yet.
  static List<Map<String, dynamic>> _settled(List<Map<String, dynamic>> items) =>
      [for (final i in items) if (!(BookDockInfo.of(i)?.isWorking ?? false)) i];

  static Future<bool?> addToLibrary(
    BuildContext context,
    List<Map<String, dynamic>> items, {
    void Function(int done, int total)? onProgress,
  }) async {
    if (items.isEmpty) return null;
    final l = AppLocalizations.of(context)!;
    final api = context.read<AuthProvider>().apiService;
    final lib = context.read<LibraryProvider>();
    if (api == null) return false;
    final destinations = await api.bookDockDestinations();
    if (!context.mounted) return false;
    if (destinations.isEmpty) {
      showOverlayToast(context, l.bookDockNoLibraries, icon: Icons.lock_outline_rounded);
      return false;
    }
    final picked = await pickBookDockDestination(context, destinations);
    if (picked == null) return null;
    final ready = _settled(items);
    var added = 0;
    for (var i = 0; i < ready.length; i++) {
      onProgress?.call(i, ready.length);
      final result = await api.fileBookDockItem(_id(ready[i]), picked);
      if (result.success) added++;
    }
    onProgress?.call(ready.length, ready.length);
    if (added > 0) await lib.refresh();
    if (!context.mounted) return added == items.length;
    showOverlayToast(
      context,
      added == items.length
          ? l.bookDockBulkFiled(added, picked.libraryName)
          : l.bookDockBulkFiledSome(added, items.length, picked.libraryName),
      icon: added == items.length ? Icons.library_add_check_rounded : Icons.error_outline_rounded,
    );
    return added == items.length;
  }

  static Future<bool?> useFoundDetails(
    BuildContext context,
    List<Map<String, dynamic>> items, {
    void Function(int done, int total)? onProgress,
  }) async {
    if (items.isEmpty) return null;
    final l = AppLocalizations.of(context)!;
    final api = context.read<AuthProvider>().apiService;
    final lib = context.read<LibraryProvider>();
    if (api == null) return false;
    final found = [for (final i in items) if (BookDockInfo.of(i)?.detailsState == 'fetched') i];
    if (found.isEmpty) {
      showOverlayToast(context, l.bookDockUseFoundFailed, icon: Icons.error_outline_rounded);
      return false;
    }
    var used = 0;
    for (var i = 0; i < found.length; i++) {
      onProgress?.call(i, found.length);
      if (await api.useFoundBookDockDetails(_id(found[i]))) used++;
    }
    onProgress?.call(found.length, found.length);
    if (used > 0) await lib.refresh();
    if (!context.mounted) return used == items.length;
    showOverlayToast(
      context,
      l.bookDockBulkUsedFound(used, items.length),
      icon: used > 0 ? Icons.auto_fix_high_rounded : Icons.error_outline_rounded,
    );
    return used == items.length;
  }

  static Future<bool?> lookUpAgain(
    BuildContext context,
    List<Map<String, dynamic>> items, {
    void Function(int done, int total)? onProgress,
  }) async {
    if (items.isEmpty) return null;
    final l = AppLocalizations.of(context)!;
    final api = context.read<AuthProvider>().apiService;
    final lib = context.read<LibraryProvider>();
    if (api == null) return false;
    final ready = _settled(items);
    var asked = 0;
    for (var i = 0; i < ready.length; i++) {
      onProgress?.call(i, ready.length);
      if (await api.lookUpBookDockDetails(_id(ready[i]))) asked++;
    }
    onProgress?.call(ready.length, ready.length);
    if (asked > 0) await lib.refresh();
    if (!context.mounted) return asked == items.length;
    showOverlayToast(
      context,
      asked > 0 ? l.bookDockBulkLookingUp(asked) : l.bookDockLookUpFailed,
      icon: asked > 0 ? Icons.refresh_rounded : Icons.error_outline_rounded,
    );
    return asked == items.length;
  }

  static Future<bool?> remove(
    BuildContext context,
    List<Map<String, dynamic>> items, {
    void Function(int done, int total)? onProgress,
  }) async {
    if (items.isEmpty) return null;
    final l = AppLocalizations.of(context)!;
    final api = context.read<AuthProvider>().apiService;
    final lib = context.read<LibraryProvider>();
    if (api == null) return false;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.bookDockRemoveTitle),
        content: Text(l.bookDockBulkRemoveBody(items.length)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.remove, style: TextStyle(color: Theme.of(ctx).colorScheme.error)),
          ),
        ],
      ),
    );
    if (ok != true) return null;
    var removed = 0;
    for (var i = 0; i < items.length; i++) {
      onProgress?.call(i, items.length);
      if (await api.removeBookDockItem(_id(items[i]))) removed++;
    }
    onProgress?.call(items.length, items.length);
    if (removed > 0) await lib.refresh();
    if (!context.mounted) return removed == items.length;
    showOverlayToast(
      context,
      removed == items.length
          ? l.bookDockBulkRemoved(removed)
          : l.bookDockBulkRemovedSome(removed, items.length),
      icon: removed == items.length ? Icons.delete_outline_rounded : Icons.error_outline_rounded,
    );
    return removed == items.length;
  }
}
