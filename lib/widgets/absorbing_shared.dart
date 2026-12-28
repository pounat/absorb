import 'dart:math' as math;
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart'
    show ImageRenderMethodForWeb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/download_service.dart';
import '../services/playback_history_service.dart';
import '../utils/app_platform.dart';
import '../utils/local_path.dart';
import '../services/player_settings.dart';
import 'action_pill.dart';
import 'overlay_toast.dart';

String dateLabel(DateTime dt, [AppLocalizations? l]) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final date = DateTime(dt.year, dt.month, dt.day);
  if (date == today) return l?.absorbingSharedToday ?? 'Today';
  if (date == today.subtract(const Duration(days: 1))) return l?.absorbingSharedYesterday ?? 'Yesterday';
  if (now.difference(dt).inDays < 7) {
    if (l != null) {
      switch (dt.weekday) {
        case 1: return l.absorbingSharedMonday;
        case 2: return l.absorbingSharedTuesday;
        case 3: return l.absorbingSharedWednesday;
        case 4: return l.absorbingSharedThursday;
        case 5: return l.absorbingSharedFriday;
        case 6: return l.absorbingSharedSaturday;
        case 7: return l.absorbingSharedSunday;
      }
    }
    const days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return days[dt.weekday - 1];
  }
  return '${dt.month}/${dt.day}/${dt.year}';
}

String timeOfDay(DateTime dt, [AppLocalizations? l]) {
  final h = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
  final m = dt.minute.toString().padLeft(2, '0');
  final isAm = dt.hour < 12;
  final ampm = l != null
      ? (isAm ? l.absorbingSharedAm : l.absorbingSharedPm)
      : (isAm ? 'AM' : 'PM');
  return '$h:$m $ampm';
}

String fmtTime(double s) {
  if (s < 0) s = 0;
  final h = (s / 3600).floor(); final m = ((s % 3600) / 60).floor(); final sec = (s % 60).floor();
  if (h > 0) return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
  return '${m.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
}

String fmtDur(double s) {
  final h = (s / 3600).floor(); final m = ((s % 3600) / 60).floor(); final sec = (s % 60).floor();
  if (h > 0) return '${h}h ${m}m';
  return '${m}m ${sec}s';
}

IconData historyIcon(PlaybackEventType type) {
  switch (type) {
    case PlaybackEventType.play: return Icons.play_arrow_rounded;
    case PlaybackEventType.pause: return Icons.pause_rounded;
    case PlaybackEventType.seek: return Icons.swap_horiz_rounded;
    case PlaybackEventType.syncLocal: return Icons.save_rounded;
    case PlaybackEventType.syncServer: return Icons.cloud_done_rounded;
    case PlaybackEventType.autoRewind: return Icons.replay_rounded;
    case PlaybackEventType.skipForward: return Icons.forward_30_rounded;
    case PlaybackEventType.skipBackward: return Icons.replay_10_rounded;
    case PlaybackEventType.speedChange: return Icons.speed_rounded;
    case PlaybackEventType.bookFinished: return Icons.flag_rounded;
    case PlaybackEventType.sessionStart: return Icons.fiber_manual_record_rounded;
    case PlaybackEventType.sessionEnd: return Icons.stop_circle_outlined;
    case PlaybackEventType.clickDebounce: return Icons.touch_app_rounded;
  }
}

/// Lifts the shadows of cover art in e-ink mode. Dark covers (Project Hail
/// Mary) render as a featureless black blob on an e-ink panel, so the tones
/// get compressed into the panel's legible range: pure black comes up to a
/// dark grey that still dithers with detail, white stays white. Off e-ink
/// this is a pass-through.
class EinkCoverTone extends StatelessWidget {
  final Widget child;
  const EinkCoverTone({super.key, required this.child});

  static const _lift = ColorFilter.matrix(<double>[
    0.8, 0, 0, 0, 51,
    0, 0.8, 0, 0, 51,
    0, 0, 0.8, 0, 51,
    0, 0, 0, 1, 0,
  ]);

  @override
  Widget build(BuildContext context) {
    if (!PlayerSettings.einkMode) return child;
    return ColorFiltered(colorFilter: _lift, child: child);
  }
}

class CoverPlaceholder extends StatelessWidget {
  final String? title;
  final String? author;
  const CoverPlaceholder({super.key, this.title, this.author});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final hasText = title != null && title!.isNotEmpty;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            cs.primaryContainer,
            cs.surfaceContainerHighest,
          ],
        ),
      ),
      child: hasText
          // Fixed sizes used to lose most of the title: on a small grid tile,
          // or with the system font scaled up, the 28px icon and 13/11pt text
          // ate the box and the title clipped to a word or two. Everything
          // below is derived from the actual tile size, and the text scaler is
          // capped so accessibility zoom can't push it back out of bounds.
          ? LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                final h = constraints.maxHeight;
                final short = w < h ? w : h;
                final pad = (short * 0.08).clamp(4.0, 12.0);
                final titleSize = (short * 0.11).clamp(9.0, 16.0);
                final authorSize = (titleSize * 0.8).clamp(8.0, 13.0);
                // Tiny tiles are better off with just the words on them.
                final showIcon = h > 110;
                final iconSize = (short * 0.18).clamp(14.0, 28.0);
                return MediaQuery.withClampedTextScaling(
                  maxScaleFactor: 1.2,
                  child: Padding(
                    padding: EdgeInsets.all(pad),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (showIcon) ...[
                          Icon(Icons.auto_stories_rounded, size: iconSize,
                              color: cs.onPrimaryContainer.withValues(alpha: 0.4)),
                          SizedBox(height: pad * 0.6),
                        ],
                        Flexible(
                          child: Text(title!, textAlign: TextAlign.center,
                              maxLines: h < 90 ? 2 : 4,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: titleSize,
                                  fontWeight: FontWeight.w600,
                                  height: 1.15, color: cs.onPrimaryContainer)),
                        ),
                        if (author != null && author!.isNotEmpty && h > 70) ...[
                          SizedBox(height: pad * 0.35),
                          Flexible(
                            child: Text(author!, textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: authorSize,
                                    height: 1.15,
                                    color: cs.onPrimaryContainer.withValues(alpha: 0.7))),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            )
          : Center(child: Icon(Icons.auto_stories_rounded, size: 48,
              color: cs.onPrimaryContainer.withValues(alpha: 0.3))),
    );
  }
}

/// The cover at [url] decoded only a few pixels across, for the fill behind a
/// cover that doesn't fill its box. Stretched out under the scrim it reads as
/// a blur, without a real blur's cost on every frame something moves.
Widget softCover(String url, {Map<String, String>? headers, String? cacheKey}) {
  const across = 32;
  if (isLocalFilePath(url)) {
    return Image.file(File(url),
        fit: BoxFit.cover,
        cacheWidth: across,
        filterQuality: FilterQuality.medium,
        gaplessPlayback: true,
        errorBuilder: (_, __, ___) => const SizedBox.shrink());
  }
  return CachedNetworkImage(
    imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet,
    imageUrl: url,
    cacheKey: cacheKey,
    httpHeaders: headers,
    fit: BoxFit.cover,
    memCacheWidth: across,
    filterQuality: FilterQuality.medium,
    fadeInDuration: Duration.zero,
    fadeOutDuration: Duration.zero,
    errorWidget: (_, __, ___) => const SizedBox.shrink(),
  );
}

/// Shows [child] with BoxFit.contain; when the image doesn't fill the square,
/// a soft copy of the cover ([softCover]) fills the empty sides behind it.
/// Set [enabled] to false to skip the fill and just render [child] directly.
class BlurPaddedCover extends StatelessWidget {
  final Widget child;
  final Widget blurChild;
  final bool enabled;
  const BlurPaddedCover({super.key, required this.child, required this.blurChild, this.enabled = true});

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;
    return Stack(
      fit: StackFit.expand,
      children: [
        SizedBox.expand(child: blurChild),
        // Darkening scrim so the foreground cover pops
        Container(color: Colors.black.withValues(alpha: 0.15)),
        // Actual cover, contained (no crop)
        SizedBox.expand(child: child),
      ],
    );
  }
}

// ─── DOWNLOAD BUTTON WITH FILL BAR (wide card style) ────────

class DownloadWideButton extends StatefulWidget {
  final String itemId;
  final String? coverUrl;
  final String title;
  final String? author;
  final Color accent;

  /// Draws the download its own way, such as one tile among others.
  final Widget Function(BuildContext context, ActionPillData download)? builder;
  const DownloadWideButton({super.key, required this.itemId, this.coverUrl, required this.title, this.author, required this.accent, this.builder});
  @override State<DownloadWideButton> createState() => _DownloadWideButtonState();
}

class _DownloadWideButtonState extends State<DownloadWideButton> {
  DownloadService? _dl;

  @override void initState() {
    super.initState();
    if (!AppPlatform.lacksDownloads) {
      _dl = DownloadService()..addListener(_rebuild);
    }
  }
  @override void dispose() {
    _dl?.removeListener(_rebuild);
    super.dispose();
  }
  void _rebuild() { if (mounted) setState(() {}); }

  @override Widget build(BuildContext context) {
    final dl = _dl;
    if (dl == null) return const SizedBox.shrink();
    final downloading = dl.isDownloading(widget.itemId);
    final downloaded = dl.hasSavedCopy(widget.itemId);
    final progress = dl.downloadProgress(widget.itemId);
    final l = AppLocalizations.of(context)!;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dlGreen = isDark ? Colors.greenAccent.withValues(alpha: 0.7) : Colors.green.shade700;
    final IconData icon;
    final String label;
    final Color color;
    if (downloaded && !dl.isDownloaded(widget.itemId)) {
      icon = Icons.cloud_off_rounded;
      label = l.remove;
      color = Theme.of(context).colorScheme.onSurfaceVariant;
    } else if (downloaded) {
      icon = Icons.download_done_rounded;
      label = context.read<AuthProvider>().isAudnext ? l.bookCardSaved : l.saved;
      color = dlGreen;
    } else if (downloading) {
      icon = Icons.downloading_rounded;
      label = '${(progress * 100).toStringAsFixed(0)}%';
      color = widget.accent;
    } else {
      icon = Icons.download_outlined;
      label = l.download;
      color = Theme.of(context).colorScheme.onSurfaceVariant;
    }

    final builder = widget.builder;
    if (builder != null) {
      return builder(
        context,
        ActionPillData(
          id: 'download',
          icon: icon,
          label: label,
          tint: downloaded || downloading ? color : null,
          fill: downloading ? progress : null,
          onTap: () => _handleTap(context),
        ),
      );
    }
    return GestureDetector(
      onTap: () => _handleTap(context),
      child: Container(
        height: 36,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: downloaded ? dlGreen.withValues(alpha: 0.06) : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: downloaded ? dlGreen.withValues(alpha: 0.15) : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08)),
        ),
        child: Stack(children: [
          if (downloading)
            FractionallySizedBox(
              widthFactor: progress.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  color: widget.accent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
            ),
          Center(child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 8),
              Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w500)),
            ],
          )),
        ]),
      ),
    );
  }

  void _handleTap(BuildContext context) async {
    final dl = _dl;
    if (dl == null) return;
    final auth = context.read<AuthProvider>();
    final api = auth.apiService;
    if (api == null) return;
    final l = AppLocalizations.of(context)!;
    if (dl.hasSavedCopy(widget.itemId)) {
      final onPhone = await dl.onPhone(widget.itemId);
      if (!context.mounted) return;
      if (onPhone.audio && onPhone.ebookBytes != null && !onPhone.fromEbook) {
        await _pickWhatToRemove(context, dl, onPhone);
        return;
      }
      showDialog(context: context, builder: (ctx) => AlertDialog(
        title: Text(l.removeDownloadQuestion),
        content: Text(l.removeDownloadContent),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
          TextButton(onPressed: () async {
            Navigator.pop(ctx);
            // A narrated EPUB's text and the audio taken out of it go together.
            if (onPhone.fromEbook) await dl.deleteEbookCopy(widget.itemId);
            await dl.deleteDownload(widget.itemId, byUser: true);
            if (!context.mounted) return;
            showOverlayToast(context, l.downloadRemoved, icon: Icons.delete_outline_rounded);
          },
            child: Text(l.remove, style: const TextStyle(color: Colors.redAccent))),
        ],
      ));
    } else if (dl.isDownloading(widget.itemId)) {
      dl.cancelDownload(widget.itemId);
    } else {
      final error = await dl.downloadItem(api: api, itemId: widget.itemId, title: widget.title, author: widget.author, coverUrl: widget.coverUrl, libraryId: context.read<LibraryProvider>().selectedLibraryId);
      if (error != null && context.mounted) {
        showOverlayToast(context, error, icon: Icons.error_outline_rounded);
      }
    }
  }

  /// Both the audiobook and its ebook are on the phone: remove either or
  /// both, everything picked to start with.
  Future<void> _pickWhatToRemove(BuildContext context, DownloadService dl,
      ({bool audio, int? audioBytes, int? ebookBytes, bool fromEbook}) onPhone) async {
    final l = AppLocalizations.of(context)!;
    String size(int? bytes) {
      if (bytes == null) return '';
      if (bytes < 1048576) return '${(bytes / 1024).ceil()} KB';
      if (bytes < 1073741824) return '${(bytes / 1048576).toStringAsFixed(1)} MB';
      return '${(bytes / 1073741824).toStringAsFixed(2)} GB';
    }

    var audio = true, ebook = true;
    final remove = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialog) => AlertDialog(
          title: Text(l.removeDownloadQuestion),
          content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.removeWhichDownload),
            const SizedBox(height: 8),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: audio,
              onChanged: (v) => setDialog(() => audio = v ?? false),
              title: Text(l.fileInfoAudio),
              subtitle: onPhone.audioBytes == null ? null : Text(size(onPhone.audioBytes)),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: ebook,
              onChanged: (v) => setDialog(() => ebook = v ?? false),
              title: Text(l.fileInfoEbook),
              subtitle: Text(size(onPhone.ebookBytes)),
            ),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
            TextButton(
              onPressed: audio || ebook ? () => Navigator.pop(ctx, true) : null,
              child: Text(l.remove, style: TextStyle(color: audio || ebook ? Colors.redAccent : null)),
            ),
          ],
        ),
      ),
    );
    if (remove != true || !context.mounted) return;
    if (audio && ebook) {
      await dl.deleteEbookCopy(widget.itemId);
      await dl.deleteDownload(widget.itemId, byUser: true);
    } else if (audio) {
      await dl.deleteAudioKeepEbook(widget.itemId);
    } else {
      await dl.deleteEbookCopy(widget.itemId);
    }
    if (!context.mounted) return;
    showOverlayToast(context, audio ? l.downloadRemoved : l.ebookRemovedOffline,
        icon: Icons.delete_outline_rounded);
  }
}

// ─── ABSORBING WAVE ANIMATION ────────────────────────────────

class AbsorbingWave extends StatefulWidget {
  final Color color;
  const AbsorbingWave({super.key, required this.color});
  @override State<AbsorbingWave> createState() => _AbsorbingWaveState();
}

class _AbsorbingWaveState extends State<AbsorbingWave> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..repeat();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        return CustomPaint(
          size: const Size(24, 24),
          painter: _WavePainter(phase: _ctrl.value, color: widget.color),
        );
      },
    );
  }
}

class _WavePainter extends CustomPainter {
  final double phase;
  final Color color;
  _WavePainter({required this.phase, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final midY = size.height / 2;
    final path = Path();
    final waveLength = size.width;
    path.moveTo(0, midY);
    for (double x = 0; x <= size.width; x += 0.5) {
      final y = midY + 6 * math.sin((x / waveLength * 2 * math.pi) + (phase * 2 * math.pi));
      path.lineTo(x, y);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_WavePainter old) => old.phase != phase;
}

/// A rounded box's drop shadow, drawn only outside the box. A plain
/// [BoxShadow] is painted under the box too, and the box's smoothed edge
/// picked up that dark color: a thin black rim around white covers.
class OutsideShadowDecoration extends Decoration {
  final BorderRadius borderRadius;
  final BoxShadow shadow;

  const OutsideShadowDecoration({required this.borderRadius, required this.shadow});

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) => _OutsideShadowPainter(this);

  @override
  Path getClipPath(Rect rect, TextDirection textDirection) =>
      Path()..addRRect(borderRadius.toRRect(rect));

  @override
  bool operator ==(Object other) =>
      other is OutsideShadowDecoration &&
      other.borderRadius == borderRadius &&
      other.shadow == shadow;

  @override
  int get hashCode => Object.hash(borderRadius, shadow);
}

class _OutsideShadowPainter extends BoxPainter {
  final OutsideShadowDecoration decoration;
  _OutsideShadowPainter(this.decoration);

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final size = configuration.size;
    if (size == null || size.isEmpty) return;
    final rect = offset & size;
    final box = decoration.borderRadius.toRRect(rect);
    final s = decoration.shadow;
    final reach = s.blurRadius * 2 + s.spreadRadius.abs() + s.offset.distance;
    canvas.save();
    // A pixel of room past the box, so its smoothed edge sits on whatever is
    // behind the box rather than on the shadow.
    canvas.clipPath(
      Path.combine(
        PathOperation.difference,
        Path()..addRect(rect.inflate(reach)),
        Path()..addRRect(box.inflate(1)),
      ),
      doAntiAlias: false,
    );
    canvas.drawRRect(box.shift(s.offset).inflate(s.spreadRadius), s.toPaint());
    canvas.restore();
  }
}
