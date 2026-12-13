import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

import '../l10n/generated/app_localizations.dart';
import '../widgets/deokive_header_title.dart';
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
      appBar: deokiveAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
            child: SegmentedButton<_RaidView>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: _RaidView.calendar,
                  icon: const Icon(Icons.calendar_today_outlined),
                  label: Text(strings.calendar),
                ),
                ButtonSegment(
                  value: _RaidView.map,
                  icon: const Icon(Icons.map_outlined),
                  label: Text(strings.mapTab),
                ),
              ],
              selected: {_view},
              onSelectionChanged: (selection) => setState(() {
                _view = selection.single;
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
