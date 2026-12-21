import 'dart:async';

import 'package:flutter/material.dart';

import '../services/frame_watch.dart';
import '../utils/after_slide_in.dart';
import 'expressive.dart';
import 'grow_in.dart';
import 'tints.dart';

/// A settings section's row on the main settings list: the section's icon on
/// a tinted tile, its name, and a line of what it's set to now. Opens the
/// section as its own page.
class SettingsSectionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? summary;
  final VoidCallback onTap;

  const SettingsSectionTile({
    super.key,
    required this.icon,
    required this.title,
    this.summary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      elevation: isDark ? 0 : 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      color: cs.surfaceContainerHighest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: isDark ? BorderSide(color: cs.outlineVariant.withValues(alpha: 0.3)) : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: cs.primary.withValues(alpha: Tints.faint),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: cs.primary, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                    if (summary != null && summary!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          summary!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                        ),
                      ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant.withValues(alpha: 0.6)),
            ],
          ),
        ),
      ),
    );
  }
}

/// A section opened as its own page, with a big title that shrinks into the
/// bar as the page scrolls. [pinned] stays under the bar while the rest
/// scrolls, on screens tall enough to spare the room.
class SettingsPage extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? pinned;
  final double pinnedHeight;

  const SettingsPage({
    super.key,
    required this.title,
    required this.child,
    this.pinned,
    this.pinnedHeight = 0,
  });

  @override
  Widget build(BuildContext context) {
    final pinned = this.pinned;
    final roomToPin = MediaQuery.sizeOf(context).height - pinnedHeight >= 440;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(title: Text(title)),
          if (pinned != null && roomToPin)
            SliverPersistentHeader(
              pinned: true,
              delegate: _PinnedHeader(
                height: pinnedHeight,
                child: ColoredBox(color: Theme.of(context).scaffoldBackgroundColor, child: pinned),
              ),
            )
          else if (pinned != null)
            SliverToBoxAdapter(child: SizedBox(height: pinnedHeight, child: pinned)),
          SliverToBoxAdapter(child: child),
          SliverToBoxAdapter(child: SizedBox(height: 32 + MediaQuery.paddingOf(context).bottom)),
        ],
      ),
    );
  }
}

class _PinnedHeader extends SliverPersistentHeaderDelegate {
  final double height;
  final Widget child;

  const _PinnedHeader({required this.height, required this.child});

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) => child;

  @override
  bool shouldRebuild(_PinnedHeader old) => old.height != height || old.child != child;
}

/// Related settings kept together under a small label. Each row is its own
/// card, joined to its neighbours: the outside corners round off, the ones
/// between rows stay tight. A row given as a [GrowIn] grows in and out with
/// its card and the gap above it.
class SettingsGroup extends StatelessWidget {
  final String? label;
  final List<Widget> children;

  const SettingsGroup({super.key, this.label, required this.children});

  static const _outer = Radius.circular(20);
  static const _inner = Radius.circular(6);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final n = children.length;
    if (n == 0) return const SizedBox.shrink();
    final shown = [for (final c in children) c is! GrowIn || c.show];
    final first = shown.indexOf(true);
    final last = shown.lastIndexOf(true);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (label != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: Text(
                label!,
                style: tt.labelLarge?.copyWith(color: cs.primary, fontWeight: FontWeight.w700),
              ),
            ),
          for (var i = 0; i < n; i++)
            _row(cs, children[i], first: i == first, last: i == last),
        ],
      ),
    );
  }

  Widget _row(ColorScheme cs, Widget child, {required bool first, required bool last}) {
    final row = Padding(
      padding: EdgeInsets.only(top: first ? 0 : 2),
      child: Material(
        color: cs.surfaceContainerHigh,
        clipBehavior: Clip.antiAlias,
        borderRadius: BorderRadius.vertical(
          top: first ? _outer : _inner,
          bottom: last ? _outer : _inner,
        ),
        child: AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: child is GrowIn ? child.child : child,
        ),
      ),
    );
    // A row that grows in is laid out loose, so it is held to the group's width.
    return child is GrowIn
        ? GrowIn(key: child.key, show: child.show, child: SizedBox(width: double.infinity, child: row))
        : row;
  }
}

/// The text style of a settings row's title, for rows built by hand.
TextStyle? settingsRowTitleStyle(BuildContext context) =>
    Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500);

/// One settings row: a title, an optional line under it, and whatever sits
/// on the right (a switch, a value, an arrow).
class SettingsTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData? icon;
  final Color? iconColor;
  final Widget? trailing;
  final VoidCallback? onTap;
  final VoidCallback? onInfo;

  const SettingsTile({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.iconColor,
    this.trailing,
    this.onTap,
    this.onInfo,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
        child: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, color: iconColor ?? cs.onSurfaceVariant, size: 22),
              const SizedBox(width: 16),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(child: Text(title, style: settingsRowTitleStyle(context))),
                      if (onInfo != null)
                        InkResponse(
                          onTap: onInfo,
                          radius: 18,
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Icon(Icons.info_outline_rounded,
                                size: 18, color: cs.onSurfaceVariant.withValues(alpha: 0.6)),
                          ),
                        ),
                    ],
                  ),
                  if (subtitle != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(subtitle!, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant, height: 1.3)),
                    ),
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 12),
              trailing!,
            ],
          ],
        ),
      ),
    );
  }
}

/// A row with a switch. Tapping anywhere on the row flips it.
class SettingsSwitchTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData? icon;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final VoidCallback? onInfo;

  const SettingsSwitchTile({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    required this.value,
    required this.onChanged,
    this.onInfo,
  });

  @override
  Widget build(BuildContext context) {
    return SettingsTile(
      title: title,
      subtitle: subtitle,
      icon: icon,
      onInfo: onInfo,
      onTap: onChanged == null ? null : () => onChanged!(!value),
      trailing: ExpressivePop(
        active: value,
        child: Switch.adaptive(value: value, onChanged: onChanged),
      ),
    );
  }
}

/// A row with a slider under its title and the current value in a pill on
/// the right. [below] sits under the slider (presets, a hint).
class SettingsSliderTile extends StatelessWidget {
  final String title;
  final String value;
  final String? subtitle;
  final Widget slider;
  final Widget? below;

  const SettingsSliderTile({
    super.key,
    required this.title,
    required this.value,
    this.subtitle,
    required this.slider,
    this.below,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(title, style: settingsRowTitleStyle(context))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: cs.primary.withValues(alpha: Tints.faint),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(value, style: tt.labelLarge?.copyWith(color: cs.primary, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          if (subtitle != null)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(subtitle!, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant, height: 1.3)),
            ),
          const SizedBox(height: 4),
          slider,
          if (below != null) below!,
        ],
      ),
    );
  }
}

/// A settings page's groups in a column, only the first few while the page
/// slides in. The rest are below the edge of the screen until then, and
/// building a long page all at once held up the slide.
class RestOnceOpen extends StatefulWidget {
  const RestOnceOpen({super.key, required this.children});

  final List<Widget> children;

  /// Done once every group of the page at [context] is built, for whatever
  /// has to find a row on it. [context] is the [RestOnceOpen]'s own.
  static Future<void> allIn(BuildContext context) {
    final state = context is StatefulElement ? context.state : null;
    return state is _RestOnceOpenState ? state._allIn.future : Future.value();
  }

  @override
  State<RestOnceOpen> createState() => _RestOnceOpenState();
}

class _RestOnceOpenState extends State<RestOnceOpen> {
  static const _first = 2;
  AfterSlideIn? _wait;
  bool _open = false;
  // How many groups are in, once the page is in place: one more each frame
  // so no single frame has to build the lot.
  int _shown = _first;
  final _allIn = Completer<void>();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _wait ??= AfterSlideIn(context, () {
      if (!mounted) return;
      _open = true;
      FrameWatch.mark('|in|');
      _addOne();
    });
  }

  Future<void> _addOne() async {
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    if (_shown >= widget.children.length) {
      // A page can gain a group later, as Appearance does when the look
      // changes, so from here on every group is shown.
      setState(() => _allIn.complete());
      return;
    }
    setState(() => _shown++);
    unawaited(_addOne());
  }

  @override
  void dispose() {
    _wait?.cancel();
    if (!_allIn.isCompleted) _allIn.complete();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
        children: _allIn.isCompleted
            ? widget.children
            : widget.children.take(_open ? _shown : _first).toList(),
      );
}
