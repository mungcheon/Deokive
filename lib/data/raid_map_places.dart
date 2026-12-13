import 'package:latlong2/latlong.dart';

enum RaidMapRegion {
  korea(LatLng(37.553, 126.920), 13, 9),
  japan(LatLng(35.705, 139.727), 11, 9),
  china(LatLng(31.267, 121.493), 11, 8);

  const RaidMapRegion(this.center, this.zoom, this.utcOffset);

  final LatLng center;
  final double zoom;
  final int utcOffset;
}

enum RaidMapCategory { popup, cafe, goods, secondhand }

class RaidMapPlace {
  const RaidMapPlace({
    required this.region,
    required this.category,
    required this.name,
    required this.address,
    required this.point,
    required this.source,
    this.startsOn,
    this.endsOn,
  });

  final RaidMapRegion region;
  final RaidMapCategory category;
  final String name;
  final String address;
  final LatLng point;
  final String source;
  // Dates are calendar dates at the venue, stored as YYYYMMDD.
  final int? startsOn;
  final int? endsOn;

  bool isListedAt(DateTime now) {
    final lastDay = endsOn;
    if (lastDay == null) return true;
    final local = now.toUtc().add(Duration(hours: region.utcOffset));
    return local.year * 10000 + local.month * 100 + local.day <= lastDay;
  }
}

const raidMapPlaces = [
  RaidMapPlace(
    region: RaidMapRegion.korea,
    category: RaidMapCategory.goods,
    name: '애니메이트 홍대',
    address: '서울 마포구 양화로 188, AK PLAZA 홍대 5층',
    point: LatLng(37.5578, 126.9265),
    source: 'https://www.animate.co.jp/en/shop/hongdae/',
  ),
  RaidMapPlace(
    region: RaidMapRegion.korea,
    category: RaidMapCategory.cafe,
    name: '애니플러스샵 서울 합정점',
    address: '서울 마포구 월드컵로3길 14, 딜라이트 스퀘어 B101–105',
    point: LatLng(37.5487, 126.9148),
    source: 'https://shop.aniplustv.com/offline-shop/HAPJEONG',
  ),
  RaidMapPlace(
    region: RaidMapRegion.japan,
    category: RaidMapCategory.goods,
    name: 'アニメイト池袋本店',
    address: '東京都豊島区東池袋1-20-7',
    point: LatLng(35.7311, 139.7154),
    source: 'https://www.animate.co.jp/en/shop/ikebukuro/',
  ),
  RaidMapPlace(
    region: RaidMapRegion.japan,
    category: RaidMapCategory.cafe,
    name: 'アニメイトカフェスタンド Hareza池袋',
    address: '東京都豊島区東池袋1-16-1 中池袋公園内',
    point: LatLng(35.73164, 139.71494),
    source: 'https://www.animatecafe.jp/shop',
  ),
  RaidMapPlace(
    region: RaidMapRegion.japan,
    category: RaidMapCategory.secondhand,
    name: 'まんだらけ コンプレックス',
    address: '東京都千代田区外神田3-11-12',
    point: LatLng(35.7008, 139.7703),
    source: 'https://www.mandarake.co.jp/dir/cmp/index-en.html',
  ),
  RaidMapPlace(
    region: RaidMapRegion.japan,
    category: RaidMapCategory.popup,
    name: 'まいにちみーちゃん POP UP STORE',
    address: '東京都渋谷区道玄坂2-29-1 SHIBUYA109 B1F',
    point: LatLng(35.6596, 139.6992),
    source: 'https://shibuya109.jp/topics/disp-everydaymeechan-popupstore/',
    startsOn: 20261211,
    endsOn: 20261222,
  ),
  RaidMapPlace(
    region: RaidMapRegion.china,
    category: RaidMapCategory.goods,
    name: '百联ZX创趣场',
    address: '上海市黄浦区南京东路340–372号',
    point: LatLng(31.2392, 121.47889),
    source:
        'https://english.shanghai.gov.cn/en-ShoppingCenters/20231217/b2a15a3b91e04920910a62da526eba3d.html',
  ),
  RaidMapPlace(
    region: RaidMapRegion.china,
    category: RaidMapCategory.goods,
    name: '百联ZX造趣场',
    address: '上海市杨浦区四平路2500号',
    point: LatLng(31.30028, 121.51167),
    source:
        'https://english.shanghai.gov.cn/en-TrendyStores/20250212/61bd47112bc94b2489b1f89498c6e4bd.html',
  ),
];
