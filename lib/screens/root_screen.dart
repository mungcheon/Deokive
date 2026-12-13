import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_strings.dart';
import '../state/app_state.dart';
import '../theme/deokive_palette.dart';
import 'board_screen.dart';
import 'folders_screen.dart';
import 'home_screen.dart';
import 'ledger_screen.dart';
import 'raid_screen.dart';
import 'settings_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  final List<int> _tabHistory = [];
  Future<void> _onDestinationSelected(AppState appState, int index) async {
    final previousIndex = appState.currentTabIndex;
    if (previousIndex == index) return;

    _tabHistory.remove(index);
    _tabHistory.add(previousIndex);
    appState.setTab(index);
  }

  Future<bool> _handleSystemBack(AppState appState) async {
    if (_tabHistory.isNotEmpty) {
      final previousTab = _tabHistory.removeLast();
      appState.setTab(previousTab);
      return false;
    }

    if (appState.currentTabIndex != 0) {
      appState.setTab(0);
      return false;
    }

    return true;
  }

  bool _canPopRoot(AppState appState) {
    return _tabHistory.isEmpty && appState.currentTabIndex == 0;
  }

  Widget _buildDestination(
    BuildContext context,
    AppState appState,
    _BottomTabItem item,
    int index,
  ) {
    final theme = Theme.of(context);
    final palette = theme.extension<DeokivePalette>()!;
    final selected = appState.currentTabIndex == index;
    final foreground = selected
        ? theme.colorScheme.onSurface
        : theme.colorScheme.onSurfaceVariant;
    return Expanded(
      child: Semantics(
        selected: selected,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _onDestinationSelected(appState, index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: BoxDecoration(
              color: selected ? palette.primary.withValues(alpha: 0.18) : null,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(selected ? item.selectedIcon : item.icon,
                    color: foreground, size: 21),
                const SizedBox(height: 3),
                Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: foreground,
                    fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, _) {
        final pages = [
          const HomeScreen(),
          const InformationScreen(),
          const FoldersScreen(),
          const RaidScreen(),
          const SettingsScreen(),
          const LedgerScreen(),
        ];
        final theme = Theme.of(context);
        final palette = theme.extension<DeokivePalette>()!;
        final strings = AppStrings.of(appState.appLanguage);
        final items = [
          _BottomTabItem(
            icon: Icons.home_outlined,
            selectedIcon: Icons.home,
            label: strings.home,
          ),
          _BottomTabItem(
            icon: Icons.info_outline_rounded,
            selectedIcon: Icons.info_rounded,
            label: AppStrings.translations(context).informationTab,
          ),
          _BottomTabItem(
            icon: Icons.folder_outlined,
            selectedIcon: Icons.folder,
            label: strings.folders,
          ),
          _BottomTabItem(
            icon: Icons.calendar_month_outlined,
            selectedIcon: Icons.calendar_month,
            label: strings.raidTab,
          ),
          _BottomTabItem(
            icon: Icons.settings_outlined,
            selectedIcon: Icons.settings,
            label: strings.settings,
          ),
          _BottomTabItem(
            icon: Icons.receipt_long_outlined,
            selectedIcon: Icons.receipt_long_rounded,
            label: AppStrings.translations(context).ledgerTab,
          ),
        ];

        return PopScope(
          canPop: _canPopRoot(appState),
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) {
              _handleSystemBack(appState);
            }
          },
          child: Scaffold(
            body: IndexedStack(
              index: appState.currentTabIndex,
              children: [
                for (var index = 0; index < pages.length; index++)
                  TickerMode(
                    enabled: appState.currentTabIndex == index,
                    child: pages[index],
                  ),
              ],
            ),
            bottomNavigationBar: SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(2, 6, 2, 8),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  border: Border(
                    top: BorderSide(
                      color: theme.colorScheme.outline.withValues(alpha: 0.9),
                    ),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 10,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Row(children: [
                        for (final index in [5, 1, 2])
                          _buildDestination(
                              context, appState, items[index], index),
                      ]),
                    ),
                    Semantics(
                      selected: appState.currentTabIndex == 0,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: IconButton.filled(
                          tooltip: strings.home,
                          style: IconButton.styleFrom(
                            fixedSize: const Size.square(48),
                            shape: const CircleBorder(),
                            backgroundColor: palette.primary,
                            foregroundColor:
                                ThemeData.estimateBrightnessForColor(
                                            palette.primary) ==
                                        Brightness.dark
                                    ? Colors.white
                                    : Colors.black87,
                          ),
                          icon: Icon(appState.currentTabIndex == 0
                              ? Icons.home_rounded
                              : Icons.home_outlined),
                          onPressed: () => _onDestinationSelected(appState, 0),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Row(children: [
                        for (final index in [3, 4])
                          _buildDestination(
                              context, appState, items[index], index),
                      ]),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _BottomTabItem {
  final IconData icon;
  final IconData selectedIcon;
  final String label;

  const _BottomTabItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });
}
