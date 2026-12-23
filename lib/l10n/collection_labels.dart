import '../models/folder_item.dart';
import '../models/goods_item.dart';
import '../state/app_state.dart';
import 'generated/app_localizations.dart';

extension LocalizedFolderName on FolderItem {
  String nameFor(AppLocalizations l) {
    if (isSystemWishlist || id == kSystemWishlistFolderId) {
      return l.wishlistFolderName;
    }
    if (id == 'default-folder' && name == '기본 폴더') return l.defaultFolderName;
    return name;
  }
}

String folderIconGroupLabel(String group, AppLocalizations l) =>
    switch (group) {
      '보관' => l.folderIconStorage,
      '굿즈' => l.folderIconGoods,
      '분위기' => l.folderIconMood,
      '사진첩' => l.folderIconAlbum,
      '상태' => l.folderIconStatus,
      '일정' => l.folderIconSchedule,
      '장소' => l.folderIconPlaces,
      '취향' => l.folderIconInterests,
      '캐릭터' => l.folderIconCharacters,
      _ => group,
    };

String folderColorFamilyLabel(String family, AppLocalizations l) =>
    switch (family) {
      '로즈 / 레드 / 핑크' => l.folderColorRose,
      '피치 / 오렌지 / 옐로우' => l.folderColorPeach,
      '샌드 / 웜 뉴트럴' => l.folderColorSand,
      '올리브 / 그린' => l.folderColorOlive,
      '민트 / 틸 / 시안' => l.folderColorMint,
      '스카이 / 블루' => l.folderColorSky,
      '인디고 / 바이올렛 / 퍼플' => l.folderColorIndigo,
      '뉴트럴' => l.folderColorNeutral,
      _ => family,
    };

extension LocalizedGoodsSort on GoodsSortType {
  String labelFor(AppLocalizations l) => switch (this) {
        GoodsSortType.nameAsc => l.sortByName,
        GoodsSortType.seriesAsc => l.sortBySeries,
        GoodsSortType.characterAsc => l.sortByCharacter,
        GoodsSortType.categoryAsc => l.sortByCategory,
        GoodsSortType.priceAsc => l.sortByPriceLow,
        GoodsSortType.priceDesc => l.sortByPriceHigh,
        GoodsSortType.quantityDesc => l.sortByQuantity,
        GoodsSortType.purchaseDateNewest => l.sortByNewestPurchase,
        GoodsSortType.purchaseDateOldest => l.sortByOldestPurchase,
        GoodsSortType.releaseDateNewest => l.sortByNewestRelease,
        GoodsSortType.releaseDateOldest => l.sortByOldestRelease,
        GoodsSortType.favoritesFirst => l.sortByFavorites,
        GoodsSortType.custom => l.collectionCustomSort,
      };
}

extension LocalizedFolderSort on FolderSortType {
  String labelFor(AppLocalizations l) => switch (this) {
        FolderSortType.nameAsc => l.sortByName,
        FolderSortType.goodsCountDesc => l.sortByGoodsCount,
        FolderSortType.custom => l.collectionCustomSort,
      };
}

String goodsStatusLabel(GoodsItem item, AppLocalizations l) =>
    switch (item.status) {
      '미개봉' => l.goodsUnopened,
      '개봉' => l.goodsOpened,
      '사용감 있음' || '중고' => l.goodsUsed,
      '예약' || '예약구매' => l.goodsPreorder,
      '위시' => l.purchaseStateWished,
      _ => item.status,
    };

String goodsMemoLabel(String? memo, AppLocalizations l) {
  if (memo == null || memo.isEmpty) return '-';
  const prefix = 'DB에서 추가';
  const sourcePrefix = '출처: ';
  final lines = memo.split('\n');
  if (lines.first != prefix) return memo;
  return [
    l.goodsImported,
    for (final line in lines.skip(1))
      if (line.startsWith(sourcePrefix))
        l.goodsImportedSource(line.substring(sourcePrefix.length))
      else
        line,
  ].join('\n');
}

String goodsCategoryLabel(String value, AppLocalizations l) =>
    switch (value.trim()) {
      'figure' || '피규어' => l.categoryFigure,
      'plush' || '인형' || '봉제인형' || '봉제 인형' => l.categoryPlush,
      'poster' || '포스터' => l.categoryPoster,
      'card' || '카드' => l.categoryCard,
      'badge' || '배지' || '뱃지' || '캔뱃지' => l.categoryBadge,
      'keyring' || '키링' => l.categoryKeyring,
      'sticker' || '스티커' => l.categorySticker,
      'standee' || '스탠디' || '아크릴 스탠드' || '아크릴스탠드' => l.categoryStandee,
      'photoCard' || '포토카드' => l.categoryPhotoCard,
      'artBook' || '아트북' => l.categoryArtBook,
      'clothing' || '의류' => l.categoryClothing,
      'accessory' || '액세서리' => l.categoryAccessory,
      'other' || '기타' => l.categoryOther,
      '굿즈' => l.goodsCountLabel,
      _ => _catalogCategoryLabel(value, l.localeName),
    };

String _catalogCategoryLabel(String value, String locale) {
  final labels = _catalogCategories[value.trim()];
  if (labels == null) return value;
  return switch (locale) {
    'en' => labels.$1,
    'ja' => labels.$2,
    'zh_Hant' => labels.$4,
    'zh' || 'zh_Hans' => labels.$3,
    _ => value,
  };
}

const _catalogCategories = {
  '가방': ('Bags', 'バッグ', '包袋', '包袋'),
  '과자/콜라보': ('Collaboration snacks', 'コラボお菓子', '联名零食', '聯名零食'),
  '기타 굿즈': ('Other merchandise', 'その他のグッズ', '其他周边', '其他周邊'),
  '노트': ('Notebooks', 'ノート', '笔记本', '筆記本'),
  '누이/펜던트': ('Plush pendants', 'ぬいぐるみペンダント', '毛绒挂件', '毛絨掛件'),
  '도시락': ('Lunch boxes', '弁当箱', '便当盒', '便當盒'),
  '따쿠스이': ('Dakusui', 'ダクスイ', 'Dakusui', 'Dakusui'),
  '래시가드': ('Rash guards', 'ラッシュガード', '防晒泳衣', '防曬泳衣'),
  '런치백': ('Lunch bags', 'ランチバッグ', '午餐包', '午餐包'),
  '레인웨어': ('Rainwear', 'レインウェア', '雨具', '雨具'),
  '리플리카': ('Replicas', 'レプリカ', '复制品', '複製品'),
  '마그넷': ('Magnets', 'マグネット', '磁贴', '磁鐵'),
  '마스코트': ('Mascots', 'マスコット', '吉祥物', '吉祥物'),
  '머그컵': ('Mugs', 'マグカップ', '马克杯', '馬克杯'),
  '문구': ('Stationery', '文房具', '文具', '文具'),
  '물병': ('Water bottles', '水筒', '水壶', '水壺'),
  '미러': ('Mirrors', 'ミラー', '镜子', '鏡子'),
  '보드': ('Boards', 'ボード', '展示板', '展示板'),
  '뷰티': ('Beauty', '美容', '美妆', '美妝'),
  '블라인드 박스': ('Blind boxes', 'ブラインドボックス', '盲盒', '盲盒'),
  '사코슈': ('Sacoches', 'サコッシュ', '斜挎小包', '斜背小包'),
  '색지': ('Art boards', '色紙', '色纸', '色紙'),
  '생활용품': ('Daily essentials', '生活用品', '生活用品', '生活用品'),
  '생활잡화': ('Household goods', '生活雑貨', '生活杂货', '生活雜貨'),
  '선풍기': ('Fans', '扇風機', '风扇', '風扇'),
  '소프비': ('Soft vinyl figures', 'ソフビ', '软胶公仔', '軟膠公仔'),
  '쇼핑백': ('Shopping bags', 'ショッピングバッグ', '购物袋', '購物袋'),
  '수영복': ('Swimwear', '水着', '泳装', '泳裝'),
  '슬로건': ('Slogan banners', 'スローガン', '应援手幅', '應援手幅'),
  '시즌 그리팅': ('Season’s greetings', 'シーズングリーティング', '年历套装', '年曆套組'),
  '식기': ('Tableware', '食器', '餐具', '餐具'),
  '식품': ('Food', '食品', '食品', '食品'),
  '식품/스티커': ('Food and stickers', '食品・ステッカー', '食品与贴纸', '食品與貼紙'),
  '식품/콜라보': ('Collaboration food', 'コラボ食品', '联名食品', '聯名食品'),
  '아크릴': ('Acrylic goods', 'アクリルグッズ', '亚克力周边', '壓克力周邊'),
  '아크릴 스트랩': ('Acrylic straps', 'アクリルストラップ', '亚克力挂绳', '壓克力掛繩'),
  '아크릴 키링': ('Acrylic keyrings', 'アクリルキーホルダー', '亚克力钥匙扣', '壓克力鑰匙圈'),
  '앨범': ('Albums', 'アルバム', '专辑', '專輯'),
  '에코백': ('Tote bags', 'エコバッグ', '环保袋', '環保袋'),
  '완구': ('Toys', 'おもちゃ', '玩具', '玩具'),
  '웨이스트백': ('Waist bags', 'ウエストバッグ', '腰包', '腰包'),
  '응원봉': ('Light sticks', 'ペンライト', '应援棒', '應援棒'),
  '응원용품': ('Fan supplies', '応援グッズ', '应援用品', '應援用品'),
  '주방용품': ('Kitchenware', 'キッチン用品', '厨房用品', '廚房用品'),
  '참': ('Charms', 'チャーム', '挂饰', '掛飾'),
  '카드/브로마이드': ('Cards and prints', 'カード・ブロマイド', '卡片与写真', '卡片與寫真'),
  '카페 굿즈': ('Café merchandise', 'カフェグッズ', '咖啡店周边', '咖啡店周邊'),
  '캡슐토이': ('Capsule toys', 'カプセルトイ', '扭蛋', '扭蛋'),
  '콜라보 굿즈': ('Collaboration merch', 'コラボグッズ', '联名周边', '聯名周邊'),
  '크로스백': ('Crossbody bags', 'ショルダーバッグ', '斜挎包', '斜背包'),
  '클리어파일': ('Clear folders', 'クリアファイル', '透明文件袋', '透明文件夾'),
  '클립': ('Clips', 'クリップ', '夹子', '夾子'),
  '타월': ('Towels', 'タオル', '毛巾', '毛巾'),
  '태피스트리': ('Tapestries', 'タペストリー', '挂布', '掛布'),
  '트레이딩 카드': ('Trading cards', 'トレーディングカード', '交换卡', '交換卡'),
  '파우치': ('Pouches', 'ポーチ', '收纳包', '收納包'),
  '퍼즐': ('Puzzles', 'パズル', '拼图', '拼圖'),
  '포토북': ('Photobooks', 'フォトブック', '写真集', '寫真集'),
  '필통': ('Pencil cases', 'ペンケース', '笔袋', '筆袋'),
};
