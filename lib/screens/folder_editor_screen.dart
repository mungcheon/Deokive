import 'package:flutter/material.dart';

import '../config/app_icon_catalog.dart';
import '../config/app_palette_catalog.dart';
import '../l10n/app_strings.dart';
import '../l10n/collection_labels.dart';
import '../models/folder_item.dart';
import '../widgets/deokive_header_title.dart';

class FolderEditorScreen extends StatefulWidget {
  final FolderItem? initialFolder;
  final bool isGroup;

  const FolderEditorScreen({
    super.key,
    this.initialFolder,
    required this.isGroup,
  });

  @override
  State<FolderEditorScreen> createState() => _FolderEditorScreenState();
}

class _FolderEditorScreenState extends State<FolderEditorScreen> {
  late final TextEditingController _nameController;
  late IconData _selectedIcon;
  late Color _selectedColor;

  final List<AppIconOption> _iconOptions = AppIconCatalog.folderIcons;
  final List<Color> _colors = AppPaletteCatalog.folderColors;
  final List<FolderColorFamily> _colorFamilies =
      AppPaletteCatalog.folderColorFamilies;

  @override
  void initState() {
    super.initState();
    _nameController =
        TextEditingController(text: widget.initialFolder?.name ?? '');
    _selectedIcon = widget.initialFolder?.icon ??
        (widget.isGroup ? Icons.folder_copy_rounded : Icons.folder_rounded);
    _selectedColor = widget.initialFolder?.color ?? const Color(0xFF87CEEB);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  static const Set<String> _reservedFolderNames = {
    '위시리스트',
    '즐겨찾기',
    'wishlist',
    'favorites',
    'お気に入り',
    'ウィッシュリスト',
    '收藏',
    '愿望清单',
  };

  bool _isReservedName(String name) {
    final lower = name.toLowerCase();
    return _reservedFolderNames.contains(name) ||
        _reservedFolderNames.contains(lower);
  }

  Map<String, List<AppIconOption>> get _groupedIcons {
    final grouped = <String, List<AppIconOption>>{};
    for (final option in _iconOptions) {
      grouped.putIfAbsent(option.group, () => []).add(option);
    }
    return grouped;
  }

  void _submit() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.collectionNameRequired)),
      );
      return;
    }
    if (_isReservedName(name)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.collectionReservedName)),
      );
      return;
    }

    Navigator.pop(
      context,
      FolderItem(
        id: widget.initialFolder?.id ?? '',
        name: name,
        icon: _selectedIcon,
        color: _selectedColor,
        isGroup: widget.isGroup,
        parentId: widget.initialFolder?.parentId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialFolder != null;
    final title = isEditing
        ? (widget.isGroup
            ? context.l10n.collectionEditGroup
            : context.l10n.collectionEditFolder)
        : (widget.isGroup
            ? context.l10n.collectionCreateGroup
            : context.l10n.collectionCreateFolder);

    return Scaffold(
      appBar: deokiveAppBar(screenTitle: title),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 132),
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          _PreviewCard(
            name: _nameController.text.trim().isEmpty
                ? (widget.isGroup
                    ? context.l10n.collectionNewGroup
                    : context.l10n.collectionNewFolder)
                : _nameController.text.trim(),
            icon: _selectedIcon,
            color: _selectedColor,
            isGroup: widget.isGroup,
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _nameController,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              labelText: widget.isGroup
                  ? context.l10n.collectionGroupName
                  : context.l10n.collectionFolderName,
              prefixIcon: const Icon(Icons.edit_rounded),
            ),
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 22),
          _FolderVisualPicker(
            groupedIcons: _groupedIcons,
            colors: _colors,
            colorFamilies: _colorFamilies,
            selectedIcon: _selectedIcon,
            selectedColor: _selectedColor,
            onIconSelected: (icon) => setState(() => _selectedIcon = icon),
            onColorSelected: (color) => setState(() => _selectedColor = color),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: SizedBox(
          height: 52,
          child: FilledButton.icon(
            onPressed: _submit,
            icon: Icon(isEditing ? Icons.check_rounded : Icons.add_rounded),
            label: Text(
                isEditing ? context.l10n.save : context.l10n.collectionCreate),
          ),
        ),
      ),
    );
  }
}

class _FolderVisualPicker extends StatefulWidget {
  final Map<String, List<AppIconOption>> groupedIcons;
  final List<Color> colors;
  final List<FolderColorFamily> colorFamilies;
  final IconData selectedIcon;
  final Color selectedColor;
  final ValueChanged<IconData> onIconSelected;
  final ValueChanged<Color> onColorSelected;

  const _FolderVisualPicker({
    required this.groupedIcons,
    required this.colors,
    required this.colorFamilies,
    required this.selectedIcon,
    required this.selectedColor,
    required this.onIconSelected,
    required this.onColorSelected,
  });

  @override
  State<_FolderVisualPicker> createState() => _FolderVisualPickerState();
}

class _FolderVisualPickerState extends State<_FolderVisualPicker>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this)
      ..addListener(() {
        if (!_tabController.indexIsChanging) {
          setState(() {});
        }
      });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tabContent = _tabController.index == 0
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: widget.groupedIcons.entries
                .map(
                  (entry) => _IconSection(
                    title: folderIconGroupLabel(entry.key, context.l10n),
                    options: entry.value,
                    selectedIcon: widget.selectedIcon,
                    selectedColor: widget.selectedColor,
                    onSelected: widget.onIconSelected,
                  ),
                )
                .toList(),
          )
        : _ColorFamilyList(
            colors: widget.colors,
            families: widget.colorFamilies,
            selectedColor: widget.selectedColor,
            onSelected: widget.onColorSelected,
          );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest
                .withValues(alpha: 0.46),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: theme.colorScheme.outline.withValues(alpha: 0.18),
            ),
          ),
          child: TabBar(
            controller: _tabController,
            onTap: (_) => setState(() {}),
            dividerColor: Colors.transparent,
            indicatorSize: TabBarIndicatorSize.tab,
            tabs: [
              Tab(
                  icon: const Icon(Icons.category_rounded),
                  text: context.l10n.collectionIcon),
              Tab(
                  icon: const Icon(Icons.palette_rounded),
                  text: context.l10n.collectionColor),
            ],
          ),
        ),
        const SizedBox(height: 16),
        AnimatedSize(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 160),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeOutCubic,
            child: KeyedSubtree(
              key: ValueKey(_tabController.index),
              child: tabContent,
            ),
          ),
        ),
      ],
    );
  }
}

class _PreviewCard extends StatelessWidget {
  final String name;
  final IconData icon;
  final Color color;
  final bool isGroup;

  const _PreviewCard({
    required this.name,
    required this.icon,
    required this.color,
    required this.isGroup,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.24),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isGroup
                      ? context.l10n.collectionGroupPreview
                      : context.l10n.collectionFolderPreview,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.58),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IconSection extends StatelessWidget {
  final String title;
  final List<AppIconOption> options;
  final IconData selectedIcon;
  final Color selectedColor;
  final ValueChanged<IconData> onSelected;

  const _IconSection({
    required this.title,
    required this.options,
    required this.selectedIcon,
    required this.selectedColor,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.64),
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final option in options)
                _IconChoice(
                  option: option,
                  selected: selectedIcon == option.icon,
                  selectedColor: selectedColor,
                  onTap: () => onSelected(option.icon),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _IconChoice extends StatelessWidget {
  final AppIconOption option;
  final bool selected;
  final Color selectedColor;
  final VoidCallback onTap;

  const _IconChoice({
    required this.option,
    required this.selected,
    required this.selectedColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final foreground = selected
        ? selectedColor
        : theme.colorScheme.onSurface.withValues(alpha: 0.78);
    return Tooltip(
      message: option.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          width: 48,
          height: 48,
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: selected
                ? selectedColor.withValues(alpha: 0.13)
                : Colors.transparent,
            shape: BoxShape.circle,
            border: Border.all(
              color: selected
                  ? selectedColor
                  : theme.colorScheme.outline.withValues(alpha: 0.16),
              width: selected ? 1.8 : 1,
            ),
          ),
          child: Icon(option.icon, color: foreground, size: 25),
        ),
      ),
    );
  }
}

class _ColorFamilyList extends StatelessWidget {
  final List<Color> colors;
  final List<FolderColorFamily> families;
  final Color selectedColor;
  final ValueChanged<Color> onSelected;

  const _ColorFamilyList({
    required this.colors,
    required this.families,
    required this.selectedColor,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final sections = families.where((family) {
      final end = family.start + family.count;
      return family.start >= 0 && family.count > 0 && end <= colors.length;
    });
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final family in sections)
          _ColorSection(
            title: folderColorFamilyLabel(family.label, context.l10n),
            colors: colors.sublist(family.start, family.start + family.count),
            selectedColor: selectedColor,
            onSelected: onSelected,
          ),
      ],
    );
  }
}

class _ColorSection extends StatelessWidget {
  final String title;
  final List<Color> colors;
  final Color selectedColor;
  final ValueChanged<Color> onSelected;

  const _ColorSection({
    required this.title,
    required this.colors,
    required this.selectedColor,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.64),
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          _ColorGrid(
            colors: colors,
            selectedColor: selectedColor,
            onSelected: onSelected,
          ),
        ],
      ),
    );
  }
}

class _ColorGrid extends StatelessWidget {
  final List<Color> colors;
  final Color selectedColor;
  final ValueChanged<Color> onSelected;

  const _ColorGrid({
    required this.colors,
    required this.selectedColor,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final color in colors)
          GestureDetector(
            onTap: () => onSelected(color),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(
                  color: selectedColor == color
                      ? theme.colorScheme.onSurface
                      : theme.colorScheme.outline.withValues(alpha: 0.18),
                  width: selectedColor == color ? 2.6 : 1,
                ),
                boxShadow: [
                  if (selectedColor == color)
                    BoxShadow(
                      color: color.withValues(alpha: 0.35),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                ],
              ),
              child: selectedColor == color
                  ? Icon(
                      Icons.check_rounded,
                      color: _readableCheckColor(color),
                      size: 18,
                    )
                  : null,
            ),
          ),
      ],
    );
  }

  Color _readableCheckColor(Color color) {
    return color.computeLuminance() > 0.68 ? Colors.black87 : Colors.white;
  }
}
