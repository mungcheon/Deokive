import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

import '../l10n/generated/app_localizations.dart';
import '../widgets/deokive_header_title.dart';
import '../widgets/deokive_section_tabs.dart';
import 'calendar_screen.dart';
import 'raid_map_screen.dart';

enum _RaidView { calendar, map }

class RaidScreen extends StatefulWidget {
  const RaidScreen({super.key, this.tileProvider});

  final TileProvider? tileProvider;

  @override
  State<RaidScreen> createState() => _RaidScreenState();
}

class _RaidScreenState extends State<RaidScreen> {
  _RaidView _view = _RaidView.calendar;
  bool _mapOpened = false;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return Scaffold(
      appBar: deokiveAppBar(screenTitle: strings.raidTab),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: DeokiveSectionTabs<_RaidView>(
              tabs: [
                (
                  value: _RaidView.calendar,
                  icon: Icons.calendar_today_outlined,
                  label: strings.calendar
                ),
                (
                  value: _RaidView.map,
                  icon: Icons.map_outlined,
                  label: strings.mapTab
                ),
              ],
              selected: _view,
              onSelected: (selection) => setState(() {
                _view = selection;
                if (_view == _RaidView.map) _mapOpened = true;
              }),
            ),
          ),
          Expanded(
            child: IndexedStack(
              index: _view.index,
              children: [
                const CalendarScreen(showHeader: false),
                if (_mapOpened)
                  RaidMapScreen(
                      showHeader: false, tileProvider: widget.tileProvider)
                else
                  const SizedBox.shrink(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
