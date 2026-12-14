import 'package:flutter/material.dart';

import '../theme/deokive_palette.dart';

class DeokiveSectionTabs<T> extends StatelessWidget {
  const DeokiveSectionTabs(
      {super.key,
      required this.tabs,
      required this.selected,
      required this.onSelected});

  final List<({T value, String label, IconData? icon})> tabs;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary =
        theme.extension<DeokivePalette>()?.primary ?? theme.colorScheme.primary;
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: primary.withValues(alpha: .10),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: primary.withValues(alpha: .18)),
      ),
      child: Row(children: [
        for (final tab in tabs)
          Expanded(
              child: _TabButton(
                  selected: selected == tab.value,
                  label: tab.label,
                  icon: tab.icon,
                  primary: primary,
                  onTap: () => onSelected(tab.value))),
      ]),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton(
      {required this.selected,
      required this.label,
      required this.icon,
      required this.primary,
      required this.onTap});

  final bool selected;
  final String label;
  final IconData? icon;
  final Color primary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = selected
        ? Theme.of(context).colorScheme.onPrimary
        : primary.withValues(alpha: .85);
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          decoration: BoxDecoration(
            color: selected ? primary : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18, color: foreground),
                const SizedBox(width: 6),
              ],
              Flexible(
                  child: Text(label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: foreground,
                          fontSize: 13.5,
                          fontWeight:
                              selected ? FontWeight.w800 : FontWeight.w600))),
            ],
          ),
        ),
      ),
    );
  }
}
