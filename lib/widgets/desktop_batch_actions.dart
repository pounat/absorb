import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'expressive.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/api_service.dart';
import '../services/audio_player_service.dart';
import '../services/bookorbit_admin.dart';
import '../services/download_service.dart';
import '../services/wording.dart';
import 'delete_confirm_dialog.dart';
import 'overlay_toast.dart';

class DesktopQuickMatchOptions {
  final String provider;
  final bool overrideCover;
  final bool overrideDetails;

  const DesktopQuickMatchOptions({
    required this.provider,
    required this.overrideCover,
    required this.overrideDetails,
  });
}

Future<DesktopQuickMatchOptions?> showDesktopQuickMatchDialog(
  BuildContext context, {
  required List<String> providers,
  required String initialProvider,
}) {
  final availableProviders = providers.isEmpty
      ? <String>[initialProvider]
      : providers.toSet().toList();
  var provider = availableProviders.contains(initialProvider)
      ? initialProvider
      : availableProviders.first;
  var overrideCover = true;
  var overrideDetails = true;
  final l = AppLocalizations.of(context)!;

  return showDialog<DesktopQuickMatchOptions>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (context, setLocalState) => AlertDialog(
        title: Text(l.quickMatch),
        content: SizedBox(
          width: 360,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DropdownButtonFormField<String>(
                initialValue: provider,
                decoration: InputDecoration(labelText: l.libProvider),
                items: [
                  for (final value in availableProviders)
                    DropdownMenuItem(value: value, child: Text(value)),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setLocalState(() => provider = value);
                  }
                },
              ),
              const SizedBox(height: 12),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.desktopReplaceCovers),
                value: overrideCover,
                onChanged: (value) =>
                    setLocalState(() => overrideCover = value ?? false),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.desktopReplaceDetails),
                value: overrideDetails,
                onChanged: (value) =>
                    setLocalState(() => overrideDetails = value ?? false),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(
              dialogContext,
              DesktopQuickMatchOptions(
                provider: provider,
                overrideCover: overrideCover,
                overrideDetails: overrideDetails,
              ),
            ),
            child: Text(l.quickMatch),
          ),
        ],
      ),
    ),
  );
}

class DesktopBatchActions {
  const DesktopBatchActions._();

  /// Queue downloads for the picked books without playing any of them.
  /// Books already downloaded or downloading are skipped; the download
  /// service queues past its concurrency limit on its own.
  static Future<bool?> download(
    BuildContext context,
    List<Map<String, dynamic>> items,
  ) async {
    final api = context.read<AuthProvider>().apiService;
    if (api == null || items.isEmpty) return false;
    final l = AppLocalizations.of(context)!;
    final libraryId = context.read<LibraryProvider>().selectedLibraryId;
    final dl = DownloadService();
    var queued = 0;
    for (final item in items) {
      final id = item['id'] as String?;
      if (id == null || dl.isDownloaded(id) || dl.isDownloading(id)) continue;
      final media = item['media'] as Map<String, dynamic>? ?? const {};
      final meta = media['metadata'] as Map<String, dynamic>? ?? const {};
      await dl.downloadItem(
        api: api,
        itemId: id,
        title: meta['title'] as String? ?? l.unknown,
        author: meta['authorName'] as String? ?? '',
        coverUrl: api.getCoverUrl(id),
        libraryId: item['libraryId'] as String? ?? libraryId,
      );
      queued++;
    }
    if (context.mounted) {
      showOverlayToast(
        context,
        queued > 0 ? l.batchDownloadQueued(queued) : l.batchDownloadNothingNew,
        icon: Icons.download_rounded,
      );
    }
    return true;
  }

  /// [onProgress] hears how many books are done, on servers that report it.
  static Future<bool?> quickMatch(
    BuildContext context,
    List<String> itemIds, {
    void Function(int done, int total)? onProgress,
  }) async {
    if (itemIds.isEmpty) return null;
    final auth = context.read<AuthProvider>();
    final lib = context.read<LibraryProvider>();
    final api = auth.apiService;
    if (api == null) return false;
    if (api is BookOrbitApiService) {
      return _bookOrbitQuickMatch(context, api, itemIds, onProgress);
    }

    final libraryProvider =
        lib.selectedLibrary?['provider']?.toString().trim() ?? '';
    final providers = await api.getMetadataProviders();
    if (!context.mounted) return null;
    final initialProvider = libraryProvider.isNotEmpty
        ? libraryProvider
        : (providers.isNotEmpty ? providers.first : 'audible');
    final options = await showDesktopQuickMatchDialog(
      context,
      providers: providers,
      initialProvider: initialProvider,
    );
    if (options == null || !context.mounted) return null;

    final success = await api.quickMatchLibraryItems(
      itemIds,
      provider: options.provider,
      overrideCover: options.overrideCover,
      overrideDetails: options.overrideDetails,
    );
    if (!context.mounted) return success;
    final l = AppLocalizations.of(context)!;
    showOverlayToast(
      context,
      success
          ? l.adminMatchingStarted(l.selectedCount(itemIds.length))
          : l.failedToUpdateMetadata,
      icon: success
          ? Icons.check_circle_outline_rounded
          : Icons.error_outline_rounded,
    );
    return success;
  }

  /// BookOrbit fills each book by its own metadata rules, so there is no
  /// provider or replace choice, only whether to ask the providers afresh.
  static Future<bool?> _bookOrbitQuickMatch(
    BuildContext context,
    BookOrbitApiService api,
    List<String> itemIds,
    void Function(int done, int total)? onProgress,
  ) async {
    final l = AppLocalizations.of(context)!;
    var ignoreCache = false;
    final go = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setLocalState) => AlertDialog(
          title: Text(l.quickMatch),
          content: SizedBox(
            width: 360,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.boQuickMatchBody(itemIds.length)),
                const SizedBox(height: 8),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l.boQuickMatchIgnoreCache),
                  subtitle: Text(l.boQuickMatchIgnoreCacheHint),
                  value: ignoreCache,
                  onChanged: (value) =>
                      setLocalState(() => ignoreCache = value ?? false),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(l.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(l.quickMatch),
            ),
          ],
        ),
      ),
    );
    if (go != true || !context.mounted) return null;

    showOverlayToast(
      context,
      l.adminMatchingStarted(l.selectedCount(itemIds.length)),
      icon: Icons.auto_fix_high_rounded,
    );
    final ({int matched, int failed, int running}) result;
    try {
      result = await api.quickMatchBooks(
        itemIds,
        ignoreCache: ignoreCache,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint('[QuickMatch] BookOrbit bulk match failed: $e');
      if (context.mounted) {
        showOverlayToast(
          context,
          // BookOrbit keeps at most ten matches waiting per account.
          e is BookOrbitAdminError && e.status == 429
              ? l.boQuickMatchBusy
              : (e is BookOrbitAdminError ? e.message : null) ?? l.failedToUpdateMetadata,
          icon: Icons.error_outline_rounded,
        );
      }
      return false;
    }
    if (!context.mounted) return result.failed == 0;
    final summary = <String>[
      if (result.matched > 0) '${l.metadataUpdated} (${result.matched})',
      if (result.failed > 0) '${l.failedToUpdateMetadata} (${result.failed})',
      if (result.running > 0) l.boQuickMatchStillRunning(result.running),
    ];
    showOverlayToast(
      context,
      summary.join(' - '),
      icon: result.failed > 0
          ? Icons.error_outline_rounded
          : Icons.check_circle_outline_rounded,
    );
    return result.failed == 0;
  }

  static Future<bool> setFinished(
    BuildContext context,
    List<String> itemIds, {
    required bool isFinished,
  }) async {
    if (itemIds.isEmpty) return false;
    final auth = context.read<AuthProvider>();
    final lib = context.read<LibraryProvider>();
    final api = auth.apiService;
    if (api == null) return false;
    final success = await api.updateLibraryItemsFinished(
      itemIds,
      isFinished: isFinished,
    );
    if (!context.mounted) return success;
    final l = AppLocalizations.of(context)!;
    if (success && isFinished) lib.rememberFinishedHere(itemIds);
    if (success) await lib.refresh();
    if (!context.mounted) return success;
    showOverlayToast(
      context,
      success
          ? (isFinished
                ? l.playlistDetailItemsMarkedFinished(itemIds.length)
                : l.playlistDetailItemsMarkedUnfinished(itemIds.length))
          : l.failedToUpdateCheckConnection,
      icon: success
          ? (isFinished
                ? Icons.check_circle_outline_rounded
                : Icons.radio_button_unchecked_rounded)
          : Icons.error_outline_rounded,
    );
    return success;
  }

  static Future<bool?> delete(
    BuildContext context,
    List<String> itemIds,
  ) async {
    if (itemIds.isEmpty) return null;
    final l = AppLocalizations.of(context)!;
    final choice = await showDeleteConfirmDialog(
      context,
      title: l.deleteFromServerTitle,
      message: l.selectedCount(itemIds.length),
    );
    if (choice == null || !context.mounted) return null;

    final auth = context.read<AuthProvider>();
    final lib = context.read<LibraryProvider>();
    final api = auth.apiService;
    if (api == null) return false;
    final status = await api.deleteLibraryItems(
      itemIds,
      hard: choice.hardDelete,
    );
    if (!context.mounted) return status == 200;
    if (status == 200) {
      final player = AudioPlayerService();
      if (itemIds.contains(player.currentItemId)) {
        await player.stopWithoutSaving();
      }
      for (final itemId in itemIds) {
        await lib.removeFromAbsorbing(itemId);
      }
      await lib.refresh();
      if (!context.mounted) return true;
      showOverlayToast(
        context,
        l.deletedFromServer(l.selectedCount(itemIds.length)),
        icon: Icons.delete_outline_rounded,
      );
      return true;
    }
    showOverlayToast(
      context,
      status == 403 ? l.deletePermissionRequired : l.deleteFromServerFailed,
      icon: status == 403
          ? Icons.lock_outline_rounded
          : Icons.error_outline_rounded,
    );
    return false;
  }
}

/// One button of a selection bar that brings its own actions.
class BatchBarAction {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final bool danger;

  const BatchBarAction({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.danger = false,
  });
}

class DesktopBatchActionBar extends StatelessWidget {
  final int selectedCount;
  final int selectableCount;
  final bool busy;
  final String? busyLabel;
  final bool canQuickMatch;
  final bool canMarkProgress;
  final bool canDelete;
  final bool canDownload;
  final VoidCallback onSelectAll;
  final VoidCallback onClear;
  final VoidCallback? onDownload;
  final VoidCallback onQuickMatch;
  final VoidCallback onMarkFinished;
  final VoidCallback onMarkUnfinished;
  final VoidCallback onDelete;

  /// Shown in place of the library's own actions when given.
  final List<BatchBarAction>? actions;

  const DesktopBatchActionBar({
    super.key,
    required this.selectedCount,
    required this.selectableCount,
    required this.busy,
    this.busyLabel,
    required this.canQuickMatch,
    this.canMarkProgress = true,
    required this.canDelete,
    this.canDownload = false,
    required this.onSelectAll,
    required this.onClear,
    this.onDownload,
    required this.onQuickMatch,
    required this.onMarkFinished,
    required this.onMarkUnfinished,
    required this.onDelete,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    final hasSelection = selectedCount > 0;
    final allSelected = selectableCount > 0 && selectedCount >= selectableCount;
    // A phone is narrower than the full row of actions, so there the buttons
    // sit closer and the row shrinks to what is left.
    final screenWidth = MediaQuery.sizeOf(context).width;
    final density = screenWidth < 600 ? VisualDensity.compact : null;

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: math.max(0, screenWidth - 24)),
      child: Material(
        elevation: 10,
        color: cs.surfaceContainerHigh,
        shadowColor: Colors.black.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(28),
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 52),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (busy) ...[
                const Padding(
                  padding: EdgeInsets.all(10),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: AdaptiveSpinner(strokeWidth: 2),
                  ),
                ),
                if (busyLabel != null && busyLabel!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: Text(
                      busyLabel!,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
              ] else
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    l.selectedCount(selectedCount),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              Tooltip(
                message: allSelected ? l.deselectAll : l.selectAll,
                child: IconButton(
                  visualDensity: density,
                  onPressed: busy || selectableCount == 0 ? null : onSelectAll,
                  icon: Icon(
                    allSelected
                        ? Icons.deselect_rounded
                        : Icons.select_all_rounded,
                  ),
                ),
              ),
              for (final action in actions ?? const <BatchBarAction>[])
                Tooltip(
                  message: action.tooltip,
                  child: IconButton(
                    visualDensity: density,
                    onPressed: busy || !hasSelection ? null : action.onPressed,
                    color: action.danger ? cs.error : null,
                    icon: Icon(action.icon),
                  ),
                ),
              if (actions == null && canDownload && onDownload != null)
                Tooltip(
                  message: l.download,
                  child: IconButton(
                    visualDensity: density,
                    onPressed: busy || !hasSelection ? null : onDownload,
                    icon: const Icon(Icons.download_rounded),
                  ),
                ),
              if (actions == null && canQuickMatch)
                Tooltip(
                  message: l.quickMatch,
                  child: IconButton(
                    visualDensity: density,
                    onPressed: busy || !hasSelection ? null : onQuickMatch,
                    icon: const Icon(Icons.auto_fix_high_rounded),
                  ),
                ),
              if (actions == null && canMarkProgress) ...[
                Tooltip(
                  message: Wording.of(context).fullyAbsorbAction,
                  child: IconButton(
                    visualDensity: density,
                    onPressed: busy || !hasSelection ? null : onMarkFinished,
                    icon: const Icon(Icons.check_circle_outline_rounded),
                  ),
                ),
                Tooltip(
                  message: l.markUnfinished,
                  child: IconButton(
                    visualDensity: density,
                    onPressed: busy || !hasSelection ? null : onMarkUnfinished,
                    icon: const Icon(Icons.radio_button_unchecked_rounded),
                  ),
                ),
              ],
              if (actions == null && canDelete)
                Tooltip(
                  message: l.deleteFromServerAction,
                  child: IconButton(
                    visualDensity: density,
                    onPressed: busy || !hasSelection ? null : onDelete,
                    color: cs.error,
                    icon: const Icon(Icons.delete_outline_rounded),
                  ),
                ),
              Tooltip(
                message: l.downloadsCancelSelection,
                child: IconButton(
                  visualDensity: density,
                  onPressed: busy ? null : onClear,
                  icon: const Icon(Icons.close_rounded),
                ),
              ),
            ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
