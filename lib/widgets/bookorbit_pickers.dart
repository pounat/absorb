import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../screens/bookorbit_admin_screen.dart';
import '../services/book_dock.dart';
import '../services/bookorbit_admin.dart';
import 'adaptive_modal.dart';
import 'reduce_motion.dart';

/// Grouped permission checkboxes with BookOrbit's presets on top. [only]
/// narrows the list to those permissions, for a key that can hold no more
/// than its owner has; the presets then mean none or all of those.
class BoPermissionPicker extends StatelessWidget {
  final Set<String> selected;
  final bool enabled;
  final Set<String>? only;

  /// Permissions the server doesn't know, left out of the list.
  final Set<String> without;
  final ValueChanged<Set<String>> onChanged;

  const BoPermissionPicker({
    super.key,
    required this.selected,
    required this.onChanged,
    this.enabled = true,
    this.only,
    this.without = const {},
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final limit = only;
    final known = boAllPermissions.difference(without);
    final all = limit == null ? known : known.where(limit.contains).toSet();
    // What isn't listed here, such as the demo limit, survives the presets.
    final kept = selected.difference(known);
    final granted = selected.difference(kept);
    Widget preset(String label, Set<String> perms) {
      final on = granted.length == perms.length && granted.containsAll(perms);
      return Padding(
        padding: const EdgeInsets.only(right: 8),
        child: ChoiceChip(
          label: Text(label),
          selected: on,
          onSelected: enabled ? (_) => onChanged({...perms, ...kept}) : null,
        ),
      );
    }

    final list = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Wrap(children: [
          preset(l.boUserPresetNone, const {}),
          if (limit == null) preset(l.boUserPresetStandard, boStandardPermissions),
          preset(l.boUserPresetEverything, all),
        ]),
      ),
      for (final group in boPermissionGroups)
        if (group.permissions.any(all.contains)) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 14, 4, 2),
            child: Text(boPermissionGroupLabel(l, group.key),
                style: tt.labelLarge?.copyWith(color: cs.primary, fontWeight: FontWeight.w600)),
          ),
          for (final p in group.permissions)
            if (all.contains(p))
              CheckboxListTile(
                dense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                value: selected.contains(p),
                title: Text(boPermissionLabel(l, p)),
                onChanged: enabled
                    ? (v) => onChanged(v == true ? {...selected, p} : ({...selected}..remove(p)))
                    : null,
              ),
        ],
    ]);
    // Rows a newer server adds grow in once the app knows it has them.
    return AnimatedSize(
      duration: paced(const Duration(milliseconds: 200)),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topLeft,
      child: list,
    );
  }
}

class BoLibraryPicker extends StatelessWidget {
  final List<BoLibrary> libraries;
  final Set<int> selected;
  final bool enabled;
  final ValueChanged<Set<int>> onChanged;

  const BoLibraryPicker({
    super.key,
    required this.libraries,
    required this.selected,
    required this.onChanged,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      for (final lib in libraries)
        CheckboxListTile(
          dense: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: 4),
          secondary: Icon(boLibraryIcon(lib.icon)),
          value: selected.contains(lib.id),
          title: Text(lib.name),
          onChanged: enabled
              ? (v) => onChanged(v == true ? {...selected, lib.id} : ({...selected}..remove(lib.id)))
              : null,
        ),
    ]);
  }
}

/// Tags or genres as chips, with a field that looks more up on the server
/// and lists what it finds to tap. Only those can be added: they save by id.
class BoNamedItemPicker extends StatefulWidget {
  final String label;
  final String hint;
  final List<BoNamedItem> selected;
  final bool enabled;
  final Future<List<BoNamedItem>> Function(String query) search;
  final ValueChanged<List<BoNamedItem>> onChanged;

  const BoNamedItemPicker({
    super.key,
    required this.label,
    required this.hint,
    required this.selected,
    required this.search,
    required this.onChanged,
    this.enabled = true,
  });

  @override
  State<BoNamedItemPicker> createState() => _BoNamedItemPickerState();
}

enum _Lookup { idle, searching, found, failed }

class _BoNamedItemPickerState extends State<BoNamedItemPicker> {
  final _field = TextEditingController();
  final _focus = FocusNode();
  Timer? _wait;
  String _text = '';
  _Lookup _lookup = _Lookup.idle;
  List<BoNamedItem> _found = const [];

  @override
  void initState() {
    super.initState();
    _field.addListener(_typed);
  }

  @override
  void dispose() {
    _wait?.cancel();
    _field.dispose();
    _focus.dispose();
    super.dispose();
  }

  // The keyboard reports more than new text, so only a changed word searches.
  void _typed() {
    final text = _field.text.trim();
    if (text == _text) return;
    _text = text;
    _wait?.cancel();
    if (text.isEmpty) {
      setState(() {
        _lookup = _Lookup.idle;
        _found = const [];
      });
      return;
    }
    setState(() => _lookup = _Lookup.searching);
    _wait = Timer(const Duration(milliseconds: 250), () => _search(text));
  }

  Future<void> _search(String text) async {
    List<BoNamedItem>? found;
    try {
      found = await widget.search(text);
    } catch (e) {
      debugPrint('[BookOrbit] tag or genre search failed: $e');
    }
    if (!mounted || text != _text) return;
    setState(() {
      _found = found ?? const [];
      _lookup = found == null ? _Lookup.failed : _Lookup.found;
    });
    // The matches open under the field, which may sit at the keyboard's edge.
    Future<void>.delayed(paced(const Duration(milliseconds: 240)), () {
      if (!mounted || !_focus.hasFocus) return;
      Scrollable.ensureVisible(
        context,
        duration: paced(const Duration(milliseconds: 200)),
        curve: Curves.easeOutCubic,
        alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      );
    });
  }

  List<BoNamedItem> get _offered => [
        for (final i in _found)
          if (!widget.selected.contains(i)) i,
      ];

  void _add(BoNamedItem item) {
    if (!widget.selected.contains(item)) widget.onChanged([...widget.selected, item]);
    _field.clear();
    _focus.requestFocus();
  }

  // Enter adds the match that is spelled the same, or the only one.
  void _submitted() {
    final offered = _offered;
    final same = offered.where((i) => i.name.toLowerCase() == _text.toLowerCase());
    if (same.isNotEmpty) {
      _add(same.first);
    } else if (offered.length == 1) {
      _add(offered.first);
    } else {
      _focus.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final offered = _offered;

    Widget note(String text) => Padding(
          key: ValueKey(text),
          padding: const EdgeInsets.only(top: 6),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(text, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
          ),
        );

    final Widget matches = switch (_lookup) {
      _Lookup.failed => note(l.boPickerSearchFailed),
      _Lookup.found when offered.isEmpty => note(_found.isEmpty ? l.boPickerNoMatch : l.boPickerAllAdded),
      _Lookup.found => Padding(
          key: const ValueKey('matches'),
          padding: const EdgeInsets.only(top: 6),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Wrap(spacing: 6, runSpacing: 4, children: [
              for (final item in offered)
                ActionChip(
                  avatar: Icon(Icons.add_rounded, size: 18, color: cs.onSurfaceVariant),
                  label: Text(item.name),
                  onPressed: widget.enabled ? () => _add(item) : null,
                ),
            ]),
          ),
        ),
      _Lookup.idle || _Lookup.searching => const SizedBox(key: ValueKey('none'), width: double.infinity),
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 10, 4, 0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(widget.label, style: tt.labelLarge?.copyWith(fontWeight: FontWeight.w600)),
        AnimatedSize(
          duration: paced(const Duration(milliseconds: 200)),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: widget.selected.isEmpty
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Wrap(spacing: 6, runSpacing: 4, children: [
                      for (final item in widget.selected)
                        InputChip(
                          label: Text(item.name),
                          onDeleted: widget.enabled
                              ? () => widget.onChanged([...widget.selected]..remove(item))
                              : null,
                        ),
                    ]),
                  ),
                ),
        ),
        TextField(
          controller: _field,
          focusNode: _focus,
          enabled: widget.enabled,
          autocorrect: false,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            hintText: widget.hint,
            isDense: true,
            prefixIcon: Icon(Icons.search_rounded, size: 20, color: cs.onSurfaceVariant),
            suffixIcon: _lookup == _Lookup.searching
                ? const Padding(
                    padding: EdgeInsets.all(14),
                    child: SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
                  )
                : null,
          ),
          onSubmitted: (_) => _submitted(),
        ),
        AnimatedSize(
          duration: paced(const Duration(milliseconds: 200)),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: AnimatedSwitcher(
            duration: paced(const Duration(milliseconds: 160)),
            layoutBuilder: (current, previous) => Stack(
              alignment: Alignment.topCenter,
              children: [...previous, ?current],
            ),
            child: matches,
          ),
        ),
      ]),
    );
  }
}

/// A rounded card of settings with an optional title and hint, the way the
/// BookOrbit admin pages lay theirs out.
class BoSection extends StatelessWidget {
  final String? title;
  final String? hint;
  final List<Widget> children;

  const BoSection({super.key, this.title, this.hint, required this.children});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
        decoration: BoxDecoration(color: cs.surfaceContainerHigh, borderRadius: BorderRadius.circular(16)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (title != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(title!, style: tt.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
            ),
          if (hint != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 2, 4, 0),
              child: Text(hint!, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
            ),
          const SizedBox(height: 6),
          ...children,
        ]),
      ),
    );
  }
}

/// A row naming the library folder something goes to, which opens a list
/// of them to pick from. [noneLabel] is the choice of no library.
class BoDestinationTile extends StatelessWidget {
  final String title;
  final List<BookDockDestination> destinations;
  final int? libraryId;
  final int? folderId;
  final String noneLabel;
  final bool enabled;
  final void Function(int? libraryId, int? folderId) onChanged;

  const BoDestinationTile({
    super.key,
    required this.title,
    required this.destinations,
    required this.libraryId,
    required this.folderId,
    required this.noneLabel,
    required this.onChanged,
    this.enabled = true,
  });

  bool _manyFolders(String libraryId) => destinations.where((d) => d.libraryId == libraryId).length > 1;

  String _label(BookDockDestination d) =>
      _manyFolders(d.libraryId) ? '${d.libraryName} / ${d.folderName}' : d.libraryName;

  /// The saved folder, or the library's first when only the library is set.
  BookDockDestination? get _current {
    if (libraryId == null) return null;
    final inLibrary = destinations.where((d) => d.libraryId == '$libraryId');
    for (final d in inLibrary) {
      if (d.folderId == '$folderId') return d;
    }
    return inLibrary.isEmpty ? null : inLibrary.first;
  }

  Future<void> _pick(BuildContext context) async {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final current = _current;
    final picked = await showAppSheet<({int? libraryId, int? folderId})>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.of(ctx).size.height * 0.6),
          child: ListView(shrinkWrap: true, padding: const EdgeInsets.symmetric(vertical: 12), children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
              child: Text(l.boDestinationPick,
                  style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600)),
            ),
            ListTile(
              leading: Icon(Icons.block_rounded, color: cs.onSurfaceVariant),
              title: Text(noneLabel),
              trailing: libraryId == null ? Icon(Icons.check_circle_rounded, color: cs.primary) : null,
              onTap: () => Navigator.pop(ctx, (libraryId: null, folderId: null)),
            ),
            for (final d in destinations)
              ListTile(
                leading: Icon(Icons.auto_stories_rounded, color: cs.onSurfaceVariant),
                title: Text(d.libraryName),
                subtitle: _manyFolders(d.libraryId) ? Text(d.folderName) : null,
                trailing: identical(d, current) ? Icon(Icons.check_circle_rounded, color: cs.primary) : null,
                onTap: () => Navigator.pop(
                    ctx, (libraryId: int.tryParse(d.libraryId), folderId: int.tryParse(d.folderId))),
              ),
          ]),
        ),
      ),
    );
    if (picked != null) onChanged(picked.libraryId, picked.folderId);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final current = _current;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      enabled: enabled,
      title: Text(title),
      // A library this account can't see still has to read as set.
      subtitle: Text(current != null ? _label(current) : (libraryId == null ? noneLabel : '#$libraryId')),
      trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
      onTap: enabled ? () => _pick(context) : null,
    );
  }
}

/// A number picked on a slider, under a line that says what it is.
class BoSliderTile extends StatelessWidget {
  final String label;
  final int value;
  final int min;
  final int max;
  final bool enabled;
  final ValueChanged<int> onChanged;

  const BoSliderTile({
    super.key,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: tt.bodyMedium?.copyWith(color: enabled ? null : cs.onSurfaceVariant)),
        Slider(
          value: value.clamp(min, max).toDouble(),
          min: min.toDouble(),
          max: max.toDouble(),
          divisions: max - min,
          onChanged: enabled ? (v) => onChanged(v.round()) : null,
        ),
      ]),
    );
  }
}
