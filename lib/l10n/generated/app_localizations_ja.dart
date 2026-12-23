// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get goodsDetailTitle => 'グッズ詳細';

  @override
  String get goodsNameLabel => '名前';

  @override
  String get goodsSeriesLabel => 'シリーズ';

  @override
  String get goodsCategoryLabel => 'カテゴリ';

  @override
  String get goodsStatusLabel => '状態';

  @override
  String get goodsQuantityLabel => '数量';

  @override
  String get goodsListPrice => '定価';

  @override
  String get goodsPaidPrice => '購入価格';

  @override
  String get goodsPriceCompare => '価格比較';

  @override
  String get goodsPurchaseDateLabel => '購入日';

  @override
  String get goodsMaker => 'メーカー';

  @override
  String get goodsMemo => 'メモ';

  @override
  String get goodsAtListPrice => '定価で購入';

  @override
  String goodsPriceSaved(String amount, String rate) {
    return '$amount お得（$rate%）';
  }

  @override
  String goodsPriceOver(String amount, String rate) {
    return '定価より $amount 高い（$rate%）';
  }

  @override
  String goodsConvertedListPrice(String amount) {
    return '（換算した定価：$amount）';
  }

  @override
  String get goodsMovedToFolder => 'コレクションフォルダに移動しました。';

  @override
  String get goodsImported => 'カタログから追加';

  @override
  String goodsImportedSource(String source) {
    return '出典：$source';
  }

  @override
  String get settingsTermsBody =>
      'Deokive 利用規約（概要）\n\n1. サービスの目的\nDeokive はグッズコレクションを記録・整理するための個人用アーカイブです。\n\n2. アカウントと責任\n利用者はニックネームや端末情報などの連携情報を自ら管理し、不注意によって生じた問題について責任を負います。\n\n3. コンテンツ\n投稿、コメント、画像の作成・アップロードに関する責任は利用者にあります。Deokive はサービス提供に必要な範囲でこのデータを処理します。\n\n4. 禁止行為\n他者の権利の侵害、違法コンテンツの投稿、サービス運営の妨害を禁止します。\n\n5. 規約の変更\n規約を変更する場合は、お知らせやアップデートで案内します。';

  @override
  String get settingsPrivacyBody =>
      'Deokive プライバシーポリシー（概要）\n\n1. 収集する情報\n・端末とプロフィール：端末識別子、ニックネーム、プロフィール画像（任意）\n・個人アーカイブ：入力されたグッズ情報、フォルダ情報、個人予定、メモ、画像\n・共有データ：掲示板の投稿・コメント、いいね、閲覧記録、管理者のお知らせ・情報投稿、共有予定\n・任意：Google アカウントの連携時に Google が提供する一部の基本プロフィール情報\n\n2. 利用目的\n・ウェブアプリの機能提供、端末ごとのローカルアーカイブの維持\n・掲示板、共有予定、お知らせの同期\n・管理者による運営、問い合わせ対応、基本的なエラー対応\n\n3. 保存先\n・グッズ、フォルダ、個人予定などの大半の個人データは、この端末のブラウザーのローカルストレージに保存されます。\n・投稿、コメント、いいね、閲覧記録、ニックネーム、端末識別子、管理者投稿、共有予定など、利用者間で共有するデータはサーバーに保存される場合があります。\n・現在、自動クラウドバックアップは提供していません。\n\n4. 第三者への提供\n法令に基づく場合を除き、利用者データを販売または任意で第三者に提供することはありません。\n\n5. 利用者の権利\n・ニックネームの変更、端末の連携解除、ブラウザーのローカルデータの削除を行えます。\n・ブラウザーデータの削除や端末の変更により、ローカルにのみ保存されたデータを復元できない場合があります。\n\n6. オフライン利用\n・一部の画面や個人データは端末のキャッシュからオフラインで閲覧できます。\n・オフラインでの変更は、サーバー接続が必要な機能にすぐ反映されない場合があります。\n\nお問い合わせ：deokivecs@gmail.com\n\n欲しいものリストを共有すると、商品名、画像パス、任意で写真のサムネイルをSupabaseに一時保存します。リンクを知る人は共有停止または期限（最長24時間）まで閲覧できます。';

  @override
  String get settingsNotice => 'ご案内';

  @override
  String get paletteZeroTwo => 'ゼロツー ピンク';

  @override
  String get palettePikachu => 'ピカチュウ イエロー';

  @override
  String get paletteMidoriya => '緑谷 グリーン';

  @override
  String get paletteMiku => 'ミク ミント';

  @override
  String get paletteHoshino => '星野 パープル';

  @override
  String get paletteKillua => 'キルア ホワイト';

  @override
  String get paletteHachiware => 'ハチワレ ブルー';

  @override
  String get paletteKotori => 'ことり ベージュ';

  @override
  String get collectionManualHint => '項目を長押しして移動します。';

  @override
  String get collectionNameRequired => 'フォルダ名を入力してください。';

  @override
  String get collectionReservedName => 'ウィッシュリストやお気に入り以外の名前を選んでください。';

  @override
  String get collectionEditFolder => 'グッズフォルダを編集';

  @override
  String get collectionEditGroup => 'フォルダグループを編集';

  @override
  String get collectionCreateFolder => 'グッズフォルダを作成';

  @override
  String get collectionCreateGroup => 'フォルダグループを作成';

  @override
  String get collectionNewFolder => '新しいグッズフォルダ';

  @override
  String get collectionNewGroup => '新しいフォルダグループ';

  @override
  String get collectionFolderName => 'フォルダ名';

  @override
  String get collectionGroupName => 'グループ名';

  @override
  String get collectionCreate => '作成';

  @override
  String get collectionIcon => 'アイコン';

  @override
  String get collectionColor => '色';

  @override
  String get collectionFolderPreview => 'グッズフォルダのプレビュー';

  @override
  String get collectionGroupPreview => 'フォルダグループのプレビュー';

  @override
  String get catalogSearch => '名前・作品・キャラクター・バーコードで検索';

  @override
  String get catalogClearSearch => '検索をクリア';

  @override
  String get wishShare => '欲しいものリストを共有';

  @override
  String get wishInfo => 'リンクやQRコードを知る人は選んだ商品名と画像を閲覧できます。共有後の変更は反映されません。';

  @override
  String get wishDuration => '共有時間';

  @override
  String wishHours(Object hours) {
    return '$hours時間';
  }

  @override
  String get wishPhotos => '自分で追加した写真も含める';

  @override
  String get wishPhotoNote => '各商品の最初の写真だけを縮小して共有します。';

  @override
  String wishPreview(Object count) {
    return '共有する商品（$count件）';
  }

  @override
  String get wishPublish => '共有リンクを作成';

  @override
  String wishUntil(Object time) {
    return '$timeまで閲覧可能';
  }

  @override
  String get wishStop => '共有を停止';

  @override
  String get wishCopy => 'リンクをコピー';

  @override
  String get wishCopied => 'リンクをコピーしました。';

  @override
  String get wishSend => 'リンクを共有';

  @override
  String get wishClosed => '共有が終了したか、リンクが無効です。';

  @override
  String get wishUnavailable => '一時共有サーバーが未設定です。';

  @override
  String get wishError => '共有サーバーに接続できません。もう一度お試しください。';

  @override
  String get wishLimit => '最大500件です。商品を減らすか、追加した写真を除いてください。';

  @override
  String get wishEmpty => '欲しいものを追加してください。';

  @override
  String get wishHint => 'リンクやQRコードで一時共有';

  @override
  String get wishSaveWarning => '共有を停止しても保存済みの画像やスクリーンショットは削除できません。';

  @override
  String get catalogAll => 'すべて';

  @override
  String catalogCategoryIncluded(Object category) {
    return '$categoryを含む';
  }

  @override
  String catalogCategoryExcluded(Object category) {
    return '$categoryを除外';
  }

  @override
  String get catalogMultiSelect => '複数選択';

  @override
  String catalogSelected(int count) {
    return '$count 件選択済み';
  }

  @override
  String get catalogCancelSelection => '選択をキャンセル';

  @override
  String catalogAddSelected(int count) {
    return '選択した $count 件を追加';
  }

  @override
  String get catalogAdd => '追加';

  @override
  String get catalogAdding => '追加中…';

  @override
  String get catalogAddOwned => 'コレクションに追加';

  @override
  String catalogOwnedCount(int count) {
    return 'コレクションに $count 件';
  }

  @override
  String catalogAlreadyOwned(int count) {
    return 'コレクションに $count 件あります。追加で登録できます。';
  }

  @override
  String get catalogPickFolder => '次の画面で保存先を選べます。初期設定は一番上のフォルダです。';

  @override
  String catalogDefaultFolder(String folder) {
    return '「$folder」が初期の保存先になります。';
  }

  @override
  String get catalogNoResults => '検索結果がありません';

  @override
  String get catalogTryAnother => '検索語を短くするか、別のカテゴリを選んでください。';

  @override
  String get catalogDestinationHeader => 'カタログ商品の保存先';

  @override
  String catalogBatchDestinationHeader(int count) {
    return 'グッズ $count 件の保存先';
  }

  @override
  String get catalogDestinationHint => '持っているグッズはフォルダへ、欲しいグッズはウィッシュリストへ保存できます。';

  @override
  String get catalogDestinationFolder => '保存先フォルダ';

  @override
  String get catalogChooseFolder => 'フォルダを選択';

  @override
  String catalogSavedTo(String folder) {
    return '$folder に保存';
  }

  @override
  String get catalogViewFolder => 'フォルダを表示';

  @override
  String catalogSavedGood(String name, String folder) {
    return '$name を $folder に追加しました。';
  }

  @override
  String catalogSavedBatch(int count, String folder) {
    return 'グッズ $count 件を $folder に追加しました。';
  }

  @override
  String get catalogImportFailed => 'カタログ商品を追加できませんでした。';

  @override
  String get catalogNoFolders => 'グッズを追加する前にフォルダを作成してください。';

  @override
  String get catalogDuplicateTitle => 'すでにコレクションにあります';

  @override
  String get catalogDuplicateConfirm => 'すでに登録済みのグッズがあります。選択したグッズを追加しますか？';

  @override
  String get settingsNickname => 'ニックネーム設定';

  @override
  String get settingsUnlink => '端末の連携を解除';

  @override
  String get settingsUnlinked => '端末の連携を解除しました。ローカルデータはこの端末に残ります。';

  @override
  String get settingsPalette => 'カラーパレット';

  @override
  String get settingsTextSize => '文字サイズ';

  @override
  String get settingsFont => 'フォント';

  @override
  String get settingsSmall => '小';

  @override
  String get settingsMedium => '中';

  @override
  String get settingsLarge => '大';

  @override
  String get settingsDefaultFont => 'Pretendard（既定）';

  @override
  String get settingsTerms => '利用規約';

  @override
  String get settingsPrivacy => 'プライバシーポリシー';

  @override
  String get settingsLicenses => 'ライセンス・著作権';

  @override
  String get settingsVersion => 'アプリのバージョン';

  @override
  String get settingsGoogleLink => 'Google アカウント連携';

  @override
  String get settingsGoogleHint => 'Google でも同じアカウントにログイン';

  @override
  String get settingsAdjustPhoto => 'プロフィール写真の調整';

  @override
  String get settingsPhotoHint => '写真をドラッグして中央に合わせ、スライダーで拡大率を調整してください。';

  @override
  String get settingsZoom => '拡大';

  @override
  String get settingsApply => '適用';

  @override
  String get settingsNicknameLimit => '15文字まで';

  @override
  String get settingsAdminNickname => '管理者のニックネームは固定されています。';

  @override
  String get settingsLicenseIntro =>
      'Deokive は独自コードに加え、Flutter などのサードパーティーパッケージを使用しています。';

  @override
  String get settingsLicenseTitle => 'Deokive のライセンス';

  @override
  String get settingsCopyright => '著作権';

  @override
  String get settingsOpenSource => '主なオープンソースコンポーネント';

  @override
  String get settingsLicenseHint => '下のボタンから各オープンソースライセンスの全文を確認できます。';

  @override
  String get settingsLicenseButton => 'すべてのオープンソース通知を表示';

  @override
  String get collectionTitle => 'コレクション';

  @override
  String get collectionFavorites => 'お気に入り';

  @override
  String get collectionFavoriteRemove => 'お気に入りから削除';

  @override
  String collectionItemCount(int count) {
    return '$count件';
  }

  @override
  String collectionChildCount(int count) {
    return 'サブフォルダ $count 件';
  }

  @override
  String collectionSelectedCount(int count) {
    return '$count 件選択';
  }

  @override
  String collectionItemQuantity(int count) {
    return '数量 $count 個';
  }

  @override
  String get collectionSearch => 'グッズを検索';

  @override
  String get collectionSearchAll => 'すべてのグッズを検索';

  @override
  String get collectionSearchHint => '名前・シリーズ・バーコードで検索';

  @override
  String get collectionSearchEmpty => '一致するグッズがありません。';

  @override
  String get collectionSearchInstructions => 'キーワードを入力してコレクション内のグッズを検索できます。';

  @override
  String get collectionNoFolder => 'フォルダなし';

  @override
  String get collectionAddGoods => 'グッズを追加';

  @override
  String get collectionAddFolder => 'フォルダを作成';

  @override
  String get collectionAddGroup => 'グループフォルダを作成';

  @override
  String get collectionSort => '並べ替え';

  @override
  String get collectionGoodsSort => 'グッズを並べ替え';

  @override
  String get collectionCustomSort => 'カスタム順';

  @override
  String get collectionSelect => '選択';

  @override
  String get collectionSelectAll => 'すべて選択';

  @override
  String get collectionAllSelected => 'すべて選択済み';

  @override
  String get collectionDeselectAll => 'すべての選択を解除';

  @override
  String get collectionMove => '移動';

  @override
  String get collectionMoveFolder => 'フォルダに移動';

  @override
  String get collectionDestination => '移動先フォルダ';

  @override
  String get collectionNoDestination => '移動先のフォルダがありません。';

  @override
  String get collectionDeleteFolder => 'フォルダを削除';

  @override
  String collectionDeleteFolderPrompt(String folder) {
    return '「$folder」フォルダを削除しますか？';
  }

  @override
  String get collectionFolderNotEmpty => 'フォルダを空にしてから削除してください。';

  @override
  String get collectionCannotNestGroup => 'グループフォルダは別のグループに移動できません。';

  @override
  String get collectionLoginRequired => 'フォルダやグッズを追加するにはログインしてください。';

  @override
  String get collectionEmpty => 'グッズがありません。';

  @override
  String get collectionGroupEmpty => 'グッズがまだありません。＋で追加できます。';

  @override
  String get collectionExportEmpty => 'エクスポートするグッズがありません。';

  @override
  String get collectionMore => 'その他の操作';

  @override
  String get collectionEdit => '編集';

  @override
  String get collectionGroupGoods => 'このグループのグッズ';

  @override
  String get collectionListView => 'リスト表示';

  @override
  String get collectionGridView => 'グリッド表示';

  @override
  String get collectionNoDetails => '詳細情報なし';

  @override
  String get badgeCollectionTitle => 'バッジコレクション';

  @override
  String get badgeEquippedTitle => '装着中のバッジ';

  @override
  String badgeEquippedCount(int count, int total) {
    return '装着 $count/$total';
  }

  @override
  String badgeEarnedCount(int count, int total) {
    return '$count/$total 獲得';
  }

  @override
  String get badgeCollectionCategory => '収集数のバッジ';

  @override
  String get badgeSpendingCategory => '購入額のバッジ';

  @override
  String get badgeOrganizingCategory => '整理のバッジ';

  @override
  String badgeEquipLimit(int count) {
    return 'バッジは最大 $count 個まで装着できます。';
  }

  @override
  String get badgeEquippedStatus => '装着中';

  @override
  String get badgeTapToEquip => 'タップして装着';

  @override
  String get badgeLocked => '未解放';

  @override
  String get badgeBackgroundLocked => '選択した背景は未解放のため、解放済みの最上位の背景を表示します。';

  @override
  String badgeRegisterGoods(int count) {
    return 'グッズを $count 点以上登録';
  }

  @override
  String badgeSpendAmount(String amount) {
    return '購入額の合計を $amount 以上記録';
  }

  @override
  String get settingsGoogleUnlink => 'Google アカウント連携を解除';

  @override
  String get settingsUnlinkAction => '解除';

  @override
  String get settingsGoogleLinked => '連携済み';

  @override
  String get settingsGoogleLinking => '連携中…';

  @override
  String get settingsGoogleLinkAction => 'Google アカウントを連携';

  @override
  String get settingsGoogleSuccess => 'Google アカウントを連携しました。';

  @override
  String get settingsGoogleUnlinked => 'Google アカウントの連携を解除しました。';

  @override
  String get settingsGoogleUnlinkHint =>
      '連携を解除すると、このアカウントに Google でログインできなくなります。ニックネームでのログインは引き続き使えます。';

  @override
  String get settingsGoogleLinkedHint =>
      'ニックネームと Google ログインは同じアカウントを使用し、プロフィールや掲示板の履歴も引き継がれます。';

  @override
  String get settingsGoogleLinkSetup =>
      'Google を連携すると、ほかの端末でも同じアカウントとデータを利用できます。';

  @override
  String get settingsGoogleLinkError => 'Google アカウントを連携できませんでした。';

  @override
  String get settingsGoogleLinkCancelled => '連携をキャンセルしました。';

  @override
  String get settingsGoogleLinkTaken => 'この Google アカウントはすでに別のアカウントに連携されています。';

  @override
  String get settingsGoogleLinkLogin => 'Google を連携するにはニックネームでログインしてください。';

  @override
  String get settingsGoogleLinkMissing => 'アカウント情報が見つかりません。再度ログインしてください。';

  @override
  String get goodsUnopened => '未開封';

  @override
  String get goodsOpened => '開封済み';

  @override
  String get goodsUsed => '中古';

  @override
  String get goodsPreorder => '予約済み';

  @override
  String get badgeTitleCount01 => '駆け出しコレクター';

  @override
  String get badgeTitleCount02 => '片手じゃ足りない';

  @override
  String get badgeTitleCount03 => '両手でも足りない';

  @override
  String get badgeTitleCount04 => 'デスク征服者';

  @override
  String get badgeTitleCount05 => 'ショーケースの住人';

  @override
  String get badgeTitleCount06 => '部屋いっぱいの倉庫';

  @override
  String get badgeTitleCount07 => '展覧会の主催者';

  @override
  String get badgeTitleCount08 => 'ミュージアム館長';

  @override
  String get badgeTitleCount09 => 'グッズ収集の神';

  @override
  String get badgeTitleSpend01 => 'お財布オープン';

  @override
  String get badgeTitleSpend02 => 'プチぜいたく';

  @override
  String get badgeTitleSpend03 => 'へそくりブレイカー';

  @override
  String get badgeTitleSpend04 => 'お財布ブレイカー';

  @override
  String get badgeTitleSpend05 => '名誉 VIP';

  @override
  String get badgeTitleSpend06 => '給料泥棒';

  @override
  String get badgeTitleSpend07 => '口座残高ゼロクラブ';

  @override
  String get badgeTitleSpend08 => 'グッズ大株主';

  @override
  String get badgeTitleSpend09 => '住宅資金はグッズへ';

  @override
  String get badgeTitleOrg01 => 'はじめての記録';

  @override
  String get badgeDescriptionOrg01 => 'グッズ 1 点以上に詳細情報を入力';

  @override
  String get badgeTitleOrg02 => 'フォルダ整理入門';

  @override
  String get badgeDescriptionOrg02 => 'フォルダを 1 個以上作成';

  @override
  String get badgeTitleOrg03 => 'カテゴリ分類家';

  @override
  String get badgeDescriptionOrg03 => 'グッズ 10 点以上にカテゴリを設定';

  @override
  String get badgeTitleOrg04 => '情報アナリスト';

  @override
  String get badgeDescriptionOrg04 => 'グッズ 10 点以上に公式価格を登録';

  @override
  String get badgeTitleOrg05 => '基本情報コンプリート';

  @override
  String get badgeDescriptionOrg05 => 'グッズ 20 点以上の基本情報を完成';

  @override
  String get badgeTitleOrg06 => '数量管理の達人';

  @override
  String get badgeDescriptionOrg06 => '数量 3 個以上のグッズを 1 点以上登録';

  @override
  String get badgeTitleOrg07 => '整理の百科事典';

  @override
  String get badgeDescriptionOrg07 => 'フォルダを 5 個以上管理';

  @override
  String get badgeTitleOrg08 => '未開封の守り人';

  @override
  String get badgeDescriptionOrg08 => '未開封のグッズを 10 点以上登録';

  @override
  String get badgeTitleOrg09 => '整理の達人';

  @override
  String get badgeDescriptionOrg09 => '整理のバッジを 5 個以上獲得';

  @override
  String get officialXAccounts => '公式Xアカウント';

  @override
  String get officialXPost => '公式X投稿';

  @override
  String officialXSource(String account) {
    return '出典：$account';
  }

  @override
  String get officialXLoading => '投稿を読み込み中…';

  @override
  String get officialXUnavailable => 'このX投稿を読み込めませんでした。';

  @override
  String get officialXTranslation => '自動翻訳';

  @override
  String get badgeEmptySlot => '空きスロット';

  @override
  String get badgeChooseOwned => '装着するバッジを選択';

  @override
  String get badgeNoAvailable => '装着できる獲得済みバッジがありません。';

  @override
  String get badgeRemove => 'バッジを外す';

  @override
  String get badgeShowcaseBackground => 'バッジ展示背景';

  @override
  String get badgeBackgroundOff => 'オフ';

  @override
  String get badgeBackgroundLinen => 'リネン';

  @override
  String get badgeBackgroundCloud => '雲';

  @override
  String get badgeBackgroundPetal => '花びら';

  @override
  String get badgeBackgroundWave => '波';

  @override
  String get badgeBackgroundStars => '星明かり';

  @override
  String get badgeBackgroundHint => '5レベルごとに新しいバッジ展示背景が解放されます。';

  @override
  String get deviceSignIn => 'この端末でゲストとして始める';

  @override
  String get home => 'ホーム';

  @override
  String get board => '掲示板';

  @override
  String get folders => 'フォルダ';

  @override
  String get calendar => 'カレンダー';

  @override
  String get settings => '設定';

  @override
  String get homeSectionNotice => 'お知らせ';

  @override
  String get homeSectionGoodsNews => 'グッズニュース';

  @override
  String get homeSectionEvent => 'イベント';

  @override
  String get boardSectionFreeTalk => '雑談';

  @override
  String get boardSectionTrade => '取引';

  @override
  String get boardSectionEventSchedule => 'イベント日程';

  @override
  String get boardNewPost => '新規投稿';

  @override
  String get boardEmptyState => 'まだ投稿がありません。';

  @override
  String get boardComingSoon => '掲示板機能は近日公開予定です。';

  @override
  String get languageLabel => '言語';

  @override
  String get languageHelp => 'アプリの表示言語を選択してください。';

  @override
  String get korean => '한국어';

  @override
  String get english => 'English';

  @override
  String get japanese => '日本語';

  @override
  String get chineseSimplified => '简体中文';

  @override
  String get chineseTraditional => '繁體中文';

  @override
  String get guest => 'ゲスト';

  @override
  String get loginRequiredAccountId => 'ログインが必要です';

  @override
  String get authGuest => 'ゲスト';

  @override
  String get authLocal => '一般アカウント';

  @override
  String get authGoogle => 'Googleアカウント';

  @override
  String get defaultFolderName => 'デフォルトフォルダ';

  @override
  String get wishlistFolderName => 'ウィッシュリスト';

  @override
  String get sortByName => '名前順';

  @override
  String get sortByGoodsCount => 'グッズが多い順';

  @override
  String get sortByPriceLow => '価格が安い順';

  @override
  String get sortByPriceHigh => '価格が高い順';

  @override
  String get sortBySeries => 'シリーズ順';

  @override
  String get sortByCharacter => 'キャラクター順';

  @override
  String get sortByCategory => 'カテゴリ順';

  @override
  String get sortByNewestPurchase => '購入日が新しい順';

  @override
  String get sortByOldestPurchase => '購入日が古い順';

  @override
  String get sortByNewestRelease => '発売日が新しい順';

  @override
  String get sortByOldestRelease => '発売日が古い順';

  @override
  String get sortByQuantity => '数量が多い順';

  @override
  String get sortByFavorites => 'お気に入り優先';

  @override
  String get purchaseStateWished => 'ウィッシュ';

  @override
  String get purchaseStateOrdered => '注文済';

  @override
  String get purchaseStateArrived => '到着';

  @override
  String get purchaseStateOwned => '所持中';

  @override
  String get markAsPurchased => '購入済みにする';

  @override
  String get moveToOwnedFolder => '所持フォルダへ移動';

  @override
  String get addToWishlist => 'ウィッシュリストへ追加';

  @override
  String get currencyKrw => 'ウォン (KRW)';

  @override
  String get currencyUsd => 'ドル (USD)';

  @override
  String get currencyJpy => '円 (JPY)';

  @override
  String get currencyEur => 'ユーロ (EUR)';

  @override
  String get currencyCny => '元 (CNY)';

  @override
  String get tapToChangeCurrency => 'タップして通貨を変更';

  @override
  String get categoryFigure => 'フィギュア';

  @override
  String get categoryPlush => 'ぬいぐるみ';

  @override
  String get categoryPoster => 'ポスター';

  @override
  String get categoryCard => 'カード';

  @override
  String get categoryBadge => 'バッジ';

  @override
  String get categoryKeyring => 'キーホルダー';

  @override
  String get categorySticker => 'ステッカー';

  @override
  String get categoryStandee => 'アクスタ';

  @override
  String get categoryPhotoCard => 'フォトカード';

  @override
  String get categoryArtBook => 'アートブック';

  @override
  String get categoryClothing => '衣類';

  @override
  String get categoryAccessory => 'アクセサリー';

  @override
  String get categoryOther => 'その他';

  @override
  String get totalGoodsCount => 'グッズ総数';

  @override
  String get totalSpending => '購入費用';

  @override
  String get exportCsv => 'CSVエクスポート';

  @override
  String get csvExportedMessage => 'グッズ一覧をCSVに保存しました。';

  @override
  String get csvExportFailed => 'CSVの書き出しに失敗しました。';

  @override
  String get characterChartTitle => 'キャラクター別グッズ数';

  @override
  String get categoryChartTitle => 'カテゴリ別グッズ数';

  @override
  String get noChartData => '表示するデータがまだありません。';

  @override
  String get autocompleteHint => '既存の値を検索または新規入力';

  @override
  String get addNewValue => '新規追加';

  @override
  String get releaseDateLabel => '発売日';

  @override
  String get characterNameLabel => 'キャラクター';

  @override
  String get selectDate => '日付を選択';

  @override
  String get backupStatusLoggedOut => 'ログイン後にバックアップ状態を確認できます。';

  @override
  String get backupStatusGoogle => '個人のGoogle Driveバックアップが利用できます。';

  @override
  String get backupStatusLocal => '一般アカウントのクラウドバックアップは今後対応予定です。';

  @override
  String get googleUnsupported => '現在のプラットフォームではGoogleログインに対応していません。';

  @override
  String get googleNotConfigured => 'Googleログインの設定がまだ完了していません。';

  @override
  String get googleConfigError =>
      'Googleログインの設定が未完了か認証に失敗しました。Androidのパッケージ名とSHA-1、iOSのClient IDとURLスキームを確認してください。';

  @override
  String get googleInitializing => 'Googleログインを初期化中です。';

  @override
  String get googleBackupEnabled =>
      'GoogleアカウントでログインするとプロフィールとGoogle Driveバックアップを準備できます。';

  @override
  String get googleAccountIdLocked => 'GoogleログインアカウントはIDを変更できません。';

  @override
  String get accountIdHelp => '英字と数字のみ使用できます。';

  @override
  String get tagHelp => '英字と数字のみ、スペースは使えません。';

  @override
  String get profileSaveError => 'プロフィールを保存できません。タグとIDの形式を確認してください。';

  @override
  String get todayRecommendation => '今日のおすすめ';

  @override
  String get close => '閉じる';

  @override
  String get cameraCapture => 'カメラで撮影';

  @override
  String get chooseFromLibrary => 'アルバムから選択';

  @override
  String get editProfile => 'プロフィール編集';

  @override
  String get displayName => 'ニックネーム';

  @override
  String get accountId => 'ID';

  @override
  String get tag => 'タグ';

  @override
  String get cancel => 'キャンセル';

  @override
  String get save => '保存';

  @override
  String get login => 'ログイン';

  @override
  String get loginWithGoogle => 'Googleでログイン';

  @override
  String get signOut => 'ログアウト';

  @override
  String get theme => 'テーマ';

  @override
  String get darkMode => 'ダークモード';

  @override
  String get pushEnabled => '通知を受け取る';

  @override
  String get support => 'お問い合わせ';

  @override
  String get homeSectionBanner => 'おすすめ';

  @override
  String get homeSectionNews => 'お知らせ';

  @override
  String get homeBadgeShowcase => 'バッジ展示';

  @override
  String get noEquippedBadges => 'まだ装着したバッジがありません。';

  @override
  String get folderCountLabel => 'フォルダ';

  @override
  String get goodsCountLabel => 'グッズ';

  @override
  String get badgeCountLabel => 'バッジ';

  @override
  String get inquiryCategoryGeneral => '一般的なお問い合わせ';

  @override
  String get inquiryCategoryBug => 'バグ報告';

  @override
  String get inquiryCategoryAccount => 'アカウントについて';

  @override
  String get inquiryCategoryPayment => '決済について';

  @override
  String get inquiryCategoryFeature => '機能の提案';

  @override
  String get inquiryCategoryLabel => 'お問い合わせカテゴリ';

  @override
  String get inquiryTitleLabel => '件名';

  @override
  String get inquiryTitleRequired => '件名を入力してください。';

  @override
  String get inquiryContentLabel => 'お問い合わせ内容';

  @override
  String get inquiryContentRequired => 'お問い合わせ内容を入力してください。';

  @override
  String get supportFormHeader => '問い合わせメール作成';

  @override
  String get supportFormDescription =>
      '内容を作成するとdeokivecs@gmail.com宛のメール作成画面が開きます。';

  @override
  String get openMailComposer => 'メール作成を開く';

  @override
  String get mailLaunchFailed => 'メールアプリを開けませんでした。設定を確認してください。';

  @override
  String get mailComposeOpened => 'メール下書きが開きました。送信すると問い合わせが完了します。';

  @override
  String get myInquiries => 'マイ問い合わせ';

  @override
  String get noInquiries => 'まだお問い合わせはありません。';

  @override
  String get inquiryAnswered => '回答済';

  @override
  String get inquiryPending => '回答待ち';

  @override
  String get inquiryDetailTitle => '問い合わせ詳細';

  @override
  String get adminAnswer => '管理者からの回答';

  @override
  String get noAnswerYet => 'まだ回答が登録されていません。';

  @override
  String get newsDetailTitle => 'お知らせ詳細';

  @override
  String get noNewsPosts => 'まだ投稿がありません。';

  @override
  String get authLoginTab => 'ログイン';

  @override
  String get authSignupTab => '会員登録';

  @override
  String get authNicknameLabel => 'ニックネーム';

  @override
  String get authPasswordLabel => 'パスワード';

  @override
  String get authPasswordConfirmLabel => 'パスワード確認';

  @override
  String get authKeepSignedIn => 'ログイン状態を保持';

  @override
  String get authForgotPassword => 'パスワードを忘れた場合';

  @override
  String get authForgotPasswordEnterId => '登録したID';

  @override
  String get authCompleteSignup => '会員登録を完了';

  @override
  String get authMsgIdPasswordRequired => 'IDとパスワードを入力してください。';

  @override
  String get authMsgIdInvalidChars => 'IDは英字と数字のみ使用できます。';

  @override
  String get authMsgNicknameRequired => 'ニックネームを入力してください。';

  @override
  String get authMsgPasswordMismatch => 'パスワード確認が一致しません。';

  @override
  String get authMsgPasswordTooShort => 'パスワードは6文字以上である必要があります。';

  @override
  String get authMsgIdTaken => 'このIDはすでに使用されています。';

  @override
  String get authMsgLoginFailed => '登録された情報と一致しません。';

  @override
  String get authMsgIdEmptyOnReset => 'IDを入力してください。';

  @override
  String authMsgResetSent(String id) {
    return '$id アカウントのパスワード復元は後ほど対応します。';
  }

  @override
  String authSignupNoticeTagPrefix(String tag) {
    return '最初のタグは $tag で発行されます。';
  }

  @override
  String get authSignupNoticeTagBody =>
      '新規アカウントには @deokive と連番が付与され、設定から変更できます。タグは英字と数字のみ使用できます。';

  @override
  String get authSignupNoticeBackup =>
      '一般登録の情報は端末ローカルに保存されます。一般アカウントのクラウドバックアップには制限があり、Google DriveバックアップはGoogleログインアカウントで利用予定です。';

  @override
  String get raidTab => '遠征';

  @override
  String get mapTab => '地図';

  @override
  String get editAccountTag => 'アカウントタグを編集';

  @override
  String get invalidAccountTag =>
      '半角英数字とアンダースコアを2〜20文字で入力してください。adminと番号付きDeokiveタグは予約済みです。';

  @override
  String get accountTagTaken => 'そのタグは既に使われています。';

  @override
  String get accountTagUnavailable => 'アカウントタグを取得できません。';

  @override
  String get retry => '再試行';

  @override
  String get confirm => '確認';

  @override
  String get continueAction => '続ける';

  @override
  String get calendarCreate => '予定を作成';

  @override
  String get calendarEdit => '予定を編集';

  @override
  String get calendarEventName => '予定名';

  @override
  String get calendarStart => '開始';

  @override
  String get calendarEnd => '終了';

  @override
  String get chooseColor => '色を選択';

  @override
  String get memo => 'メモ';

  @override
  String get calendarNameRequired => '予定名を入力してください。';

  @override
  String get calendarEndAfterStart => '終了時刻は開始時刻より後にしてください。';

  @override
  String get calendarLoginRequired => '予定を追加するにはログインしてください。';

  @override
  String get calendarEmpty => '予定はありません。';

  @override
  String get calendarDelete => '予定を削除';

  @override
  String get calendarDeletePrompt => 'この予定を削除しますか？元に戻すことはできません。';

  @override
  String get deleteAction => '削除';

  @override
  String get avatarTitle => 'アバターをカスタマイズ';

  @override
  String get avatarBackground => '背景';

  @override
  String get avatarBody => 'からだ';

  @override
  String get avatarHair => '髪';

  @override
  String get avatarOutfit => '衣装';

  @override
  String get avatarAccessory => '小物';

  @override
  String get avatarSkinTone => '肌の色';

  @override
  String get avatarHairColor => '髪色';

  @override
  String get avatarUnset => '未設定';

  @override
  String get avatarMasculine => '男性';

  @override
  String get avatarFeminine => '女性';

  @override
  String get avatarBob => '丸みのあるボブ';

  @override
  String get avatarAntlers => 'トナカイの角';

  @override
  String get avatarNose => 'トナカイの鼻';

  @override
  String get avatarBag => 'バッグ';

  @override
  String get avatarRibbon => '赤いリボン';

  @override
  String get colorBasic => '標準';

  @override
  String get colorLight => '明るい色';

  @override
  String get colorPeach => 'ピーチ';

  @override
  String get colorTan => '日焼け色';

  @override
  String get colorBrown => 'ブラウン';

  @override
  String get colorBlue => 'ブルー';

  @override
  String get colorPurple => 'パープル';

  @override
  String get colorPink => 'ピンク';

  @override
  String get colorBlack => 'ブラック';

  @override
  String get colorCamel => 'キャメル';

  @override
  String get colorMint => 'ミント';

  @override
  String get deviceBackupTitle => 'バックアップと端末移行';

  @override
  String get deviceBackupDescription =>
      'ログインせずにグッズ、フォルダ、写真、個人の予定、支出記録を移行できます。ニックネームやプロフィールの設定も復元するには、端末モードで開始し、この画面でバックアップファイルを選んでください。ファイルは安全な場所に保管してください。';

  @override
  String get deviceBackupSave => 'バックアップファイルを保存';

  @override
  String get deviceBackupShare => '別の端末へ送信';

  @override
  String get deviceBackupRestore => 'バックアップファイルを復元';

  @override
  String get deviceBackupReplace =>
      '現在の記録と、端末モードで復元できるプロフィール情報をバックアップで置き換えます。現在のデータを残す場合は先にバックアップを保存してください。';

  @override
  String get deviceBackupFileSaved => 'バックアップファイルを保存しました。';

  @override
  String get deviceBackupInvalidFile => '有効なDeokiveのバックアップファイルを選んでください。';

  @override
  String get deviceBackupError =>
      'バックアップ処理に失敗しました。ファイルと空き容量をご確認ください。旧オンラインバックアップの場合は通信状況をご確認ください。';

  @override
  String get deviceBackupRecoverLegacy => '旧オンラインバックアップを復元';

  @override
  String get cloudBackup => 'アカウントバックアップ';

  @override
  String get cloudKakao => 'Kakaoで続行';

  @override
  String get cloudGoogle => 'Googleで続行';

  @override
  String get cloudCreateProfile => 'Deokiveプロフィールを作成';

  @override
  String get cloudNickname => 'Deokiveニックネーム';

  @override
  String get cloudNicknameHelp => 'ハングル・英数字・アンダースコアを使ってください。';

  @override
  String get cloudSaveProfile => 'プロフィールを保存';

  @override
  String get cloudUpload => 'この端末のデータをクラウドに保存';

  @override
  String get cloudDownload => 'クラウドからこの端末に復元';

  @override
  String get cloudSignOut => 'クラウドアカウントからログアウト';

  @override
  String get cloudNeedsHttps => 'アカウントにログインするには、WebアプリをHTTPSで開いてください。';

  @override
  String get cloudIntro => 'グッズ、フォルダ、写真、個人予定、支出記録はアカウントに自動保存されます。';

  @override
  String get cloudQuotaTitle => '無料ストレージの上限に達しました';

  @override
  String get cloudQuotaBody => 'プロフィールを保存できませんでした。端末の記録とバックアップファイルは引き続き使えます。';

  @override
  String get cloudConflictTitle => '別の端末でバックアップが変更されました';

  @override
  String get cloudConflictBody => '別の端末でバックアップが変更されました。設定のアカウントを確認してください。';

  @override
  String get cloudConnectionError => 'クラウドに接続できません';

  @override
  String get cloudConnectionHelp => 'プロジェクト設定とインターネット接続を確認してください。';

  @override
  String get cloudActionError => '操作を完了できません';

  @override
  String get cloudActionHelp => 'ログイン状態とインターネット接続を確認してください。';

  @override
  String get cloudGoogleUnavailable => '現在はご利用いただけません';

  @override
  String get cloudGoogleAlternative => 'Kakaoでログインできます。';

  @override
  String get cloudSavePrompt => 'クラウドに保存しますか？';

  @override
  String get cloudFirstSave => 'この端末のグッズ、フォルダ、個人予定、支出記録をアカウントに保存します。';

  @override
  String get cloudReplaceBackup => 'この端末のデータでアカウントのバックアップを置き換えます。';

  @override
  String get cloudSaved => 'クラウドに保存しました。';

  @override
  String get cloudNoBackup => 'バックアップがありません';

  @override
  String get cloudNoBackupHelp => '先に別の端末でクラウドに保存してください。';

  @override
  String get cloudRestorePrompt => 'クラウドバックアップを復元しますか？';

  @override
  String get cloudReplaceDevice =>
      'この端末のグッズ、フォルダ、個人予定、支出記録をアカウントのバックアップで置き換えます。';

  @override
  String get cloudRestored => 'この端末にバックアップを復元しました。';

  @override
  String get deletePostTitle => '投稿を削除';

  @override
  String deleteSelectedPosts(int count) {
    return '選択した$count件の投稿を削除しますか？元には戻せません。';
  }

  @override
  String deletePostNamed(String title) {
    return '「$title」を削除しますか？元には戻せません。';
  }

  @override
  String get deletePostPrompt => 'この投稿を削除しますか？';

  @override
  String get deleteTradeTitle => '取引投稿を削除';

  @override
  String get deleteTradePrompt => 'この取引投稿を削除しますか？';

  @override
  String get catalogAddConfirm => 'このグッズをコレクションに追加しますか？';

  @override
  String get moveToFolderPrompt => 'どのフォルダに移動しますか？';

  @override
  String get deleteGoodsTitle => 'グッズを削除';

  @override
  String deleteGoodsPrompt(int count) {
    return 'グッズを$count件削除しますか？';
  }

  @override
  String get unlinkDeviceTitle => '端末プロフィールの連携を解除';

  @override
  String get unlinkDevicePrompt => 'この端末のニックネーム連携を解除しますか？端末のグッズデータは保持されます。';

  @override
  String get newCommentNotice => '新着コメント';

  @override
  String get informationTab => '情報';

  @override
  String get informationBoard => '情報一覧';

  @override
  String get informationArchive => '保存した情報';

  @override
  String get informationAllGenres => 'すべて';

  @override
  String get informationChiikawa => 'ちいかわ';

  @override
  String get informationPokemon => 'ポケモン';

  @override
  String get informationFigures => 'フィギュア';

  @override
  String get informationLottery => 'くじ';

  @override
  String get informationOther => 'その他';

  @override
  String get informationEmpty => '情報はまだありません。';

  @override
  String get informationArchiveEmpty => '保存した情報はありません。';

  @override
  String get informationLike => 'いいね';

  @override
  String get informationUnlike => 'いいねを取り消す';

  @override
  String get informationViews => '閲覧数';

  @override
  String get informationSave => '記事を保存';

  @override
  String get informationUnsave => '保存を解除';

  @override
  String get informationSource => '出典';

  @override
  String get ledgerTab => '家計簿';

  @override
  String get ledgerMonthlyTotal => '今月の支出';

  @override
  String get ledgerEmpty => '今月の支出記録はありません。';

  @override
  String get ledgerAdd => '支出を追加';

  @override
  String get ledgerEdit => '支出を編集';

  @override
  String get ledgerTitle => '支出項目';

  @override
  String get ledgerAmount => '金額';

  @override
  String get ledgerCurrency => '通貨';

  @override
  String get ledgerDate => '支出日';

  @override
  String get ledgerInvalidAmount => '通貨に合った金額を入力してください。';

  @override
  String get ledgerTitleRequired => '支出項目を入力してください。';

  @override
  String get ledgerGoods => 'グッズ購入';

  @override
  String get ledgerManual => '手動記録';

  @override
  String get ledgerUndated => '購入日未入力';

  @override
  String get ledgerDeletePrompt => 'この支出を削除しますか？';

  @override
  String get homeBrand => 'ダックカイブ';

  @override
  String get homeCollected => '収集グッズ総数';

  @override
  String get homeFolderCount => 'フォルダ総数';

  @override
  String get homeBadgeCount => 'バッジ総数';

  @override
  String get homeCollectorTitle => '新人コレクター';

  @override
  String get homeDisplayCase => 'マイグッズショーケース';

  @override
  String get homeDecorate => 'ショーケースを編集';

  @override
  String get homeShowcaseDone => '完了';

  @override
  String get homeShowcaseHint => 'タップで入れ替え、長押ししてドラッグで並べ替えます。';

  @override
  String get homeChooseGood => 'グッズを選ぶ';

  @override
  String get homeGoodSearch => '手持ちグッズを検索';

  @override
  String get homeEmptySlot => '空きスロット';

  @override
  String get homeUnslot => '展示から外す';

  @override
  String get homeNoGoods => '展示できるグッズがありません。';

  @override
  String get homeCustomizeProfile => 'プロフィールを飾る';

  @override
  String get homeProfileSkin => 'プロフィール背景';

  @override
  String get homeAvatarFrame => 'アバターフレーム';

  @override
  String get homeCosmeticDefault => '標準';

  @override
  String get homeCosmeticRipple => '波紋';

  @override
  String get homeCosmeticAurora => 'オーロラ';

  @override
  String get homeCosmeticHalo => 'ハロー';

  @override
  String get homeCosmeticDoubleRing => 'ダブルリング';

  @override
  String get homeCosmeticApplied => '適用中';

  @override
  String get homeCosmeticOwned => '解放済み';

  @override
  String get homeShareProfile => 'プロフィールカードを共有';

  @override
  String get homeShareImage => '画像を共有';

  @override
  String get homeShareError => 'プロフィール画像を作成または共有できませんでした。';

  @override
  String get homeCatalog => 'グッズDB';

  @override
  String get homeOpenCatalog => 'DBを開く';

  @override
  String get homeCatalogHint => '検索してコレクションやウィッシュリストに追加';

  @override
  String get homeOpenStats => '収集統計を見る';

  @override
  String get informationNoticeCategory => 'お知らせ';

  @override
  String get informationSearchHint => '投稿を検索';

  @override
  String get informationSort => '並べ替え';

  @override
  String get informationNewest => '新しい順';

  @override
  String get informationOldest => '古い順';

  @override
  String get informationWriteNotice => 'お知らせを書く';

  @override
  String get informationEditNotice => 'お知らせを編集';

  @override
  String get informationPublish => '公開';

  @override
  String get informationNoticeTitle => 'タイトル';

  @override
  String get informationNoticeBody => '本文';

  @override
  String get informationAttachPhoto => '写真を添付';

  @override
  String get informationImageTooLarge => '2 MB 以下の写真を選んでください。';

  @override
  String get informationImageError => '写真を読み込めません。';

  @override
  String get informationNoticeRequired => 'タイトルと本文を入力してください。';

  @override
  String get informationPublishError => '公開できません。管理者アカウントとサーバー接続を確認してください。';

  @override
  String get folderPurchaseCost => '購入費用';

  @override
  String get folderPurchaseEmpty => '今月の購入記録はありません。';

  @override
  String get folderPurchaseUndated => '購入日未入力';

  @override
  String get cloudAccountTitle => 'アカウント';

  @override
  String get cloudSyncSaving => 'プロフィールをアカウントに保存中…';

  @override
  String get cloudSyncReady => 'プロフィールはアカウントに自動保存され、記録はこの端末に保存されます。';

  @override
  String get cloudSyncPending => 'プロフィールを同期できませんでした。端末の記録は引き続き使えます。';

  @override
  String get cloudReload => '保存済みの記録を読み込む';

  @override
  String get cloudReloadWarning => '未保存の変更を破棄してサーバーの記録を読み込みますか？';

  @override
  String get catalogCollectionDestination => 'マイグッズ';

  @override
  String get catalogAddToChosenFolder => '選択したフォルダーに追加';

  @override
  String catalogDestinationBatchAction(String label, int count) {
    return '$label（$count点）';
  }

  @override
  String get catalogOriginalName => '元の商品名（自動翻訳）';

  @override
  String get catalogReferenceImage => 'シリーズ共通の参考画像';

  @override
  String get catalogProductPhotoPending => '個別の商品写真を確認中';

  @override
  String get folderIconStorage => '収納';

  @override
  String get folderIconGoods => 'グッズ';

  @override
  String get folderIconMood => '雰囲気';

  @override
  String get folderIconAlbum => 'アルバム';

  @override
  String get folderIconStatus => '状態';

  @override
  String get folderIconSchedule => '予定';

  @override
  String get folderIconPlaces => '場所';

  @override
  String get folderIconInterests => '趣味';

  @override
  String get folderIconCharacters => 'キャラクター';

  @override
  String get folderColorRose => 'ローズ / レッド / ピンク';

  @override
  String get folderColorPeach => 'ピーチ / オレンジ / イエロー';

  @override
  String get folderColorSand => 'サンド / ウォームニュートラル';

  @override
  String get folderColorOlive => 'オリーブ / グリーン';

  @override
  String get folderColorMint => 'ミント / ティール / シアン';

  @override
  String get folderColorSky => 'スカイブルー / ブルー';

  @override
  String get folderColorIndigo => 'インディゴ / バイオレット / パープル';

  @override
  String get folderColorNeutral => 'ニュートラル';

  @override
  String get catalogPickerTitle => 'グッズデータベース検索';

  @override
  String get catalogNameInput => 'グッズ名 *';

  @override
  String get catalogNameHint => 'グッズ名を入力するか、公開データベースを検索してください';

  @override
  String get catalogNameRequired => 'グッズ名を入力してください。';

  @override
  String get catalogPickerSearch => 'グッズ名、キャラクター、作品、販売店で検索';

  @override
  String get catalogPickerPrompt => '持っているグッズの名前やキャラクターで検索してください。';

  @override
  String get catalogPickerEmpty => '検索結果がありません。グッズ名を手入力できます。';

  @override
  String catalogPickerCount(int count) {
    return '検索結果 $count件';
  }

  @override
  String catalogPickerOwned(int count) {
    return '$count点所持済み';
  }
}
