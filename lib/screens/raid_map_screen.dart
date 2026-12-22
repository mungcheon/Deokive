import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/raid_map_places.dart';
import '../theme/deokive_palette.dart';
import '../widgets/deokive_section_tabs.dart';
import '../widgets/google_map_embed.dart';
import '../widgets/deokive_header_title.dart';

const _googleMapsKey = String.fromEnvironment('DEOKIVE_GOOGLE_MAPS_EMBED_KEY');

Uri raidGoogleMapUri(RaidMapRegion region, RaidMapPlace? place,
    {String apiKey = _googleMapsKey}) {
  final center = place?.point ?? region.center;
  final point = '${center.latitude},${center.longitude}';
  final zoom = '${place == null ? region.zoom.round() : 17}';
  if (apiKey.trim().isEmpty) {
    return Uri.https('www.google.com', '/maps', {
      'q': point,
      'z': zoom,
      'output': 'embed',
    });
  }
  return Uri.https(
      'www.google.com', '/maps/embed/v1/${place == null ? 'view' : 'place'}', {
    'key': apiKey,
    if (place == null) 'center': point else 'q': point,
    'zoom': zoom,
  });
}

const _tileUrl = String.fromEnvironment(
  'DEOKIVE_MAP_TILE_URL',
  defaultValue: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
);

const _icons = {
  RaidMapCategory.popup: Icons.event_outlined,
  RaidMapCategory.cafe: Icons.local_cafe_outlined,
  RaidMapCategory.goods: Icons.shopping_bag_outlined,
  RaidMapCategory.secondhand: Icons.storefront_outlined,
};

class _MapLabels {
  const _MapLabels(this.title, this.regions, this.categories, this.empty,
      this.source, this.openMap, this.linkError);

  final String title;
  final List<String> regions;
  final List<String> categories;
  final String empty;
  final String source;
  final String openMap;
  final String linkError;

  String category(RaidMapCategory? value) =>
      categories[value == null ? 0 : value.index + 1];

  static _MapLabels of(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return switch ((locale.languageCode, locale.scriptCode)) {
      ('ko', _) => const _MapLabels(
          '토벌지도',
          ['대한민국', '일본', '중국'],
          ['전체', '팝업', '콜라보 카페', '굿즈 판매점', '중고점'],
          '이 조건에 등록된 장소가 없어요.',
          '공식 안내',
          'Google 지도에서 열기',
          '링크를 열 수 없어요.'),
      ('ja', _) => const _MapLabels(
          '遠征マップ',
          ['韓国', '日本', '中国'],
          ['すべて', 'ポップアップ', 'コラボカフェ', 'グッズ店', '中古店'],
          '条件に一致するスポットはありません。',
          '公式情報',
          'Google マップで開く',
          'リンクを開けませんでした。'),
      ('zh', 'Hant') => const _MapLabels(
          '巡遊地圖',
          ['韓國', '日本', '中國'],
          ['全部', '快閃店', '聯名咖啡廳', '周邊商店', '二手店'],
          '目前沒有符合條件的地點。',
          '官方資訊',
          '在 Google 地圖開啟',
          '無法開啟連結。'),
      ('zh', _) => const _MapLabels(
          '巡游地图',
          ['韩国', '日本', '中国'],
          ['全部', '快闪店', '联名咖啡厅', '周边店', '二手店'],
          '目前没有符合条件的地点。',
          '官方信息',
          '在 Google 地图打开',
          '无法打开链接。'),
      _ => const _MapLabels(
          'Raid Map',
          ['South Korea', 'Japan', 'China'],
          ['All', 'Pop-ups', 'Collab cafés', 'Merch shops', 'Secondhand'],
          'No places match these filters.',
          'Official info',
          'Open in Google Maps',
          'Could not open the link.'),
    };
  }
}

class RaidMapScreen extends StatefulWidget {
  const RaidMapScreen({super.key, this.tileProvider, this.showHeader = true});

  final bool showHeader;

  final TileProvider? tileProvider;

  @override
  State<RaidMapScreen> createState() => _RaidMapScreenState();
}

class _RaidMapScreenState extends State<RaidMapScreen> {
  final _mapController = MapController();
  RaidMapRegion _region = RaidMapRegion.korea;
  RaidMapCategory? _category;
  RaidMapPlace? _googlePlace;
  bool _preferGoogle = true;

  bool get _hasGoogleMap => kIsWeb && widget.tileProvider == null;
  bool get _usingGoogleMap => _hasGoogleMap && _preferGoogle;

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  void _selectRegion(RaidMapRegion region) {
    if (_region == region) return;
    setState(() {
      _region = region;
      _googlePlace = null;
    });
    if (!_usingGoogleMap) _mapController.move(region.center, region.zoom);
  }

  Future<void> _openLink(Uri uri) async {
    try {
      if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
    } on Exception {
      // Report unavailable browsers and failed launches in the UI.
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(_MapLabels.of(context).linkError)),
    );
  }

  String? _eventDates(RaidMapPlace place) {
    final start = place.startsOn;
    final end = place.endsOn;
    if (start == null || end == null) return null;
    final format = DateFormat.yMMMd(Localizations.localeOf(context).toString());
    DateTime date(int value) =>
        DateTime.utc(value ~/ 10000, value ~/ 100 % 100, value % 100);
    return '${format.format(date(start))} – ${format.format(date(end))}';
  }

  Future<void> _showPlace(RaidMapPlace place) async {
    final labels = _MapLabels.of(context);
    final dates = _eventDates(place);
    final point = place.point;
    final externalMap = Uri.https(
      'www.google.com',
      '/maps/search/',
      {'api': '1', 'query': '${point.latitude},${point.longitude}'},
    );
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      builder: (context) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(labels.category(place.category)),
              const SizedBox(height: 6),
              Text(place.name, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              SelectableText(place.address),
              if (dates != null) ...[
                const SizedBox(height: 8),
                Text(dates),
              ],
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton.icon(
                    onPressed: () => _openLink(externalMap),
                    icon: const Icon(Icons.map_outlined),
                    label: Text(labels.openMap),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _openLink(Uri.parse(place.source)),
                    icon: const Icon(Icons.open_in_new),
                    label: Text(labels.source),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final labels = _MapLabels.of(context);
    final theme = Theme.of(context);
    final palette = theme.extension<DeokivePalette>();
    final primary = palette?.primary ?? theme.colorScheme.primary;
    final now = DateTime.now();
    final places = raidMapPlaces.where((place) {
      return place.region == _region &&
          (_category == null || place.category == _category) &&
          place.isListedAt(now);
    }).toList();
    return Scaffold(
      appBar:
          widget.showHeader ? deokiveAppBar(screenTitle: labels.title) : null,
      body: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: DeokiveSectionTabs<RaidMapRegion>(
                tabs: [
                  for (final region in RaidMapRegion.values)
                    (
                      value: region,
                      label: labels.regions[region.index],
                      icon: null,
                    ),
                ],
                selected: _region,
                onSelected: _selectRegion,
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
              child: Row(
                children: [
                  for (final category in [null, ...RaidMapCategory.values])
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: ChoiceChip(
                        label: Text(labels.category(category)),
                        selected: _category == category,
                        showCheckmark: false,
                        visualDensity: VisualDensity.compact,
                        selectedColor: primary.withValues(alpha: .20),
                        onSelected: (_) => setState(() {
                          _category = category;
                          _googlePlace = null;
                        }),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  const SizedBox(width: 4),
                  Expanded(
                      child: Text(
                    _usingGoogleMap ? 'Google Maps' : 'OpenStreetMap',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelMedium,
                  )),
                  TextButton.icon(
                    onPressed: _hasGoogleMap
                        ? () => setState(() => _preferGoogle = !_preferGoogle)
                        : () =>
                            _openLink(Uri.https('www.google.com', '/maps/@', {
                              'api': '1',
                              'map_action': 'map',
                              'center':
                                  '${_region.center.latitude},${_region.center.longitude}',
                              'zoom': '${_region.zoom.round()}',
                            })),
                    icon: Icon(
                        _hasGoogleMap
                            ? Icons.layers_outlined
                            : Icons.open_in_new,
                        size: 18),
                    label: Text(_hasGoogleMap
                        ? (_usingGoogleMap ? 'OpenStreetMap' : 'Google Maps')
                        : labels.openMap),
                  ),
                ],
              ),
            ),
            Expanded(
                flex: 3,
                child: _usingGoogleMap ? _buildGoogleMap() : _buildMap(places)),
            Expanded(
              flex: 2,
              child: places.isEmpty
                  ? Center(child: Text(labels.empty))
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
                      itemCount: places.length,
                      itemBuilder: (context, index) {
                        final place = places[index];
                        return Card(
                          clipBehavior: Clip.antiAlias,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: primary.withValues(alpha: .14),
                              foregroundColor:
                                  palette?.text ?? theme.colorScheme.onSurface,
                              child: Icon(_icons[place.category]),
                            ),
                            title: Text(place.name),
                            subtitle: Text(_eventDates(place) ?? place.address),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () {
                              if (_usingGoogleMap) {
                                setState(() => _googlePlace = place);
                              } else {
                                _mapController.move(place.point, 17);
                              }
                              _showPlace(place);
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGoogleMap() {
    final uri = raidGoogleMapUri(_region, _googlePlace);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ClipRRect(
          borderRadius: BorderRadius.circular(22), child: googleMapEmbed(uri)),
    );
  }

  Widget _buildMap(List<RaidMapPlace> places) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: _region.center,
                initialZoom: _region.zoom,
                minZoom: 4,
                maxZoom: 19,
                backgroundColor: theme.colorScheme.surfaceContainer,
                interactionOptions: const InteractionOptions(
                  flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
                ),
              ),
              children: [
                TileLayer(
                  urlTemplate: _tileUrl,
                  tileProvider: widget.tileProvider,
                  userAgentPackageName: 'kr.kro.deokive',
                  panBuffer: 0,
                ),
                MarkerLayer(
                  markers: [
                    for (final place in places)
                      Marker(
                        key: ValueKey(place.name),
                        point: place.point,
                        width: 40,
                        height: 40,
                        child: IconButton.filled(
                          tooltip: place.name,
                          onPressed: () => _showPlace(place),
                          iconSize: 19,
                          icon: Icon(_icons[place.category]),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            PositionedDirectional(
              bottom: 4,
              end: 4,
              child: Material(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(5),
                child: InkWell(
                  onTap: () => _openLink(
                    Uri.https('www.openstreetmap.org', '/copyright'),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Text(
                      '© OpenStreetMap contributors',
                      style: theme.textTheme.labelSmall,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
