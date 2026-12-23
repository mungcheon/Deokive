// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get goodsDetailTitle => '周边详情';

  @override
  String get goodsNameLabel => '名称';

  @override
  String get goodsSeriesLabel => '系列';

  @override
  String get goodsCategoryLabel => '分类';

  @override
  String get goodsStatusLabel => '状态';

  @override
  String get goodsQuantityLabel => '数量';

  @override
  String get goodsListPrice => '原价';

  @override
  String get goodsPaidPrice => '购买价格';

  @override
  String get goodsPriceCompare => '价格对比';

  @override
  String get goodsPurchaseDateLabel => '购买日期';

  @override
  String get goodsMaker => '制造商';

  @override
  String get goodsMemo => '备注';

  @override
  String get goodsAtListPrice => '按原价购买';

  @override
  String goodsPriceSaved(String amount, String rate) {
    return '节省 $amount（$rate%）';
  }

  @override
  String goodsPriceOver(String amount, String rate) {
    return '高于原价 $amount（$rate%）';
  }

  @override
  String goodsConvertedListPrice(String amount) {
    return '（原价换算：$amount）';
  }

  @override
  String get goodsMovedToFolder => '已移入收藏文件夹。';

  @override
  String get goodsImported => '从数据库添加';

  @override
  String goodsImportedSource(String source) {
    return '来源：$source';
  }

  @override
  String get settingsTermsBody =>
      'Deokive 服务条款（摘要）\n\n1. 服务目的\nDeokive 是用于记录和整理周边收藏的个人档案服务。\n\n2. 账号与责任\n用户应自行管理昵称、设备信息等关联资料，并对因疏忽造成的问题负责。\n\n3. 内容\n用户对其撰写或上传的帖子、评论和图片负责。Deokive 仅在提供服务所需的范围内处理这些数据。\n\n4. 禁止行为\n禁止侵犯他人权利、发布非法内容或干扰服务运营。\n\n5. 条款变更\n条款变更将通过公告或更新通知。';

  @override
  String get settingsPrivacyBody =>
      'Deokive 隐私政策（摘要）\n\n1. 收集的信息\n• 设备与个人资料：设备标识符、昵称、可选头像\n• 个人档案：用户输入的周边和文件夹信息、私人日程、备注和图片\n• 共享数据：公告板帖子、评论、点赞、浏览记录、管理员公告和信息帖、共享日程\n• 可选信息：关联 Google 账号时，由 Google 提供的部分基本个人资料\n\n2. 使用目的\n• 提供网页应用功能，并维护各设备的本地档案\n• 同步公告板、共享日程和公告\n• 管理服务、回复咨询及处理基本错误\n\n3. 存储位置\n• 收藏、文件夹和私人日程等大多数个人数据保存在当前设备的浏览器本地存储中。\n• 帖子、评论、点赞、浏览记录、昵称、设备标识符、管理员帖和共享日程等共享数据可能保存在服务器上。\n• 目前不提供自动云端备份。\n\n4. 向第三方提供\n除法律要求外，我们不会出售用户数据或自行向第三方提供。\n\n5. 用户权利\n• 用户可自行更改昵称、解除设备关联或删除浏览器本地数据。\n• 删除浏览器数据或更换设备后，仅保存在本地的数据可能无法恢复。\n\n6. 离线使用\n• 部分页面和个人数据可通过设备缓存离线访问。\n• 离线更改可能无法立即反映在需要连接服务器的功能中。\n\n联系我们：deokivecs@gmail.com\n\n分享心愿单会将商品名称、图库路径及可选的照片缩略图临时存入 Supabase。持有链接的人均可查看，直到停止分享或到期（最长24小时）。';

  @override
  String get settingsNotice => '说明';

  @override
  String get paletteZeroTwo => '零二粉';

  @override
  String get palettePikachu => '皮卡丘黄';

  @override
  String get paletteMidoriya => '绿谷绿';

  @override
  String get paletteMiku => '初音薄荷绿';

  @override
  String get paletteHoshino => '星野紫';

  @override
  String get paletteKillua => '奇犽白';

  @override
  String get paletteHachiware => '小八猫蓝';

  @override
  String get paletteKotori => '小鸟米色';

  @override
  String get collectionManualHint => '长按项目可移动位置。';

  @override
  String get collectionNameRequired => '请输入文件夹名称。';

  @override
  String get collectionReservedName => '请选择愿望清单、收藏夹以外的名称。';

  @override
  String get collectionEditFolder => '编辑周边文件夹';

  @override
  String get collectionEditGroup => '编辑分组文件夹';

  @override
  String get collectionCreateFolder => '创建周边文件夹';

  @override
  String get collectionCreateGroup => '创建分组文件夹';

  @override
  String get collectionNewFolder => '新建周边文件夹';

  @override
  String get collectionNewGroup => '新建分组文件夹';

  @override
  String get collectionFolderName => '文件夹名称';

  @override
  String get collectionGroupName => '分组名称';

  @override
  String get collectionCreate => '创建';

  @override
  String get collectionIcon => '图标';

  @override
  String get collectionColor => '颜色';

  @override
  String get collectionFolderPreview => '周边文件夹预览';

  @override
  String get collectionGroupPreview => '分组文件夹预览';

  @override
  String get catalogSearch => '搜索名称、作品、角色或条码';

  @override
  String get catalogClearSearch => '清除搜索';

  @override
  String get wishShare => '分享心愿单';

  @override
  String get wishInfo => '获得链接或二维码的任何人都能看到所选商品名称和图片。后续修改不会同步。';

  @override
  String get wishDuration => '分享时长';

  @override
  String wishHours(Object hours) {
    return '$hours小时';
  }

  @override
  String get wishPhotos => '包含自己上传的照片';

  @override
  String get wishPhotoNote => '仅分享每件商品首张照片的缩略图。';

  @override
  String wishPreview(Object count) {
    return '分享商品（$count件）';
  }

  @override
  String get wishPublish => '创建分享链接';

  @override
  String wishUntil(Object time) {
    return '可查看至 $time';
  }

  @override
  String get wishStop => '停止分享';

  @override
  String get wishCopy => '复制链接';

  @override
  String get wishCopied => '链接已复制。';

  @override
  String get wishSend => '分享链接';

  @override
  String get wishClosed => '分享已结束或链接无效。';

  @override
  String get wishUnavailable => '暂未连接临时分享服务器。';

  @override
  String get wishError => '无法连接分享服务，请稍后重试。';

  @override
  String get wishLimit => '最多分享500件。请减少商品或关闭上传照片。';

  @override
  String get wishEmpty => '请先添加心愿商品。';

  @override
  String get wishHint => '通过链接或二维码临时分享';

  @override
  String get wishSaveWarning => '停止分享不会删除已保存的图片或截图。';

  @override
  String get catalogAll => '全部';

  @override
  String catalogCategoryIncluded(Object category) {
    return '包含$category';
  }

  @override
  String catalogCategoryExcluded(Object category) {
    return '排除$category';
  }

  @override
  String get catalogMultiSelect => '多选';

  @override
  String catalogSelected(int count) {
    return '已选择 $count 项';
  }

  @override
  String get catalogCancelSelection => '取消选择';

  @override
  String catalogAddSelected(int count) {
    return '添加已选的 $count 件';
  }

  @override
  String get catalogAdd => '添加';

  @override
  String get catalogAdding => '正在添加…';

  @override
  String get catalogAddOwned => '添加到收藏';

  @override
  String catalogOwnedCount(int count) {
    return '收藏中有 $count 件';
  }

  @override
  String catalogAlreadyOwned(int count) {
    return '收藏中已有 $count 件，仍可继续添加。';
  }

  @override
  String get catalogPickFolder => '下一步可选择保存文件夹，默认选择最上面的文件夹。';

  @override
  String catalogDefaultFolder(String folder) {
    return '默认将“$folder”选为保存位置。';
  }

  @override
  String get catalogNoResults => '没有搜索结果';

  @override
  String get catalogTryAnother => '请缩短关键词或选择其他分类。';

  @override
  String get catalogDestinationHeader => '选择周边保存位置';

  @override
  String catalogBatchDestinationHeader(int count) {
    return '选择 $count 件周边的保存位置';
  }

  @override
  String get catalogDestinationHint => '将已有周边保存到文件夹，想买的周边加入愿望清单。';

  @override
  String get catalogDestinationFolder => '保存文件夹';

  @override
  String get catalogChooseFolder => '请选择文件夹';

  @override
  String catalogSavedTo(String folder) {
    return '保存到 $folder';
  }

  @override
  String get catalogViewFolder => '查看文件夹';

  @override
  String catalogSavedGood(String name, String folder) {
    return '已将 $name 添加到 $folder。';
  }

  @override
  String catalogSavedBatch(int count, String folder) {
    return '已将 $count 件周边添加到 $folder。';
  }

  @override
  String get catalogImportFailed => '无法添加数据库周边。';

  @override
  String get catalogNoFolders => '请先创建文件夹再添加周边。';

  @override
  String get catalogDuplicateTitle => '收藏中已有此周边';

  @override
  String get catalogDuplicateConfirm => '部分周边已在收藏中。仍要添加所选周边吗？';

  @override
  String get settingsNickname => '设置昵称';

  @override
  String get settingsUnlink => '解除设备关联';

  @override
  String get settingsUnlinked => '已解除设备关联。本地数据仍保留在此设备上。';

  @override
  String get settingsPalette => '配色';

  @override
  String get settingsTextSize => '字号';

  @override
  String get settingsFont => '字体';

  @override
  String get settingsSmall => '小';

  @override
  String get settingsMedium => '中';

  @override
  String get settingsLarge => '大';

  @override
  String get settingsDefaultFont => 'Pretendard（默认）';

  @override
  String get settingsTerms => '服务条款';

  @override
  String get settingsPrivacy => '隐私政策';

  @override
  String get settingsLicenses => '许可证与版权';

  @override
  String get settingsVersion => '应用版本';

  @override
  String get settingsGoogleLink => '关联 Google 账号';

  @override
  String get settingsGoogleHint => '使用 Google 登录同一账号';

  @override
  String get settingsAdjustPhoto => '调整头像';

  @override
  String get settingsPhotoHint => '拖动照片使其居中，并用滑块调整缩放。';

  @override
  String get settingsZoom => '缩放';

  @override
  String get settingsApply => '应用';

  @override
  String get settingsNicknameLimit => '最多 15 个字符';

  @override
  String get settingsAdminNickname => '管理员昵称为固定值。';

  @override
  String get settingsLicenseIntro => 'Deokive 使用自有代码、Flutter 和其他第三方软件包。';

  @override
  String get settingsLicenseTitle => 'Deokive 许可证说明';

  @override
  String get settingsCopyright => '版权';

  @override
  String get settingsOpenSource => '主要开源组件';

  @override
  String get settingsLicenseHint => '点击下方按钮查看开源许可证全文。';

  @override
  String get settingsLicenseButton => '查看全部开源声明';

  @override
  String get collectionTitle => '收藏';

  @override
  String get collectionFavorites => '收藏夹';

  @override
  String get collectionFavoriteRemove => '取消收藏';

  @override
  String collectionItemCount(int count) {
    return '$count 件';
  }

  @override
  String collectionChildCount(int count) {
    return '$count 个子文件夹';
  }

  @override
  String collectionSelectedCount(int count) {
    return '已选择 $count 项';
  }

  @override
  String collectionItemQuantity(int count) {
    return '数量：$count';
  }

  @override
  String get collectionSearch => '搜索周边';

  @override
  String get collectionSearchAll => '搜索全部周边';

  @override
  String get collectionSearchHint => '按名称、系列或条码搜索';

  @override
  String get collectionSearchEmpty => '没有匹配的周边。';

  @override
  String get collectionSearchInstructions => '输入关键词查找收藏中的周边。';

  @override
  String get collectionNoFolder => '无文件夹';

  @override
  String get collectionAddGoods => '添加周边';

  @override
  String get collectionAddFolder => '创建文件夹';

  @override
  String get collectionAddGroup => '创建分组文件夹';

  @override
  String get collectionSort => '排序';

  @override
  String get collectionGoodsSort => '周边排序';

  @override
  String get collectionCustomSort => '自定义排序';

  @override
  String get collectionSelect => '选择';

  @override
  String get collectionSelectAll => '全选';

  @override
  String get collectionAllSelected => '已全选';

  @override
  String get collectionDeselectAll => '取消选择';

  @override
  String get collectionMove => '移动';

  @override
  String get collectionMoveFolder => '移动到文件夹';

  @override
  String get collectionDestination => '目标文件夹';

  @override
  String get collectionNoDestination => '没有可用的目标文件夹。';

  @override
  String get collectionDeleteFolder => '删除文件夹';

  @override
  String collectionDeleteFolderPrompt(String folder) {
    return '要删除文件夹“$folder”吗？';
  }

  @override
  String get collectionFolderNotEmpty => '请先清空文件夹再删除。';

  @override
  String get collectionCannotNestGroup => '分组文件夹不能嵌套。';

  @override
  String get collectionLoginRequired => '登录后可添加文件夹或周边。';

  @override
  String get collectionEmpty => '暂无周边。';

  @override
  String get collectionGroupEmpty => '暂无周边，点击 + 添加。';

  @override
  String get collectionExportEmpty => '没有可导出的周边。';

  @override
  String get collectionMore => '更多选项';

  @override
  String get collectionEdit => '编辑';

  @override
  String get collectionGroupGoods => '此分组中的周边';

  @override
  String get collectionListView => '列表视图';

  @override
  String get collectionGridView => '网格视图';

  @override
  String get collectionNoDetails => '暂无详情';

  @override
  String get badgeCollectionTitle => '徽章收藏';

  @override
  String get badgeEquippedTitle => '已佩戴徽章';

  @override
  String badgeEquippedCount(int count, int total) {
    return '已佩戴 $count/$total';
  }

  @override
  String badgeEarnedCount(int count, int total) {
    return '已获得 $count/$total';
  }

  @override
  String get badgeCollectionCategory => '收集数量徽章';

  @override
  String get badgeSpendingCategory => '累计消费徽章';

  @override
  String get badgeOrganizingCategory => '整理活动徽章';

  @override
  String badgeEquipLimit(int count) {
    return '最多可佩戴 $count 枚徽章。';
  }

  @override
  String get badgeEquippedStatus => '佩戴中';

  @override
  String get badgeTapToEquip => '点击佩戴';

  @override
  String get badgeLocked => '尚未解锁';

  @override
  String get badgeBackgroundLocked => '所选背景尚未解锁，目前显示已解锁的最高级背景。';

  @override
  String badgeRegisterGoods(int count) {
    return '登记至少 $count 件周边';
  }

  @override
  String badgeSpendAmount(String amount) {
    return '累计记录至少 $amount 的实际消费';
  }

  @override
  String get settingsGoogleUnlink => '取消 Google 账号关联';

  @override
  String get settingsUnlinkAction => '取消关联';

  @override
  String get settingsGoogleLinked => '已关联';

  @override
  String get settingsGoogleLinking => '正在关联…';

  @override
  String get settingsGoogleLinkAction => '关联 Google 账号';

  @override
  String get settingsGoogleSuccess => '已关联 Google 账号。';

  @override
  String get settingsGoogleUnlinked => '已取消 Google 账号关联。';

  @override
  String get settingsGoogleUnlinkHint => '取消关联后，此账号无法使用 Google 登录。仍可使用昵称登录。';

  @override
  String get settingsGoogleLinkedHint => '昵称与 Google 登录使用同一账号，共享个人资料和公告板记录。';

  @override
  String get settingsGoogleLinkSetup => '关联 Google 后，可在其他设备访问同一账号和数据。';

  @override
  String get settingsGoogleLinkError => '无法关联 Google 账号。';

  @override
  String get settingsGoogleLinkCancelled => '已取消关联操作。';

  @override
  String get settingsGoogleLinkTaken => '此 Google 账号已关联其他账号。';

  @override
  String get settingsGoogleLinkLogin => '请先使用昵称登录，再关联 Google。';

  @override
  String get settingsGoogleLinkMissing => '找不到账号信息，请重新登录。';

  @override
  String get goodsUnopened => '未拆封';

  @override
  String get goodsOpened => '已拆封';

  @override
  String get goodsUsed => '二手';

  @override
  String get goodsPreorder => '已预订';

  @override
  String get badgeTitleCount01 => '收藏新手';

  @override
  String get badgeTitleCount02 => '一只手不够';

  @override
  String get badgeTitleCount03 => '两只手也不够';

  @override
  String get badgeTitleCount04 => '桌面征服者';

  @override
  String get badgeTitleCount05 => '展示柜居民';

  @override
  String get badgeTitleCount06 => '房间里的仓库';

  @override
  String get badgeTitleCount07 => '展览主办人';

  @override
  String get badgeTitleCount08 => '博物馆馆长';

  @override
  String get badgeTitleCount09 => '周边收藏大神';

  @override
  String get badgeTitleSpend01 => '钱包初开';

  @override
  String get badgeTitleSpend02 => '小奢侈';

  @override
  String get badgeTitleSpend03 => '私房钱终结者';

  @override
  String get badgeTitleSpend04 => '钱包终结者';

  @override
  String get badgeTitleSpend05 => '荣誉 VIP';

  @override
  String get badgeTitleSpend06 => '薪水小偷';

  @override
  String get badgeTitleSpend07 => '账户清零俱乐部';

  @override
  String get badgeTitleSpend08 => '周边大股东';

  @override
  String get badgeTitleSpend09 => '买房基金没了';

  @override
  String get badgeTitleOrg01 => '初次记录';

  @override
  String get badgeDescriptionOrg01 => '为至少 1 件周边填写详细信息';

  @override
  String get badgeTitleOrg02 => '文件夹整理入门';

  @override
  String get badgeDescriptionOrg02 => '创建至少 1 个文件夹';

  @override
  String get badgeTitleOrg03 => '分类达人';

  @override
  String get badgeDescriptionOrg03 => '为至少 10 件周边分类';

  @override
  String get badgeTitleOrg04 => '信息分析师';

  @override
  String get badgeDescriptionOrg04 => '为至少 10 件周边记录官方价格';

  @override
  String get badgeTitleOrg05 => '基本信息齐全';

  @override
  String get badgeDescriptionOrg05 => '完善至少 20 件周边的基本信息';

  @override
  String get badgeTitleOrg06 => '数量管理专家';

  @override
  String get badgeDescriptionOrg06 => '记录至少 1 款数量达 3 件的周边';

  @override
  String get badgeTitleOrg07 => '整理百科全书';

  @override
  String get badgeDescriptionOrg07 => '管理至少 5 个文件夹';

  @override
  String get badgeTitleOrg08 => '未拆封守护者';

  @override
  String get badgeDescriptionOrg08 => '记录至少 10 件未拆封周边';

  @override
  String get badgeTitleOrg09 => '整理大师';

  @override
  String get badgeDescriptionOrg09 => '获得至少 5 枚整理徽章';

  @override
  String get officialXAccounts => '官方 X 账号';

  @override
  String get officialXPost => '官方 X 帖子';

  @override
  String officialXSource(String account) {
    return '来源：$account';
  }

  @override
  String get officialXLoading => '正在加载帖子…';

  @override
  String get officialXUnavailable => '无法加载这条 X 帖子。';

  @override
  String get officialXTranslation => '自动翻译';

  @override
  String get badgeEmptySlot => '空槽';

  @override
  String get badgeChooseOwned => '选择要装备的徽章';

  @override
  String get badgeNoAvailable => '没有可以装备的已获得徽章。';

  @override
  String get badgeRemove => '卸下徽章';

  @override
  String get badgeShowcaseBackground => '徽章展示背景';

  @override
  String get badgeBackgroundOff => '关闭';

  @override
  String get badgeBackgroundLinen => '亚麻';

  @override
  String get badgeBackgroundCloud => '云朵';

  @override
  String get badgeBackgroundPetal => '花瓣';

  @override
  String get badgeBackgroundWave => '波浪';

  @override
  String get badgeBackgroundStars => '星光';

  @override
  String get badgeBackgroundHint => '每五级解锁一个新的徽章展示背景。';

  @override
  String get deviceSignIn => '在此设备上以访客身份开始';

  @override
  String get home => '首页';

  @override
  String get board => '论坛';

  @override
  String get folders => '文件夹';

  @override
  String get calendar => '日历';

  @override
  String get settings => '设置';

  @override
  String get homeSectionNotice => '公告';

  @override
  String get homeSectionGoodsNews => '周边消息';

  @override
  String get homeSectionEvent => '活动';

  @override
  String get boardSectionFreeTalk => '自由交流';

  @override
  String get boardSectionTrade => '交易';

  @override
  String get boardSectionEventSchedule => '活动日程';

  @override
  String get boardNewPost => '发布';

  @override
  String get boardEmptyState => '暂无帖子。';

  @override
  String get boardComingSoon => '论坛功能即将上线。';

  @override
  String get languageLabel => '语言';

  @override
  String get languageHelp => '请选择应用显示语言。';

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
  String get guest => '访客';

  @override
  String get loginRequiredAccountId => '需要登录';

  @override
  String get authGuest => '访客';

  @override
  String get authLocal => '普通账号';

  @override
  String get authGoogle => 'Google账号';

  @override
  String get defaultFolderName => '默认文件夹';

  @override
  String get wishlistFolderName => '心愿单';

  @override
  String get sortByName => '按名称';

  @override
  String get sortByGoodsCount => '商品最多';

  @override
  String get sortByPriceLow => '价格从低到高';

  @override
  String get sortByPriceHigh => '价格从高到低';

  @override
  String get sortBySeries => '按系列';

  @override
  String get sortByCharacter => '按角色';

  @override
  String get sortByCategory => '按分类';

  @override
  String get sortByNewestPurchase => '最近购买';

  @override
  String get sortByOldestPurchase => '最早购买';

  @override
  String get sortByNewestRelease => '最新发售';

  @override
  String get sortByOldestRelease => '最早发售';

  @override
  String get sortByQuantity => '数量最多';

  @override
  String get sortByFavorites => '收藏优先';

  @override
  String get purchaseStateWished => '心愿';

  @override
  String get purchaseStateOrdered => '已订购';

  @override
  String get purchaseStateArrived => '已到货';

  @override
  String get purchaseStateOwned => '已拥有';

  @override
  String get markAsPurchased => '标记为已购买';

  @override
  String get moveToOwnedFolder => '移到已拥有文件夹';

  @override
  String get addToWishlist => '加入心愿单';

  @override
  String get currencyKrw => '韩元 (KRW)';

  @override
  String get currencyUsd => '美元 (USD)';

  @override
  String get currencyJpy => '日元 (JPY)';

  @override
  String get currencyEur => '欧元 (EUR)';

  @override
  String get currencyCny => '人民币 (CNY)';

  @override
  String get tapToChangeCurrency => '点击切换货币';

  @override
  String get categoryFigure => '手办';

  @override
  String get categoryPlush => '毛绒玩具';

  @override
  String get categoryPoster => '海报';

  @override
  String get categoryCard => '卡片';

  @override
  String get categoryBadge => '徽章';

  @override
  String get categoryKeyring => '钥匙扣';

  @override
  String get categorySticker => '贴纸';

  @override
  String get categoryStandee => '立牌';

  @override
  String get categoryPhotoCard => '小卡';

  @override
  String get categoryArtBook => '画集';

  @override
  String get categoryClothing => '服装';

  @override
  String get categoryAccessory => '饰品';

  @override
  String get categoryOther => '其他';

  @override
  String get totalGoodsCount => '全部商品';

  @override
  String get totalSpending => '购买花费';

  @override
  String get exportCsv => '导出CSV';

  @override
  String get csvExportedMessage => '商品列表已保存为CSV。';

  @override
  String get csvExportFailed => 'CSV导出失败。';

  @override
  String get characterChartTitle => '按角色的商品数';

  @override
  String get categoryChartTitle => '按分类的商品数';

  @override
  String get noChartData => '暂无数据可显示。';

  @override
  String get autocompleteHint => '搜索已有项或新建输入';

  @override
  String get addNewValue => '新建';

  @override
  String get releaseDateLabel => '发售日';

  @override
  String get characterNameLabel => '角色';

  @override
  String get selectDate => '选择日期';

  @override
  String get backupStatusLoggedOut => '登录后可查看备份状态。';

  @override
  String get backupStatusGoogle => '可使用个人Google Drive备份。';

  @override
  String get backupStatusLocal => '普通账号的云备份将于稍后支持。';

  @override
  String get googleUnsupported => '当前平台不支持Google登录。';

  @override
  String get googleNotConfigured => 'Google登录设置尚未完成。';

  @override
  String get googleConfigError =>
      'Google登录设置未完成或认证失败。请检查Android包名与SHA-1、iOS的Client ID与URL Scheme。';

  @override
  String get googleInitializing => '正在初始化Google登录。';

  @override
  String get googleBackupEnabled => '使用Google账号登录后即可加载资料并准备Google Drive备份。';

  @override
  String get googleAccountIdLocked => 'Google登录账号无法修改ID。';

  @override
  String get accountIdHelp => '仅可使用字母和数字。';

  @override
  String get tagHelp => '仅可使用字母和数字,不支持空格。';

  @override
  String get profileSaveError => '无法保存资料。请检查标签和ID格式。';

  @override
  String get todayRecommendation => '今日推荐';

  @override
  String get close => '关闭';

  @override
  String get cameraCapture => '用相机拍照';

  @override
  String get chooseFromLibrary => '从相册选择';

  @override
  String get editProfile => '编辑资料';

  @override
  String get displayName => '昵称';

  @override
  String get accountId => '账号ID';

  @override
  String get tag => '标签';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get login => '登录';

  @override
  String get loginWithGoogle => '使用Google登录';

  @override
  String get signOut => '退出登录';

  @override
  String get theme => '主题';

  @override
  String get darkMode => '深色模式';

  @override
  String get pushEnabled => '接收通知';

  @override
  String get support => '联系支持';

  @override
  String get homeSectionBanner => '推荐';

  @override
  String get homeSectionNews => '动态';

  @override
  String get homeBadgeShowcase => '徽章展柜';

  @override
  String get noEquippedBadges => '尚未装备任何徽章。';

  @override
  String get folderCountLabel => '文件夹';

  @override
  String get goodsCountLabel => '商品';

  @override
  String get badgeCountLabel => '徽章';

  @override
  String get inquiryCategoryGeneral => '一般咨询';

  @override
  String get inquiryCategoryBug => 'Bug反馈';

  @override
  String get inquiryCategoryAccount => '账号咨询';

  @override
  String get inquiryCategoryPayment => '支付咨询';

  @override
  String get inquiryCategoryFeature => '功能建议';

  @override
  String get inquiryCategoryLabel => '咨询分类';

  @override
  String get inquiryTitleLabel => '标题';

  @override
  String get inquiryTitleRequired => '请输入标题。';

  @override
  String get inquiryContentLabel => '咨询内容';

  @override
  String get inquiryContentRequired => '请输入咨询内容。';

  @override
  String get supportFormHeader => '撰写咨询邮件';

  @override
  String get supportFormDescription => '撰写内容后,会打开发送至deokivecs@gmail.com的邮件草稿。';

  @override
  String get openMailComposer => '打开邮件草稿';

  @override
  String get mailLaunchFailed => '无法打开邮件应用,请检查应用设置。';

  @override
  String get mailComposeOpened => '邮件草稿已打开,发送即可提交咨询。';

  @override
  String get myInquiries => '我的咨询';

  @override
  String get noInquiries => '暂无提交的咨询。';

  @override
  String get inquiryAnswered => '已回复';

  @override
  String get inquiryPending => '等待回复';

  @override
  String get inquiryDetailTitle => '咨询详情';

  @override
  String get adminAnswer => '管理员回复';

  @override
  String get noAnswerYet => '尚未收到回复。';

  @override
  String get newsDetailTitle => '动态详情';

  @override
  String get noNewsPosts => '暂无已发布的内容。';

  @override
  String get authLoginTab => '登录';

  @override
  String get authSignupTab => '注册';

  @override
  String get authNicknameLabel => '昵称';

  @override
  String get authPasswordLabel => '密码';

  @override
  String get authPasswordConfirmLabel => '确认密码';

  @override
  String get authKeepSignedIn => '保持登录';

  @override
  String get authForgotPassword => '忘记密码';

  @override
  String get authForgotPasswordEnterId => '已注册的账号ID';

  @override
  String get authCompleteSignup => '完成注册';

  @override
  String get authMsgIdPasswordRequired => '请输入账号ID和密码。';

  @override
  String get authMsgIdInvalidChars => '账号ID只能使用字母和数字。';

  @override
  String get authMsgNicknameRequired => '请输入昵称。';

  @override
  String get authMsgPasswordMismatch => '确认密码不一致。';

  @override
  String get authMsgPasswordTooShort => '密码必须至少6个字符。';

  @override
  String get authMsgIdTaken => '该账号ID已被使用。';

  @override
  String get authMsgLoginFailed => '账号信息不正确。';

  @override
  String get authMsgIdEmptyOnReset => '请输入账号ID。';

  @override
  String authMsgResetSent(String id) {
    return '$id 账号的密码找回功能稍后开放。';
  }

  @override
  String authSignupNoticeTagPrefix(String tag) {
    return '首个标签为 $tag。';
  }

  @override
  String get authSignupNoticeTagBody =>
      '注册顺序会在 @deokive 后追加编号,稍后可在设置中修改。标签只能使用字母和数字。';

  @override
  String get authSignupNoticeBackup =>
      '普通注册信息保存在本地数据库。普通账号的云备份有限制,Google Drive备份计划用于Google登录账号。';

  @override
  String get raidTab => '巡游';

  @override
  String get mapTab => '地图';

  @override
  String get editAccountTag => '编辑账户标签';

  @override
  String get invalidAccountTag =>
      '请输入 2–20 个英文字母、数字或下划线。admin 和带数字的 Deokive 标签为保留标签。';

  @override
  String get accountTagTaken => '该标签已被使用。';

  @override
  String get accountTagUnavailable => '无法获取账户标签。';

  @override
  String get retry => '重试';

  @override
  String get confirm => '确定';

  @override
  String get continueAction => '继续';

  @override
  String get calendarCreate => '新建日程';

  @override
  String get calendarEdit => '编辑日程';

  @override
  String get calendarEventName => '日程名称';

  @override
  String get calendarStart => '开始';

  @override
  String get calendarEnd => '结束';

  @override
  String get chooseColor => '选择颜色';

  @override
  String get memo => '备注';

  @override
  String get calendarNameRequired => '请输入日程名称。';

  @override
  String get calendarEndAfterStart => '结束时间必须晚于开始时间。';

  @override
  String get calendarLoginRequired => '登录后才能添加日程。';

  @override
  String get calendarEmpty => '暂无日程。';

  @override
  String get calendarDelete => '删除日程';

  @override
  String get calendarDeletePrompt => '删除此日程吗？删除后无法恢复。';

  @override
  String get deleteAction => '删除';

  @override
  String get avatarTitle => '自定义头像';

  @override
  String get avatarBackground => '背景';

  @override
  String get avatarBody => '身体';

  @override
  String get avatarHair => '发型';

  @override
  String get avatarOutfit => '服装';

  @override
  String get avatarAccessory => '配饰';

  @override
  String get avatarSkinTone => '肤色';

  @override
  String get avatarHairColor => '发色';

  @override
  String get avatarUnset => '未设置';

  @override
  String get avatarMasculine => '男性';

  @override
  String get avatarFeminine => '女性';

  @override
  String get avatarBob => '蘑菇短发';

  @override
  String get avatarAntlers => '驯鹿发箍';

  @override
  String get avatarNose => '驯鹿鼻子';

  @override
  String get avatarBag => '包';

  @override
  String get avatarRibbon => '红丝带';

  @override
  String get colorBasic => '默认';

  @override
  String get colorLight => '浅色';

  @override
  String get colorPeach => '杏色';

  @override
  String get colorTan => '小麦色';

  @override
  String get colorBrown => '棕色';

  @override
  String get colorBlue => '蓝色';

  @override
  String get colorPurple => '紫色';

  @override
  String get colorPink => '粉色';

  @override
  String get colorBlack => '黑色';

  @override
  String get colorCamel => '驼色';

  @override
  String get colorMint => '薄荷色';

  @override
  String get deviceBackupTitle => '备份和设备迁移';

  @override
  String get deviceBackupDescription =>
      '无需登录即可迁移商品、文件夹、照片、个人日程和支出记录。在接收设备上以设备模式启动，再在此页面选择备份文件，即可同时恢复昵称和个人资料样式。请妥善保管备份文件。';

  @override
  String get deviceBackupSave => '保存备份文件';

  @override
  String get deviceBackupShare => '发送至另一台设备';

  @override
  String get deviceBackupRestore => '从备份恢复';

  @override
  String get deviceBackupReplace =>
      '此操作会替换当前设备上的记录及设备模式下可恢复的个人资料。若要保留现有数据，请先保存一份备份。';

  @override
  String get deviceBackupFileSaved => '已保存备份文件。';

  @override
  String get deviceBackupInvalidFile => '请选择有效的 Deokive 备份文件。';

  @override
  String get deviceBackupError => '备份操作未完成。请检查文件和可用空间。如需恢复旧在线备份，请检查网络连接。';

  @override
  String get deviceBackupRecoverLegacy => '恢复旧在线备份';

  @override
  String get cloudBackup => '账户备份';

  @override
  String get cloudKakao => '使用 Kakao 继续';

  @override
  String get cloudGoogle => '使用 Google 继续';

  @override
  String get cloudCreateProfile => '创建 Deokive 个人资料';

  @override
  String get cloudNickname => 'Deokive 昵称';

  @override
  String get cloudNicknameHelp => '请使用韩文、英文字母、数字或下划线。';

  @override
  String get cloudSaveProfile => '保存个人资料';

  @override
  String get cloudUpload => '将此设备的数据保存到云端';

  @override
  String get cloudDownload => '从云端恢复到此设备';

  @override
  String get cloudSignOut => '退出云端账户';

  @override
  String get cloudNeedsHttps => '请通过 HTTPS 打开网页应用以登录账户。';

  @override
  String get cloudIntro => '周边、文件夹、照片、个人日程和支出记录会自动保存到你的账户。';

  @override
  String get cloudQuotaTitle => '已达到免费存储上限';

  @override
  String get cloudQuotaBody => '无法保存账户个人资料。设备记录和备份文件仍可使用。';

  @override
  String get cloudConflictTitle => '其他设备更新了备份';

  @override
  String get cloudConflictBody => '备份已在其他设备上更改。请在设置的账户菜单中检查。';

  @override
  String get cloudConnectionError => '无法连接云端';

  @override
  String get cloudConnectionHelp => '请检查项目设置与网络连接。';

  @override
  String get cloudActionError => '无法完成操作';

  @override
  String get cloudActionHelp => '请检查登录状态与网络连接。';

  @override
  String get cloudGoogleUnavailable => '暂不支持';

  @override
  String get cloudGoogleAlternative => '你可以使用 Kakao 登录。';

  @override
  String get cloudSavePrompt => '保存到云端吗？';

  @override
  String get cloudFirstSave => '将此设备的周边、文件夹、个人日程与支出记录保存到账户。';

  @override
  String get cloudReplaceBackup => '使用此设备的数据替换账户之前的备份。';

  @override
  String get cloudSaved => '已保存到云端。';

  @override
  String get cloudNoBackup => '没有找到备份';

  @override
  String get cloudNoBackupHelp => '请先从其他设备保存到云端。';

  @override
  String get cloudRestorePrompt => '恢复云端备份吗？';

  @override
  String get cloudReplaceDevice => '用账户备份替换此设备的周边、文件夹、个人日程与支出记录。';

  @override
  String get cloudRestored => '已将备份恢复到此设备。';

  @override
  String get deletePostTitle => '删除帖子';

  @override
  String deleteSelectedPosts(int count) {
    return '删除选中的 $count 篇帖子吗？此操作无法撤销。';
  }

  @override
  String deletePostNamed(String title) {
    return '删除“$title”吗？此操作无法撤销。';
  }

  @override
  String get deletePostPrompt => '删除这篇帖子吗？';

  @override
  String get deleteTradeTitle => '删除交易帖子';

  @override
  String get deleteTradePrompt => '删除这篇交易帖子吗？';

  @override
  String get catalogAddConfirm => '将此周边加入收藏吗？';

  @override
  String get moveToFolderPrompt => '要移动到哪个文件夹？';

  @override
  String get deleteGoodsTitle => '删除周边';

  @override
  String deleteGoodsPrompt(int count) {
    return '删除 $count 件周边吗？';
  }

  @override
  String get unlinkDeviceTitle => '解除设备资料关联';

  @override
  String get unlinkDevicePrompt => '解除此设备的昵称关联吗？设备中的周边数据会保留。';

  @override
  String get newCommentNotice => '新评论';

  @override
  String get informationTab => '资讯';

  @override
  String get informationBoard => '资讯列表';

  @override
  String get informationArchive => '资讯收藏';

  @override
  String get informationAllGenres => '全部';

  @override
  String get informationChiikawa => '吉伊卡哇';

  @override
  String get informationPokemon => '宝可梦';

  @override
  String get informationFigures => '手办';

  @override
  String get informationLottery => '抽赏';

  @override
  String get informationOther => '其他';

  @override
  String get informationEmpty => '暂无资讯。';

  @override
  String get informationArchiveEmpty => '暂无收藏资讯。';

  @override
  String get informationLike => '点赞';

  @override
  String get informationUnlike => '取消点赞';

  @override
  String get informationViews => '浏览量';

  @override
  String get informationSave => '收藏资讯';

  @override
  String get informationUnsave => '取消收藏';

  @override
  String get informationSource => '来源';

  @override
  String get ledgerTab => '账本';

  @override
  String get ledgerMonthlyTotal => '本月支出';

  @override
  String get ledgerEmpty => '本月暂无支出记录。';

  @override
  String get ledgerAdd => '添加支出';

  @override
  String get ledgerEdit => '编辑支出';

  @override
  String get ledgerTitle => '支出项目';

  @override
  String get ledgerAmount => '金额';

  @override
  String get ledgerCurrency => '币种';

  @override
  String get ledgerDate => '支出日期';

  @override
  String get ledgerInvalidAmount => '请输入该币种的有效金额。';

  @override
  String get ledgerTitleRequired => '请输入支出项目。';

  @override
  String get ledgerGoods => '周边购买';

  @override
  String get ledgerManual => '手动记录';

  @override
  String get ledgerUndated => '未填写购买日期';

  @override
  String get ledgerDeletePrompt => '删除此支出吗？';

  @override
  String get homeBrand => 'Duckchive';

  @override
  String get homeCollected => '收藏周边总数';

  @override
  String get homeFolderCount => '文件夹总数';

  @override
  String get homeBadgeCount => '徽章总数';

  @override
  String get homeCollectorTitle => '新手收藏家';

  @override
  String get homeDisplayCase => '我的周边展示柜';

  @override
  String get homeDecorate => '布置展示柜';

  @override
  String get homeShowcaseDone => '完成';

  @override
  String get homeShowcaseHint => '点击更换，长按拖动可排序。';

  @override
  String get homeChooseGood => '选择周边';

  @override
  String get homeGoodSearch => '搜索我的周边';

  @override
  String get homeEmptySlot => '空展位';

  @override
  String get homeUnslot => '移出展示柜';

  @override
  String get homeNoGoods => '暂无可展示的周边。';

  @override
  String get homeCustomizeProfile => '装饰个人资料';

  @override
  String get homeProfileSkin => '个人资料背景';

  @override
  String get homeAvatarFrame => '头像边框';

  @override
  String get homeCosmeticDefault => '默认';

  @override
  String get homeCosmeticRipple => '涟漪';

  @override
  String get homeCosmeticAurora => '极光';

  @override
  String get homeCosmeticHalo => '光环';

  @override
  String get homeCosmeticDoubleRing => '双环';

  @override
  String get homeCosmeticApplied => '已应用';

  @override
  String get homeCosmeticOwned => '已解锁';

  @override
  String get homeShareProfile => '分享个人资料卡';

  @override
  String get homeShareImage => '分享图片';

  @override
  String get homeShareError => '无法创建或分享个人资料图片。';

  @override
  String get homeCatalog => '周边数据库';

  @override
  String get homeOpenCatalog => '打开数据库';

  @override
  String get homeCatalogHint => '搜索并添加到收藏或愿望清单';

  @override
  String get homeOpenStats => '查看收藏统计';

  @override
  String get informationNoticeCategory => '公告';

  @override
  String get informationSearchHint => '搜索帖子';

  @override
  String get informationSort => '排序';

  @override
  String get informationNewest => '最新优先';

  @override
  String get informationOldest => '最早优先';

  @override
  String get informationWriteNotice => '发布公告';

  @override
  String get informationEditNotice => '编辑公告';

  @override
  String get informationPublish => '发布';

  @override
  String get informationNoticeTitle => '标题';

  @override
  String get informationNoticeBody => '正文';

  @override
  String get informationAttachPhoto => '添加照片';

  @override
  String get informationImageTooLarge => '请选择小于 2 MB 的照片。';

  @override
  String get informationImageError => '无法打开照片。';

  @override
  String get informationNoticeRequired => '请输入标题和正文。';

  @override
  String get informationPublishError => '无法发布公告，请检查管理员账号和服务器连接。';

  @override
  String get folderPurchaseCost => '购买费用';

  @override
  String get folderPurchaseEmpty => '本月没有购买记录。';

  @override
  String get folderPurchaseUndated => '购买日期未填写';

  @override
  String get cloudAccountTitle => '账号';

  @override
  String get cloudSyncSaving => '正在保存账户个人资料…';

  @override
  String get cloudSyncReady => '个人资料会自动同步到账号，记录保存在当前设备。';

  @override
  String get cloudSyncPending => '无法同步账户个人资料。设备记录仍可使用。';

  @override
  String get cloudReload => '重新加载已保存的记录';

  @override
  String get cloudReloadWarning => '要放弃未保存的更改并从服务器重新加载记录吗？';

  @override
  String get catalogCollectionDestination => '我的周边';

  @override
  String get catalogAddToChosenFolder => '添加到所选文件夹';

  @override
  String catalogDestinationBatchAction(String label, int count) {
    return '$label（$count件）';
  }

  @override
  String get catalogOriginalName => '原商品名（机器翻译）';

  @override
  String get catalogReferenceImage => '系列参考图片';

  @override
  String get catalogProductPhotoPending => '单品图片待确认';

  @override
  String get folderIconStorage => '收纳';

  @override
  String get folderIconGoods => '周边';

  @override
  String get folderIconMood => '氛围';

  @override
  String get folderIconAlbum => '相册';

  @override
  String get folderIconStatus => '状态';

  @override
  String get folderIconSchedule => '日程';

  @override
  String get folderIconPlaces => '地点';

  @override
  String get folderIconInterests => '兴趣';

  @override
  String get folderIconCharacters => '角色';

  @override
  String get folderColorRose => '玫瑰色 / 红色 / 粉色';

  @override
  String get folderColorPeach => '蜜桃色 / 橙色 / 黄色';

  @override
  String get folderColorSand => '沙色 / 暖中性色';

  @override
  String get folderColorOlive => '橄榄色 / 绿色';

  @override
  String get folderColorMint => '薄荷色 / 蓝绿色 / 青色';

  @override
  String get folderColorSky => '天蓝色 / 蓝色';

  @override
  String get folderColorIndigo => '靛蓝色 / 紫罗兰色 / 紫色';

  @override
  String get folderColorNeutral => '中性色';

  @override
  String get catalogPickerTitle => '搜索周边数据库';

  @override
  String get catalogNameInput => '周边名称 *';

  @override
  String get catalogNameHint => '输入名称或在公开数据库中搜索';

  @override
  String get catalogNameRequired => '请输入周边名称。';

  @override
  String get catalogPickerSearch => '按名称、角色、作品或店铺搜索';

  @override
  String get catalogPickerPrompt => '可按已有周边的名称或角色搜索。';

  @override
  String get catalogPickerEmpty => '没有搜索结果。你可以手动输入名称。';

  @override
  String catalogPickerCount(int count) {
    return '$count 条搜索结果';
  }

  @override
  String catalogPickerOwned(int count) {
    return '已拥有 $count 件';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get goodsDetailTitle => '周边详情';

  @override
  String get goodsNameLabel => '名称';

  @override
  String get goodsSeriesLabel => '系列';

  @override
  String get goodsCategoryLabel => '分类';

  @override
  String get goodsStatusLabel => '状态';

  @override
  String get goodsQuantityLabel => '数量';

  @override
  String get goodsListPrice => '原价';

  @override
  String get goodsPaidPrice => '购买价格';

  @override
  String get goodsPriceCompare => '价格对比';

  @override
  String get goodsPurchaseDateLabel => '购买日期';

  @override
  String get goodsMaker => '制造商';

  @override
  String get goodsMemo => '备注';

  @override
  String get goodsAtListPrice => '按原价购买';

  @override
  String goodsPriceSaved(String amount, String rate) {
    return '节省 $amount（$rate%）';
  }

  @override
  String goodsPriceOver(String amount, String rate) {
    return '高于原价 $amount（$rate%）';
  }

  @override
  String goodsConvertedListPrice(String amount) {
    return '（原价换算：$amount）';
  }

  @override
  String get goodsMovedToFolder => '已移入收藏文件夹。';

  @override
  String get goodsImported => '从数据库添加';

  @override
  String goodsImportedSource(String source) {
    return '来源：$source';
  }

  @override
  String get settingsTermsBody =>
      'Deokive 服务条款（摘要）\n\n1. 服务目的\nDeokive 是用于记录和整理周边收藏的个人档案服务。\n\n2. 账号与责任\n用户应自行管理昵称、设备信息等关联资料，并对因疏忽造成的问题负责。\n\n3. 内容\n用户对其撰写或上传的帖子、评论和图片负责。Deokive 仅在提供服务所需的范围内处理这些数据。\n\n4. 禁止行为\n禁止侵犯他人权利、发布非法内容或干扰服务运营。\n\n5. 条款变更\n条款变更将通过公告或更新通知。';

  @override
  String get settingsPrivacyBody =>
      'Deokive 隐私政策（摘要）\n\n1. 收集的信息\n• 设备与个人资料：设备标识符、昵称、可选头像\n• 个人档案：用户输入的周边和文件夹信息、私人日程、备注和图片\n• 共享数据：公告板帖子、评论、点赞、浏览记录、管理员公告和信息帖、共享日程\n• 可选信息：关联 Google 账号时，由 Google 提供的部分基本个人资料\n\n2. 使用目的\n• 提供网页应用功能，并维护各设备的本地档案\n• 同步公告板、共享日程和公告\n• 管理服务、回复咨询及处理基本错误\n\n3. 存储位置\n• 收藏、文件夹和私人日程等大多数个人数据保存在当前设备的浏览器本地存储中。\n• 帖子、评论、点赞、浏览记录、昵称、设备标识符、管理员帖和共享日程等共享数据可能保存在服务器上。\n• 目前不提供自动云端备份。\n\n4. 向第三方提供\n除法律要求外，我们不会出售用户数据或自行向第三方提供。\n\n5. 用户权利\n• 用户可自行更改昵称、解除设备关联或删除浏览器本地数据。\n• 删除浏览器数据或更换设备后，仅保存在本地的数据可能无法恢复。\n\n6. 离线使用\n• 部分页面和个人数据可通过设备缓存离线访问。\n• 离线更改可能无法立即反映在需要连接服务器的功能中。\n\n联系我们：deokivecs@gmail.com\n\n分享心愿单会将商品名称、图库路径及可选的照片缩略图临时存入 Supabase。持有链接的人均可查看，直到停止分享或到期（最长24小时）。';

  @override
  String get settingsNotice => '说明';

  @override
  String get paletteZeroTwo => '零二粉';

  @override
  String get palettePikachu => '皮卡丘黄';

  @override
  String get paletteMidoriya => '绿谷绿';

  @override
  String get paletteMiku => '初音薄荷绿';

  @override
  String get paletteHoshino => '星野紫';

  @override
  String get paletteKillua => '奇犽白';

  @override
  String get paletteHachiware => '小八猫蓝';

  @override
  String get paletteKotori => '小鸟米色';

  @override
  String get collectionManualHint => '长按项目可移动位置。';

  @override
  String get collectionNameRequired => '请输入文件夹名称。';

  @override
  String get collectionReservedName => '请选择愿望清单、收藏夹以外的名称。';

  @override
  String get collectionEditFolder => '编辑周边文件夹';

  @override
  String get collectionEditGroup => '编辑分组文件夹';

  @override
  String get collectionCreateFolder => '创建周边文件夹';

  @override
  String get collectionCreateGroup => '创建分组文件夹';

  @override
  String get collectionNewFolder => '新建周边文件夹';

  @override
  String get collectionNewGroup => '新建分组文件夹';

  @override
  String get collectionFolderName => '文件夹名称';

  @override
  String get collectionGroupName => '分组名称';

  @override
  String get collectionCreate => '创建';

  @override
  String get collectionIcon => '图标';

  @override
  String get collectionColor => '颜色';

  @override
  String get collectionFolderPreview => '周边文件夹预览';

  @override
  String get collectionGroupPreview => '分组文件夹预览';

  @override
  String get catalogSearch => '搜索名称、作品、角色或条码';

  @override
  String get catalogClearSearch => '清除搜索';

  @override
  String get wishShare => '分享心愿单';

  @override
  String get wishInfo => '获得链接或二维码的任何人都能看到所选商品名称和图片。后续修改不会同步。';

  @override
  String get wishDuration => '分享时长';

  @override
  String wishHours(Object hours) {
    return '$hours小时';
  }

  @override
  String get wishPhotos => '包含自己上传的照片';

  @override
  String get wishPhotoNote => '仅分享每件商品首张照片的缩略图。';

  @override
  String wishPreview(Object count) {
    return '分享商品（$count件）';
  }

  @override
  String get wishPublish => '创建分享链接';

  @override
  String wishUntil(Object time) {
    return '可查看至 $time';
  }

  @override
  String get wishStop => '停止分享';

  @override
  String get wishCopy => '复制链接';

  @override
  String get wishCopied => '链接已复制。';

  @override
  String get wishSend => '分享链接';

  @override
  String get wishClosed => '分享已结束或链接无效。';

  @override
  String get wishUnavailable => '暂未连接临时分享服务器。';

  @override
  String get wishError => '无法连接分享服务，请稍后重试。';

  @override
  String get wishLimit => '最多分享500件。请减少商品或关闭上传照片。';

  @override
  String get wishEmpty => '请先添加心愿商品。';

  @override
  String get wishHint => '通过链接或二维码临时分享';

  @override
  String get wishSaveWarning => '停止分享不会删除已保存的图片或截图。';

  @override
  String get catalogAll => '全部';

  @override
  String catalogCategoryIncluded(Object category) {
    return '包含$category';
  }

  @override
  String catalogCategoryExcluded(Object category) {
    return '排除$category';
  }

  @override
  String get catalogMultiSelect => '多选';

  @override
  String catalogSelected(int count) {
    return '已选择 $count 项';
  }

  @override
  String get catalogCancelSelection => '取消选择';

  @override
  String catalogAddSelected(int count) {
    return '添加已选的 $count 件';
  }

  @override
  String get catalogAdd => '添加';

  @override
  String get catalogAdding => '正在添加…';

  @override
  String get catalogAddOwned => '添加到收藏';

  @override
  String catalogOwnedCount(int count) {
    return '收藏中有 $count 件';
  }

  @override
  String catalogAlreadyOwned(int count) {
    return '收藏中已有 $count 件，仍可继续添加。';
  }

  @override
  String get catalogPickFolder => '下一步可选择保存文件夹，默认选择最上面的文件夹。';

  @override
  String catalogDefaultFolder(String folder) {
    return '默认将“$folder”选为保存位置。';
  }

  @override
  String get catalogNoResults => '没有搜索结果';

  @override
  String get catalogTryAnother => '请缩短关键词或选择其他分类。';

  @override
  String get catalogDestinationHeader => '选择周边保存位置';

  @override
  String catalogBatchDestinationHeader(int count) {
    return '选择 $count 件周边的保存位置';
  }

  @override
  String get catalogDestinationHint => '将已有周边保存到文件夹，想买的周边加入愿望清单。';

  @override
  String get catalogDestinationFolder => '保存文件夹';

  @override
  String get catalogChooseFolder => '请选择文件夹';

  @override
  String catalogSavedTo(String folder) {
    return '保存到 $folder';
  }

  @override
  String get catalogViewFolder => '查看文件夹';

  @override
  String catalogSavedGood(String name, String folder) {
    return '已将 $name 添加到 $folder。';
  }

  @override
  String catalogSavedBatch(int count, String folder) {
    return '已将 $count 件周边添加到 $folder。';
  }

  @override
  String get catalogImportFailed => '无法添加数据库周边。';

  @override
  String get catalogNoFolders => '请先创建文件夹再添加周边。';

  @override
  String get catalogDuplicateTitle => '收藏中已有此周边';

  @override
  String get catalogDuplicateConfirm => '部分周边已在收藏中。仍要添加所选周边吗？';

  @override
  String get settingsNickname => '设置昵称';

  @override
  String get settingsUnlink => '解除设备关联';

  @override
  String get settingsUnlinked => '已解除设备关联。本地数据仍保留在此设备上。';

  @override
  String get settingsPalette => '配色';

  @override
  String get settingsTextSize => '字号';

  @override
  String get settingsFont => '字体';

  @override
  String get settingsSmall => '小';

  @override
  String get settingsMedium => '中';

  @override
  String get settingsLarge => '大';

  @override
  String get settingsDefaultFont => 'Pretendard（默认）';

  @override
  String get settingsTerms => '服务条款';

  @override
  String get settingsPrivacy => '隐私政策';

  @override
  String get settingsLicenses => '许可证与版权';

  @override
  String get settingsVersion => '应用版本';

  @override
  String get settingsGoogleLink => '关联 Google 账号';

  @override
  String get settingsGoogleHint => '使用 Google 登录同一账号';

  @override
  String get settingsAdjustPhoto => '调整头像';

  @override
  String get settingsPhotoHint => '拖动照片使其居中，并用滑块调整缩放。';

  @override
  String get settingsZoom => '缩放';

  @override
  String get settingsApply => '应用';

  @override
  String get settingsNicknameLimit => '最多 15 个字符';

  @override
  String get settingsAdminNickname => '管理员昵称为固定值。';

  @override
  String get settingsLicenseIntro => 'Deokive 使用自有代码、Flutter 和其他第三方软件包。';

  @override
  String get settingsLicenseTitle => 'Deokive 许可证说明';

  @override
  String get settingsCopyright => '版权';

  @override
  String get settingsOpenSource => '主要开源组件';

  @override
  String get settingsLicenseHint => '点击下方按钮查看开源许可证全文。';

  @override
  String get settingsLicenseButton => '查看全部开源声明';

  @override
  String get collectionTitle => '收藏';

  @override
  String get collectionFavorites => '收藏夹';

  @override
  String get collectionFavoriteRemove => '取消收藏';

  @override
  String collectionItemCount(int count) {
    return '$count 件';
  }

  @override
  String collectionChildCount(int count) {
    return '$count 个子文件夹';
  }

  @override
  String collectionSelectedCount(int count) {
    return '已选择 $count 项';
  }

  @override
  String collectionItemQuantity(int count) {
    return '数量：$count';
  }

  @override
  String get collectionSearch => '搜索周边';

  @override
  String get collectionSearchAll => '搜索全部周边';

  @override
  String get collectionSearchHint => '按名称、系列或条码搜索';

  @override
  String get collectionSearchEmpty => '没有匹配的周边。';

  @override
  String get collectionSearchInstructions => '输入关键词查找收藏中的周边。';

  @override
  String get collectionNoFolder => '无文件夹';

  @override
  String get collectionAddGoods => '添加周边';

  @override
  String get collectionAddFolder => '创建文件夹';

  @override
  String get collectionAddGroup => '创建分组文件夹';

  @override
  String get collectionSort => '排序';

  @override
  String get collectionGoodsSort => '周边排序';

  @override
  String get collectionCustomSort => '自定义排序';

  @override
  String get collectionSelect => '选择';

  @override
  String get collectionSelectAll => '全选';

  @override
  String get collectionAllSelected => '已全选';

  @override
  String get collectionDeselectAll => '取消选择';

  @override
  String get collectionMove => '移动';

  @override
  String get collectionMoveFolder => '移动到文件夹';

  @override
  String get collectionDestination => '目标文件夹';

  @override
  String get collectionNoDestination => '没有可用的目标文件夹。';

  @override
  String get collectionDeleteFolder => '删除文件夹';

  @override
  String collectionDeleteFolderPrompt(String folder) {
    return '要删除文件夹“$folder”吗？';
  }

  @override
  String get collectionFolderNotEmpty => '请先清空文件夹再删除。';

  @override
  String get collectionCannotNestGroup => '分组文件夹不能嵌套。';

  @override
  String get collectionLoginRequired => '登录后可添加文件夹或周边。';

  @override
  String get collectionEmpty => '暂无周边。';

  @override
  String get collectionGroupEmpty => '暂无周边，点击 + 添加。';

  @override
  String get collectionExportEmpty => '没有可导出的周边。';

  @override
  String get collectionMore => '更多选项';

  @override
  String get collectionEdit => '编辑';

  @override
  String get collectionGroupGoods => '此分组中的周边';

  @override
  String get collectionListView => '列表视图';

  @override
  String get collectionGridView => '网格视图';

  @override
  String get collectionNoDetails => '暂无详情';

  @override
  String get badgeCollectionTitle => '徽章收藏';

  @override
  String get badgeEquippedTitle => '已佩戴徽章';

  @override
  String badgeEquippedCount(int count, int total) {
    return '已佩戴 $count/$total';
  }

  @override
  String badgeEarnedCount(int count, int total) {
    return '已获得 $count/$total';
  }

  @override
  String get badgeCollectionCategory => '收集数量徽章';

  @override
  String get badgeSpendingCategory => '累计消费徽章';

  @override
  String get badgeOrganizingCategory => '整理活动徽章';

  @override
  String badgeEquipLimit(int count) {
    return '最多可佩戴 $count 枚徽章。';
  }

  @override
  String get badgeEquippedStatus => '佩戴中';

  @override
  String get badgeTapToEquip => '点击佩戴';

  @override
  String get badgeLocked => '尚未解锁';

  @override
  String get badgeBackgroundLocked => '所选背景尚未解锁，目前显示已解锁的最高级背景。';

  @override
  String badgeRegisterGoods(int count) {
    return '登记至少 $count 件周边';
  }

  @override
  String badgeSpendAmount(String amount) {
    return '累计记录至少 $amount 的实际消费';
  }

  @override
  String get settingsGoogleUnlink => '取消 Google 账号关联';

  @override
  String get settingsUnlinkAction => '取消关联';

  @override
  String get settingsGoogleLinked => '已关联';

  @override
  String get settingsGoogleLinking => '正在关联…';

  @override
  String get settingsGoogleLinkAction => '关联 Google 账号';

  @override
  String get settingsGoogleSuccess => '已关联 Google 账号。';

  @override
  String get settingsGoogleUnlinked => '已取消 Google 账号关联。';

  @override
  String get settingsGoogleUnlinkHint => '取消关联后，此账号无法使用 Google 登录。仍可使用昵称登录。';

  @override
  String get settingsGoogleLinkedHint => '昵称与 Google 登录使用同一账号，共享个人资料和公告板记录。';

  @override
  String get settingsGoogleLinkSetup => '关联 Google 后，可在其他设备访问同一账号和数据。';

  @override
  String get settingsGoogleLinkError => '无法关联 Google 账号。';

  @override
  String get settingsGoogleLinkCancelled => '已取消关联操作。';

  @override
  String get settingsGoogleLinkTaken => '此 Google 账号已关联其他账号。';

  @override
  String get settingsGoogleLinkLogin => '请先使用昵称登录，再关联 Google。';

  @override
  String get settingsGoogleLinkMissing => '找不到账号信息，请重新登录。';

  @override
  String get goodsUnopened => '未拆封';

  @override
  String get goodsOpened => '已拆封';

  @override
  String get goodsUsed => '二手';

  @override
  String get goodsPreorder => '已预订';

  @override
  String get badgeTitleCount01 => '收藏新手';

  @override
  String get badgeTitleCount02 => '一只手不够';

  @override
  String get badgeTitleCount03 => '两只手也不够';

  @override
  String get badgeTitleCount04 => '桌面征服者';

  @override
  String get badgeTitleCount05 => '展示柜居民';

  @override
  String get badgeTitleCount06 => '房间里的仓库';

  @override
  String get badgeTitleCount07 => '展览主办人';

  @override
  String get badgeTitleCount08 => '博物馆馆长';

  @override
  String get badgeTitleCount09 => '周边收藏大神';

  @override
  String get badgeTitleSpend01 => '钱包初开';

  @override
  String get badgeTitleSpend02 => '小奢侈';

  @override
  String get badgeTitleSpend03 => '私房钱终结者';

  @override
  String get badgeTitleSpend04 => '钱包终结者';

  @override
  String get badgeTitleSpend05 => '荣誉 VIP';

  @override
  String get badgeTitleSpend06 => '薪水小偷';

  @override
  String get badgeTitleSpend07 => '账户清零俱乐部';

  @override
  String get badgeTitleSpend08 => '周边大股东';

  @override
  String get badgeTitleSpend09 => '买房基金没了';

  @override
  String get badgeTitleOrg01 => '初次记录';

  @override
  String get badgeDescriptionOrg01 => '为至少 1 件周边填写详细信息';

  @override
  String get badgeTitleOrg02 => '文件夹整理入门';

  @override
  String get badgeDescriptionOrg02 => '创建至少 1 个文件夹';

  @override
  String get badgeTitleOrg03 => '分类达人';

  @override
  String get badgeDescriptionOrg03 => '为至少 10 件周边分类';

  @override
  String get badgeTitleOrg04 => '信息分析师';

  @override
  String get badgeDescriptionOrg04 => '为至少 10 件周边记录官方价格';

  @override
  String get badgeTitleOrg05 => '基本信息齐全';

  @override
  String get badgeDescriptionOrg05 => '完善至少 20 件周边的基本信息';

  @override
  String get badgeTitleOrg06 => '数量管理专家';

  @override
  String get badgeDescriptionOrg06 => '记录至少 1 款数量达 3 件的周边';

  @override
  String get badgeTitleOrg07 => '整理百科全书';

  @override
  String get badgeDescriptionOrg07 => '管理至少 5 个文件夹';

  @override
  String get badgeTitleOrg08 => '未拆封守护者';

  @override
  String get badgeDescriptionOrg08 => '记录至少 10 件未拆封周边';

  @override
  String get badgeTitleOrg09 => '整理大师';

  @override
  String get badgeDescriptionOrg09 => '获得至少 5 枚整理徽章';

  @override
  String get officialXAccounts => '官方 X 账号';

  @override
  String get officialXPost => '官方 X 帖子';

  @override
  String officialXSource(String account) {
    return '来源：$account';
  }

  @override
  String get officialXLoading => '正在加载帖子…';

  @override
  String get officialXUnavailable => '无法加载这条 X 帖子。';

  @override
  String get officialXTranslation => '自动翻译';

  @override
  String get badgeEmptySlot => '空槽';

  @override
  String get badgeChooseOwned => '选择要装备的徽章';

  @override
  String get badgeNoAvailable => '没有可以装备的已获得徽章。';

  @override
  String get badgeRemove => '卸下徽章';

  @override
  String get badgeShowcaseBackground => '徽章展示背景';

  @override
  String get badgeBackgroundOff => '关闭';

  @override
  String get badgeBackgroundLinen => '亚麻';

  @override
  String get badgeBackgroundCloud => '云朵';

  @override
  String get badgeBackgroundPetal => '花瓣';

  @override
  String get badgeBackgroundWave => '波浪';

  @override
  String get badgeBackgroundStars => '星光';

  @override
  String get badgeBackgroundHint => '每五级解锁一个新的徽章展示背景。';

  @override
  String get deviceSignIn => '在此设备上以访客身份开始';

  @override
  String get home => '首页';

  @override
  String get board => '论坛';

  @override
  String get folders => '文件夹';

  @override
  String get calendar => '日历';

  @override
  String get settings => '设置';

  @override
  String get homeSectionNotice => '公告';

  @override
  String get homeSectionGoodsNews => '周边消息';

  @override
  String get homeSectionEvent => '活动';

  @override
  String get boardSectionFreeTalk => '自由交流';

  @override
  String get boardSectionTrade => '交易';

  @override
  String get boardSectionEventSchedule => '活动日程';

  @override
  String get boardNewPost => '发布';

  @override
  String get boardEmptyState => '暂无帖子。';

  @override
  String get boardComingSoon => '论坛功能即将上线。';

  @override
  String get languageLabel => '语言';

  @override
  String get languageHelp => '请选择应用显示语言。';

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
  String get guest => '访客';

  @override
  String get loginRequiredAccountId => '需要登录';

  @override
  String get authGuest => '访客';

  @override
  String get authLocal => '普通账号';

  @override
  String get authGoogle => 'Google账号';

  @override
  String get defaultFolderName => '默认文件夹';

  @override
  String get wishlistFolderName => '心愿单';

  @override
  String get sortByName => '按名称';

  @override
  String get sortByGoodsCount => '商品最多';

  @override
  String get sortByPriceLow => '价格从低到高';

  @override
  String get sortByPriceHigh => '价格从高到低';

  @override
  String get sortBySeries => '按系列';

  @override
  String get sortByCharacter => '按角色';

  @override
  String get sortByCategory => '按分类';

  @override
  String get sortByNewestPurchase => '最近购买';

  @override
  String get sortByOldestPurchase => '最早购买';

  @override
  String get sortByNewestRelease => '最新发售';

  @override
  String get sortByOldestRelease => '最早发售';

  @override
  String get sortByQuantity => '数量最多';

  @override
  String get sortByFavorites => '收藏优先';

  @override
  String get purchaseStateWished => '心愿';

  @override
  String get purchaseStateOrdered => '已订购';

  @override
  String get purchaseStateArrived => '已到货';

  @override
  String get purchaseStateOwned => '已拥有';

  @override
  String get markAsPurchased => '标记为已购买';

  @override
  String get moveToOwnedFolder => '移到已拥有文件夹';

  @override
  String get addToWishlist => '加入心愿单';

  @override
  String get currencyKrw => '韩元 (KRW)';

  @override
  String get currencyUsd => '美元 (USD)';

  @override
  String get currencyJpy => '日元 (JPY)';

  @override
  String get currencyEur => '欧元 (EUR)';

  @override
  String get currencyCny => '人民币 (CNY)';

  @override
  String get tapToChangeCurrency => '点击切换货币';

  @override
  String get categoryFigure => '手办';

  @override
  String get categoryPlush => '毛绒玩具';

  @override
  String get categoryPoster => '海报';

  @override
  String get categoryCard => '卡片';

  @override
  String get categoryBadge => '徽章';

  @override
  String get categoryKeyring => '钥匙扣';

  @override
  String get categorySticker => '贴纸';

  @override
  String get categoryStandee => '立牌';

  @override
  String get categoryPhotoCard => '小卡';

  @override
  String get categoryArtBook => '画集';

  @override
  String get categoryClothing => '服装';

  @override
  String get categoryAccessory => '饰品';

  @override
  String get categoryOther => '其他';

  @override
  String get totalGoodsCount => '全部商品';

  @override
  String get totalSpending => '购买花费';

  @override
  String get exportCsv => '导出CSV';

  @override
  String get csvExportedMessage => '商品列表已保存为CSV。';

  @override
  String get csvExportFailed => 'CSV导出失败。';

  @override
  String get characterChartTitle => '按角色的商品数';

  @override
  String get categoryChartTitle => '按分类的商品数';

  @override
  String get noChartData => '暂无数据可显示。';

  @override
  String get autocompleteHint => '搜索已有项或新建输入';

  @override
  String get addNewValue => '新建';

  @override
  String get releaseDateLabel => '发售日';

  @override
  String get characterNameLabel => '角色';

  @override
  String get selectDate => '选择日期';

  @override
  String get backupStatusLoggedOut => '登录后可查看备份状态。';

  @override
  String get backupStatusGoogle => '可使用个人Google Drive备份。';

  @override
  String get backupStatusLocal => '普通账号的云备份将于稍后支持。';

  @override
  String get googleUnsupported => '当前平台不支持Google登录。';

  @override
  String get googleNotConfigured => 'Google登录设置尚未完成。';

  @override
  String get googleConfigError =>
      'Google登录设置未完成或认证失败。请检查Android包名与SHA-1、iOS的Client ID与URL Scheme。';

  @override
  String get googleInitializing => '正在初始化Google登录。';

  @override
  String get googleBackupEnabled => '使用Google账号登录后即可加载资料并准备Google Drive备份。';

  @override
  String get googleAccountIdLocked => 'Google登录账号无法修改ID。';

  @override
  String get accountIdHelp => '仅可使用字母和数字。';

  @override
  String get tagHelp => '仅可使用字母和数字,不支持空格。';

  @override
  String get profileSaveError => '无法保存资料。请检查标签和ID格式。';

  @override
  String get todayRecommendation => '今日推荐';

  @override
  String get close => '关闭';

  @override
  String get cameraCapture => '用相机拍照';

  @override
  String get chooseFromLibrary => '从相册选择';

  @override
  String get editProfile => '编辑资料';

  @override
  String get displayName => '昵称';

  @override
  String get accountId => '账号ID';

  @override
  String get tag => '标签';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get login => '登录';

  @override
  String get loginWithGoogle => '使用Google登录';

  @override
  String get signOut => '退出登录';

  @override
  String get theme => '主题';

  @override
  String get darkMode => '深色模式';

  @override
  String get pushEnabled => '接收通知';

  @override
  String get support => '联系支持';

  @override
  String get homeSectionBanner => '推荐';

  @override
  String get homeSectionNews => '动态';

  @override
  String get homeBadgeShowcase => '徽章展柜';

  @override
  String get noEquippedBadges => '尚未装备任何徽章。';

  @override
  String get folderCountLabel => '文件夹';

  @override
  String get goodsCountLabel => '商品';

  @override
  String get badgeCountLabel => '徽章';

  @override
  String get inquiryCategoryGeneral => '一般咨询';

  @override
  String get inquiryCategoryBug => 'Bug反馈';

  @override
  String get inquiryCategoryAccount => '账号咨询';

  @override
  String get inquiryCategoryPayment => '支付咨询';

  @override
  String get inquiryCategoryFeature => '功能建议';

  @override
  String get inquiryCategoryLabel => '咨询分类';

  @override
  String get inquiryTitleLabel => '标题';

  @override
  String get inquiryTitleRequired => '请输入标题。';

  @override
  String get inquiryContentLabel => '咨询内容';

  @override
  String get inquiryContentRequired => '请输入咨询内容。';

  @override
  String get supportFormHeader => '撰写咨询邮件';

  @override
  String get supportFormDescription => '撰写内容后,会打开发送至deokivecs@gmail.com的邮件草稿。';

  @override
  String get openMailComposer => '打开邮件草稿';

  @override
  String get mailLaunchFailed => '无法打开邮件应用,请检查应用设置。';

  @override
  String get mailComposeOpened => '邮件草稿已打开,发送即可提交咨询。';

  @override
  String get myInquiries => '我的咨询';

  @override
  String get noInquiries => '暂无提交的咨询。';

  @override
  String get inquiryAnswered => '已回复';

  @override
  String get inquiryPending => '等待回复';

  @override
  String get inquiryDetailTitle => '咨询详情';

  @override
  String get adminAnswer => '管理员回复';

  @override
  String get noAnswerYet => '尚未收到回复。';

  @override
  String get newsDetailTitle => '动态详情';

  @override
  String get noNewsPosts => '暂无已发布的内容。';

  @override
  String get authLoginTab => '登录';

  @override
  String get authSignupTab => '注册';

  @override
  String get authNicknameLabel => '昵称';

  @override
  String get authPasswordLabel => '密码';

  @override
  String get authPasswordConfirmLabel => '确认密码';

  @override
  String get authKeepSignedIn => '保持登录';

  @override
  String get authForgotPassword => '忘记密码';

  @override
  String get authForgotPasswordEnterId => '已注册的账号ID';

  @override
  String get authCompleteSignup => '完成注册';

  @override
  String get authMsgIdPasswordRequired => '请输入账号ID和密码。';

  @override
  String get authMsgIdInvalidChars => '账号ID只能使用字母和数字。';

  @override
  String get authMsgNicknameRequired => '请输入昵称。';

  @override
  String get authMsgPasswordMismatch => '确认密码不一致。';

  @override
  String get authMsgPasswordTooShort => '密码必须至少6个字符。';

  @override
  String get authMsgIdTaken => '该账号ID已被使用。';

  @override
  String get authMsgLoginFailed => '账号信息不正确。';

  @override
  String get authMsgIdEmptyOnReset => '请输入账号ID。';

  @override
  String authMsgResetSent(String id) {
    return '$id 账号的密码找回功能稍后开放。';
  }

  @override
  String authSignupNoticeTagPrefix(String tag) {
    return '首个标签为 $tag。';
  }

  @override
  String get authSignupNoticeTagBody =>
      '注册顺序会在 @deokive 后追加编号,稍后可在设置中修改。标签只能使用字母和数字。';

  @override
  String get authSignupNoticeBackup =>
      '普通注册信息保存在本地数据库。普通账号的云备份有限制,Google Drive备份计划用于Google登录账号。';

  @override
  String get raidTab => '巡游';

  @override
  String get mapTab => '地图';

  @override
  String get editAccountTag => '编辑账户标签';

  @override
  String get invalidAccountTag =>
      '请输入 2–20 个英文字母、数字或下划线。admin 和带数字的 Deokive 标签为保留标签。';

  @override
  String get accountTagTaken => '该标签已被使用。';

  @override
  String get accountTagUnavailable => '无法获取账户标签。';

  @override
  String get retry => '重试';

  @override
  String get confirm => '确定';

  @override
  String get continueAction => '继续';

  @override
  String get calendarCreate => '新建日程';

  @override
  String get calendarEdit => '编辑日程';

  @override
  String get calendarEventName => '日程名称';

  @override
  String get calendarStart => '开始';

  @override
  String get calendarEnd => '结束';

  @override
  String get chooseColor => '选择颜色';

  @override
  String get memo => '备注';

  @override
  String get calendarNameRequired => '请输入日程名称。';

  @override
  String get calendarEndAfterStart => '结束时间必须晚于开始时间。';

  @override
  String get calendarLoginRequired => '登录后才能添加日程。';

  @override
  String get calendarEmpty => '暂无日程。';

  @override
  String get calendarDelete => '删除日程';

  @override
  String get calendarDeletePrompt => '删除此日程吗？删除后无法恢复。';

  @override
  String get deleteAction => '删除';

  @override
  String get avatarTitle => '自定义头像';

  @override
  String get avatarBackground => '背景';

  @override
  String get avatarBody => '身体';

  @override
  String get avatarHair => '发型';

  @override
  String get avatarOutfit => '服装';

  @override
  String get avatarAccessory => '配饰';

  @override
  String get avatarSkinTone => '肤色';

  @override
  String get avatarHairColor => '发色';

  @override
  String get avatarUnset => '未设置';

  @override
  String get avatarMasculine => '男性';

  @override
  String get avatarFeminine => '女性';

  @override
  String get avatarBob => '蘑菇短发';

  @override
  String get avatarAntlers => '驯鹿发箍';

  @override
  String get avatarNose => '驯鹿鼻子';

  @override
  String get avatarBag => '包';

  @override
  String get avatarRibbon => '红丝带';

  @override
  String get colorBasic => '默认';

  @override
  String get colorLight => '浅色';

  @override
  String get colorPeach => '杏色';

  @override
  String get colorTan => '小麦色';

  @override
  String get colorBrown => '棕色';

  @override
  String get colorBlue => '蓝色';

  @override
  String get colorPurple => '紫色';

  @override
  String get colorPink => '粉色';

  @override
  String get colorBlack => '黑色';

  @override
  String get colorCamel => '驼色';

  @override
  String get colorMint => '薄荷色';

  @override
  String get deviceBackupTitle => '备份和设备迁移';

  @override
  String get deviceBackupDescription =>
      '无需登录即可迁移商品、文件夹、照片、个人日程和支出记录。在接收设备上以设备模式启动，再在此页面选择备份文件，即可同时恢复昵称和个人资料样式。请妥善保管备份文件。';

  @override
  String get deviceBackupSave => '保存备份文件';

  @override
  String get deviceBackupShare => '发送至另一台设备';

  @override
  String get deviceBackupRestore => '从备份恢复';

  @override
  String get deviceBackupReplace =>
      '此操作会替换当前设备上的记录及设备模式下可恢复的个人资料。若要保留现有数据，请先保存一份备份。';

  @override
  String get deviceBackupFileSaved => '已保存备份文件。';

  @override
  String get deviceBackupInvalidFile => '请选择有效的 Deokive 备份文件。';

  @override
  String get deviceBackupError => '备份操作未完成。请检查文件和可用空间。如需恢复旧在线备份，请检查网络连接。';

  @override
  String get deviceBackupRecoverLegacy => '恢复旧在线备份';

  @override
  String get cloudBackup => '账户备份';

  @override
  String get cloudKakao => '使用 Kakao 继续';

  @override
  String get cloudGoogle => '使用 Google 继续';

  @override
  String get cloudCreateProfile => '创建 Deokive 个人资料';

  @override
  String get cloudNickname => 'Deokive 昵称';

  @override
  String get cloudNicknameHelp => '请使用韩文、英文字母、数字或下划线。';

  @override
  String get cloudSaveProfile => '保存个人资料';

  @override
  String get cloudUpload => '将此设备的数据保存到云端';

  @override
  String get cloudDownload => '从云端恢复到此设备';

  @override
  String get cloudSignOut => '退出云端账户';

  @override
  String get cloudNeedsHttps => '请通过 HTTPS 打开网页应用以登录账户。';

  @override
  String get cloudIntro => '周边、文件夹、照片、个人日程和支出记录会自动保存到你的账户。';

  @override
  String get cloudQuotaTitle => '已达到免费存储上限';

  @override
  String get cloudQuotaBody => '无法保存账户个人资料。设备记录和备份文件仍可使用。';

  @override
  String get cloudConflictTitle => '其他设备更新了备份';

  @override
  String get cloudConflictBody => '备份已在其他设备上更改。请在设置的账户菜单中检查。';

  @override
  String get cloudConnectionError => '无法连接云端';

  @override
  String get cloudConnectionHelp => '请检查项目设置与网络连接。';

  @override
  String get cloudActionError => '无法完成操作';

  @override
  String get cloudActionHelp => '请检查登录状态与网络连接。';

  @override
  String get cloudGoogleUnavailable => '暂不支持';

  @override
  String get cloudGoogleAlternative => '你可以使用 Kakao 登录。';

  @override
  String get cloudSavePrompt => '保存到云端吗？';

  @override
  String get cloudFirstSave => '将此设备的周边、文件夹、个人日程与支出记录保存到账户。';

  @override
  String get cloudReplaceBackup => '使用此设备的数据替换账户之前的备份。';

  @override
  String get cloudSaved => '已保存到云端。';

  @override
  String get cloudNoBackup => '没有找到备份';

  @override
  String get cloudNoBackupHelp => '请先从其他设备保存到云端。';

  @override
  String get cloudRestorePrompt => '恢复云端备份吗？';

  @override
  String get cloudReplaceDevice => '用账户备份替换此设备的周边、文件夹、个人日程与支出记录。';

  @override
  String get cloudRestored => '已将备份恢复到此设备。';

  @override
  String get deletePostTitle => '删除帖子';

  @override
  String deleteSelectedPosts(int count) {
    return '删除选中的 $count 篇帖子吗？此操作无法撤销。';
  }

  @override
  String deletePostNamed(String title) {
    return '删除“$title”吗？此操作无法撤销。';
  }

  @override
  String get deletePostPrompt => '删除这篇帖子吗？';

  @override
  String get deleteTradeTitle => '删除交易帖子';

  @override
  String get deleteTradePrompt => '删除这篇交易帖子吗？';

  @override
  String get catalogAddConfirm => '将此周边加入收藏吗？';

  @override
  String get moveToFolderPrompt => '要移动到哪个文件夹？';

  @override
  String get deleteGoodsTitle => '删除周边';

  @override
  String deleteGoodsPrompt(int count) {
    return '删除 $count 件周边吗？';
  }

  @override
  String get unlinkDeviceTitle => '解除设备资料关联';

  @override
  String get unlinkDevicePrompt => '解除此设备的昵称关联吗？设备中的周边数据会保留。';

  @override
  String get newCommentNotice => '新评论';

  @override
  String get informationTab => '资讯';

  @override
  String get informationBoard => '资讯列表';

  @override
  String get informationArchive => '资讯收藏';

  @override
  String get informationAllGenres => '全部';

  @override
  String get informationChiikawa => '吉伊卡哇';

  @override
  String get informationPokemon => '宝可梦';

  @override
  String get informationFigures => '手办';

  @override
  String get informationLottery => '抽赏';

  @override
  String get informationOther => '其他';

  @override
  String get informationEmpty => '暂无资讯。';

  @override
  String get informationArchiveEmpty => '暂无收藏资讯。';

  @override
  String get informationLike => '点赞';

  @override
  String get informationUnlike => '取消点赞';

  @override
  String get informationViews => '浏览量';

  @override
  String get informationSave => '收藏资讯';

  @override
  String get informationUnsave => '取消收藏';

  @override
  String get informationSource => '来源';

  @override
  String get ledgerTab => '账本';

  @override
  String get ledgerMonthlyTotal => '本月支出';

  @override
  String get ledgerEmpty => '本月暂无支出记录。';

  @override
  String get ledgerAdd => '添加支出';

  @override
  String get ledgerEdit => '编辑支出';

  @override
  String get ledgerTitle => '支出项目';

  @override
  String get ledgerAmount => '金额';

  @override
  String get ledgerCurrency => '币种';

  @override
  String get ledgerDate => '支出日期';

  @override
  String get ledgerInvalidAmount => '请输入该币种的有效金额。';

  @override
  String get ledgerTitleRequired => '请输入支出项目。';

  @override
  String get ledgerGoods => '周边购买';

  @override
  String get ledgerManual => '手动记录';

  @override
  String get ledgerUndated => '未填写购买日期';

  @override
  String get ledgerDeletePrompt => '删除此支出吗？';

  @override
  String get homeBrand => 'Duckchive';

  @override
  String get homeCollected => '收藏周边总数';

  @override
  String get homeFolderCount => '文件夹总数';

  @override
  String get homeBadgeCount => '徽章总数';

  @override
  String get homeCollectorTitle => '新手收藏家';

  @override
  String get homeDisplayCase => '我的周边展示柜';

  @override
  String get homeDecorate => '布置展示柜';

  @override
  String get homeShowcaseDone => '完成';

  @override
  String get homeShowcaseHint => '点击更换，长按拖动可排序。';

  @override
  String get homeChooseGood => '选择周边';

  @override
  String get homeGoodSearch => '搜索我的周边';

  @override
  String get homeEmptySlot => '空展位';

  @override
  String get homeUnslot => '移出展示柜';

  @override
  String get homeNoGoods => '暂无可展示的周边。';

  @override
  String get homeCustomizeProfile => '装饰个人资料';

  @override
  String get homeProfileSkin => '个人资料背景';

  @override
  String get homeAvatarFrame => '头像边框';

  @override
  String get homeCosmeticDefault => '默认';

  @override
  String get homeCosmeticRipple => '涟漪';

  @override
  String get homeCosmeticAurora => '极光';

  @override
  String get homeCosmeticHalo => '光环';

  @override
  String get homeCosmeticDoubleRing => '双环';

  @override
  String get homeCosmeticApplied => '已应用';

  @override
  String get homeCosmeticOwned => '已解锁';

  @override
  String get homeShareProfile => '分享个人资料卡';

  @override
  String get homeShareImage => '分享图片';

  @override
  String get homeShareError => '无法创建或分享个人资料图片。';

  @override
  String get homeCatalog => '周边数据库';

  @override
  String get homeOpenCatalog => '打开数据库';

  @override
  String get homeCatalogHint => '搜索并添加到收藏或愿望清单';

  @override
  String get homeOpenStats => '查看收藏统计';

  @override
  String get informationNoticeCategory => '公告';

  @override
  String get informationSearchHint => '搜索帖子';

  @override
  String get informationSort => '排序';

  @override
  String get informationNewest => '最新优先';

  @override
  String get informationOldest => '最早优先';

  @override
  String get informationWriteNotice => '发布公告';

  @override
  String get informationEditNotice => '编辑公告';

  @override
  String get informationPublish => '发布';

  @override
  String get informationNoticeTitle => '标题';

  @override
  String get informationNoticeBody => '正文';

  @override
  String get informationAttachPhoto => '添加照片';

  @override
  String get informationImageTooLarge => '请选择小于 2 MB 的照片。';

  @override
  String get informationImageError => '无法打开照片。';

  @override
  String get informationNoticeRequired => '请输入标题和正文。';

  @override
  String get informationPublishError => '无法发布公告，请检查管理员账号和服务器连接。';

  @override
  String get folderPurchaseCost => '购买费用';

  @override
  String get folderPurchaseEmpty => '本月没有购买记录。';

  @override
  String get folderPurchaseUndated => '购买日期未填写';

  @override
  String get cloudAccountTitle => '账号';

  @override
  String get cloudSyncSaving => '正在保存账户个人资料…';

  @override
  String get cloudSyncReady => '个人资料会自动同步到账号，记录保存在当前设备。';

  @override
  String get cloudSyncPending => '无法同步账户个人资料。设备记录仍可使用。';

  @override
  String get cloudReload => '重新加载已保存的记录';

  @override
  String get cloudReloadWarning => '要放弃未保存的更改并从服务器重新加载记录吗？';

  @override
  String get catalogCollectionDestination => '我的周边';

  @override
  String get catalogAddToChosenFolder => '添加到所选文件夹';

  @override
  String catalogDestinationBatchAction(String label, int count) {
    return '$label（$count件）';
  }

  @override
  String get catalogOriginalName => '原商品名（机器翻译）';

  @override
  String get catalogReferenceImage => '系列参考图片';

  @override
  String get catalogProductPhotoPending => '单品图片待确认';

  @override
  String get folderIconStorage => '收纳';

  @override
  String get folderIconGoods => '周边';

  @override
  String get folderIconMood => '氛围';

  @override
  String get folderIconAlbum => '相册';

  @override
  String get folderIconStatus => '状态';

  @override
  String get folderIconSchedule => '日程';

  @override
  String get folderIconPlaces => '地点';

  @override
  String get folderIconInterests => '兴趣';

  @override
  String get folderIconCharacters => '角色';

  @override
  String get folderColorRose => '玫瑰色 / 红色 / 粉色';

  @override
  String get folderColorPeach => '蜜桃色 / 橙色 / 黄色';

  @override
  String get folderColorSand => '沙色 / 暖中性色';

  @override
  String get folderColorOlive => '橄榄色 / 绿色';

  @override
  String get folderColorMint => '薄荷色 / 蓝绿色 / 青色';

  @override
  String get folderColorSky => '天蓝色 / 蓝色';

  @override
  String get folderColorIndigo => '靛蓝色 / 紫罗兰色 / 紫色';

  @override
  String get folderColorNeutral => '中性色';

  @override
  String get catalogPickerTitle => '搜索周边数据库';

  @override
  String get catalogNameInput => '周边名称 *';

  @override
  String get catalogNameHint => '输入名称或在公开数据库中搜索';

  @override
  String get catalogNameRequired => '请输入周边名称。';

  @override
  String get catalogPickerSearch => '按名称、角色、作品或店铺搜索';

  @override
  String get catalogPickerPrompt => '可按已有周边的名称或角色搜索。';

  @override
  String get catalogPickerEmpty => '没有搜索结果。你可以手动输入名称。';

  @override
  String catalogPickerCount(int count) {
    return '$count 条搜索结果';
  }

  @override
  String catalogPickerOwned(int count) {
    return '已拥有 $count 件';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get goodsDetailTitle => '周邊詳情';

  @override
  String get goodsNameLabel => '名稱';

  @override
  String get goodsSeriesLabel => '系列';

  @override
  String get goodsCategoryLabel => '分類';

  @override
  String get goodsStatusLabel => '狀態';

  @override
  String get goodsQuantityLabel => '數量';

  @override
  String get goodsListPrice => '原價';

  @override
  String get goodsPaidPrice => '購買價格';

  @override
  String get goodsPriceCompare => '價格比較';

  @override
  String get goodsPurchaseDateLabel => '購買日期';

  @override
  String get goodsMaker => '製造商';

  @override
  String get goodsMemo => '備註';

  @override
  String get goodsAtListPrice => '按原價購買';

  @override
  String goodsPriceSaved(String amount, String rate) {
    return '節省 $amount（$rate%）';
  }

  @override
  String goodsPriceOver(String amount, String rate) {
    return '高於原價 $amount（$rate%）';
  }

  @override
  String goodsConvertedListPrice(String amount) {
    return '（原價換算：$amount）';
  }

  @override
  String get goodsMovedToFolder => '已移入收藏資料夾。';

  @override
  String get goodsImported => '從資料庫新增';

  @override
  String goodsImportedSource(String source) {
    return '來源：$source';
  }

  @override
  String get settingsTermsBody =>
      'Deokive 服務條款（摘要）\n\n1. 服務目的\nDeokive 是用於記錄和整理周邊收藏的個人檔案服務。\n\n2. 帳戶與責任\n使用者應自行管理暱稱、裝置資訊等連結資料，並對因疏忽造成的問題負責。\n\n3. 內容\n使用者對其撰寫或上傳的貼文、留言和圖片負責。Deokive 僅在提供服務所需的範圍內處理這些資料。\n\n4. 禁止行為\n禁止侵犯他人權利、發布非法內容或干擾服務營運。\n\n5. 條款變更\n條款變更將透過公告或更新通知。';

  @override
  String get settingsPrivacyBody =>
      'Deokive 隱私權政策（摘要）\n\n1. 蒐集的資料\n• 裝置與個人資料：裝置識別碼、暱稱、選填的個人照片\n• 個人檔案：使用者輸入的周邊與資料夾資訊、私人行程、備註和圖片\n• 共享資料：公告板貼文、留言、按讚、瀏覽紀錄、管理員公告與資訊貼文、共享行程\n• 選填資料：連結 Google 帳戶時，由 Google 提供的部分基本個人資料\n\n2. 使用目的\n• 提供網頁應用程式功能，並維護各裝置的本機檔案\n• 同步公告板、共享行程和公告\n• 管理服務、回覆詢問與處理基本錯誤\n\n3. 儲存位置\n• 收藏、資料夾和私人行程等大多數個人資料儲存在當前裝置的瀏覽器本機儲存區。\n• 貼文、留言、按讚、瀏覽紀錄、暱稱、裝置識別碼、管理員貼文及共享行程等共享資料可能儲存在伺服器上。\n• 目前未提供自動雲端備份。\n\n4. 向第三方提供\n除法律要求外，我們不會出售使用者資料或自行向第三方提供。\n\n5. 使用者權利\n• 使用者可自行變更暱稱、解除裝置連結或刪除瀏覽器本機資料。\n• 刪除瀏覽器資料或更換裝置後，僅儲存在本機的資料可能無法復原。\n\n6. 離線使用\n• 部分頁面和個人資料可透過裝置快取在離線時查看。\n• 離線變更可能無法立即反映在需要連線至伺服器的功能中。\n\n聯絡我們：deokivecs@gmail.com\n\n分享願望清單時，商品名稱、圖庫路徑和選用的照片縮圖會暫存於 Supabase。持有連結的人皆可查看，直到停止分享或到期（最長24小時）。';

  @override
  String get settingsNotice => '說明';

  @override
  String get paletteZeroTwo => '零二粉';

  @override
  String get palettePikachu => '皮卡丘黃';

  @override
  String get paletteMidoriya => '綠谷綠';

  @override
  String get paletteMiku => '初音薄荷綠';

  @override
  String get paletteHoshino => '星野紫';

  @override
  String get paletteKillua => '奇犽白';

  @override
  String get paletteHachiware => '小八貓藍';

  @override
  String get paletteKotori => '小鳥米色';

  @override
  String get collectionManualHint => '長按項目即可移動。';

  @override
  String get collectionNameRequired => '請輸入資料夾名稱。';

  @override
  String get collectionReservedName => '請選擇願望清單、我的最愛以外的名稱。';

  @override
  String get collectionEditFolder => '編輯周邊資料夾';

  @override
  String get collectionEditGroup => '編輯群組資料夾';

  @override
  String get collectionCreateFolder => '建立周邊資料夾';

  @override
  String get collectionCreateGroup => '建立群組資料夾';

  @override
  String get collectionNewFolder => '新建周邊資料夾';

  @override
  String get collectionNewGroup => '新建群組資料夾';

  @override
  String get collectionFolderName => '資料夾名稱';

  @override
  String get collectionGroupName => '群組名稱';

  @override
  String get collectionCreate => '建立';

  @override
  String get collectionIcon => '圖示';

  @override
  String get collectionColor => '顏色';

  @override
  String get collectionFolderPreview => '周邊資料夾預覽';

  @override
  String get collectionGroupPreview => '群組資料夾預覽';

  @override
  String get catalogSearch => '搜尋名稱、作品、角色或條碼';

  @override
  String get catalogClearSearch => '清除搜尋';

  @override
  String get wishShare => '分享願望清單';

  @override
  String get wishInfo => '持有連結或 QR 碼的人皆可查看所選商品名稱和圖片。後續修改不會同步。';

  @override
  String get wishDuration => '分享時長';

  @override
  String wishHours(Object hours) {
    return '$hours小時';
  }

  @override
  String get wishPhotos => '包含自己上傳的照片';

  @override
  String get wishPhotoNote => '只分享每件商品首張照片的縮圖。';

  @override
  String wishPreview(Object count) {
    return '分享商品（$count件）';
  }

  @override
  String get wishPublish => '建立分享連結';

  @override
  String wishUntil(Object time) {
    return '可查看至 $time';
  }

  @override
  String get wishStop => '停止分享';

  @override
  String get wishCopy => '複製連結';

  @override
  String get wishCopied => '已複製連結。';

  @override
  String get wishSend => '分享連結';

  @override
  String get wishClosed => '分享已結束或連結無效。';

  @override
  String get wishUnavailable => '尚未連接暫時分享伺服器。';

  @override
  String get wishError => '無法連接分享服務，請稍後再試。';

  @override
  String get wishLimit => '最多分享500件。請減少商品或關閉上傳照片。';

  @override
  String get wishEmpty => '請先加入願望商品。';

  @override
  String get wishHint => '透過連結或 QR 碼暫時分享';

  @override
  String get wishSaveWarning => '停止分享不會刪除已儲存的圖片或截圖。';

  @override
  String get catalogAll => '全部';

  @override
  String catalogCategoryIncluded(Object category) {
    return '包含$category';
  }

  @override
  String catalogCategoryExcluded(Object category) {
    return '排除$category';
  }

  @override
  String get catalogMultiSelect => '多選';

  @override
  String catalogSelected(int count) {
    return '已選擇 $count 項';
  }

  @override
  String get catalogCancelSelection => '取消選取';

  @override
  String catalogAddSelected(int count) {
    return '新增已選的 $count 件';
  }

  @override
  String get catalogAdd => '新增';

  @override
  String get catalogAdding => '正在新增…';

  @override
  String get catalogAddOwned => '新增到收藏';

  @override
  String catalogOwnedCount(int count) {
    return '收藏中有 $count 件';
  }

  @override
  String catalogAlreadyOwned(int count) {
    return '收藏中已有 $count 件，仍可繼續新增。';
  }

  @override
  String get catalogPickFolder => '下一步可選擇儲存資料夾，預設選取最上方的資料夾。';

  @override
  String catalogDefaultFolder(String folder) {
    return '預設將「$folder」選為儲存位置。';
  }

  @override
  String get catalogNoResults => '沒有搜尋結果';

  @override
  String get catalogTryAnother => '請縮短關鍵字或選擇其他分類。';

  @override
  String get catalogDestinationHeader => '選擇周邊儲存位置';

  @override
  String catalogBatchDestinationHeader(int count) {
    return '選擇 $count 件周邊的儲存位置';
  }

  @override
  String get catalogDestinationHint => '將已擁有的周邊儲存到資料夾，想買的周邊加入願望清單。';

  @override
  String get catalogDestinationFolder => '儲存資料夾';

  @override
  String get catalogChooseFolder => '請選擇資料夾';

  @override
  String catalogSavedTo(String folder) {
    return '儲存到 $folder';
  }

  @override
  String get catalogViewFolder => '查看資料夾';

  @override
  String catalogSavedGood(String name, String folder) {
    return '已將 $name 新增到 $folder。';
  }

  @override
  String catalogSavedBatch(int count, String folder) {
    return '已將 $count 件周邊新增到 $folder。';
  }

  @override
  String get catalogImportFailed => '無法新增資料庫周邊。';

  @override
  String get catalogNoFolders => '請先建立資料夾再新增周邊。';

  @override
  String get catalogDuplicateTitle => '收藏中已有此周邊';

  @override
  String get catalogDuplicateConfirm => '部分周邊已在收藏中。仍要新增所選周邊嗎？';

  @override
  String get settingsNickname => '設定暱稱';

  @override
  String get settingsUnlink => '解除裝置連結';

  @override
  String get settingsUnlinked => '已解除裝置連結。本機資料仍保留在此裝置上。';

  @override
  String get settingsPalette => '配色';

  @override
  String get settingsTextSize => '字體大小';

  @override
  String get settingsFont => '字型';

  @override
  String get settingsSmall => '小';

  @override
  String get settingsMedium => '中';

  @override
  String get settingsLarge => '大';

  @override
  String get settingsDefaultFont => 'Pretendard（預設）';

  @override
  String get settingsTerms => '服務條款';

  @override
  String get settingsPrivacy => '隱私權政策';

  @override
  String get settingsLicenses => '授權條款與著作權';

  @override
  String get settingsVersion => '應用程式版本';

  @override
  String get settingsGoogleLink => '連結 Google 帳戶';

  @override
  String get settingsGoogleHint => '使用 Google 登入同一帳戶';

  @override
  String get settingsAdjustPhoto => '調整個人照片';

  @override
  String get settingsPhotoHint => '拖曳照片使其置中，並用滑桿調整縮放。';

  @override
  String get settingsZoom => '縮放';

  @override
  String get settingsApply => '套用';

  @override
  String get settingsNicknameLimit => '最多 15 個字元';

  @override
  String get settingsAdminNickname => '管理員暱稱為固定值。';

  @override
  String get settingsLicenseIntro => 'Deokive 使用自有程式碼、Flutter 和其他第三方套件。';

  @override
  String get settingsLicenseTitle => 'Deokive 授權說明';

  @override
  String get settingsCopyright => '著作權';

  @override
  String get settingsOpenSource => '主要開放原始碼元件';

  @override
  String get settingsLicenseHint => '按下方按鈕查看開放原始碼授權全文。';

  @override
  String get settingsLicenseButton => '查看所有開放原始碼聲明';

  @override
  String get collectionTitle => '收藏';

  @override
  String get collectionFavorites => '我的最愛';

  @override
  String get collectionFavoriteRemove => '從我的最愛移除';

  @override
  String collectionItemCount(int count) {
    return '$count 件';
  }

  @override
  String collectionChildCount(int count) {
    return '$count 個子資料夾';
  }

  @override
  String collectionSelectedCount(int count) {
    return '已選擇 $count 項';
  }

  @override
  String collectionItemQuantity(int count) {
    return '數量：$count';
  }

  @override
  String get collectionSearch => '搜尋周邊';

  @override
  String get collectionSearchAll => '搜尋所有周邊';

  @override
  String get collectionSearchHint => '依名稱、系列或條碼搜尋';

  @override
  String get collectionSearchEmpty => '沒有符合的周邊。';

  @override
  String get collectionSearchInstructions => '輸入關鍵字搜尋收藏中的周邊。';

  @override
  String get collectionNoFolder => '無資料夾';

  @override
  String get collectionAddGoods => '新增周邊';

  @override
  String get collectionAddFolder => '建立資料夾';

  @override
  String get collectionAddGroup => '建立群組資料夾';

  @override
  String get collectionSort => '排序';

  @override
  String get collectionGoodsSort => '周邊排序';

  @override
  String get collectionCustomSort => '自訂排序';

  @override
  String get collectionSelect => '選擇';

  @override
  String get collectionSelectAll => '全選';

  @override
  String get collectionAllSelected => '已全選';

  @override
  String get collectionDeselectAll => '取消選取';

  @override
  String get collectionMove => '移動';

  @override
  String get collectionMoveFolder => '移動到資料夾';

  @override
  String get collectionDestination => '目的地資料夾';

  @override
  String get collectionNoDestination => '沒有可用的目的地資料夾。';

  @override
  String get collectionDeleteFolder => '刪除資料夾';

  @override
  String collectionDeleteFolderPrompt(String folder) {
    return '要刪除資料夾「$folder」嗎？';
  }

  @override
  String get collectionFolderNotEmpty => '請先清空資料夾再刪除。';

  @override
  String get collectionCannotNestGroup => '群組資料夾無法巢狀放置。';

  @override
  String get collectionLoginRequired => '登入後可新增資料夾或周邊。';

  @override
  String get collectionEmpty => '尚無周邊。';

  @override
  String get collectionGroupEmpty => '尚無周邊，點選 + 新增。';

  @override
  String get collectionExportEmpty => '沒有可匯出的周邊。';

  @override
  String get collectionMore => '更多選項';

  @override
  String get collectionEdit => '編輯';

  @override
  String get collectionGroupGoods => '此群組的周邊';

  @override
  String get collectionListView => '清單檢視';

  @override
  String get collectionGridView => '格狀檢視';

  @override
  String get collectionNoDetails => '尚無詳細資料';

  @override
  String get badgeCollectionTitle => '徽章收藏';

  @override
  String get badgeEquippedTitle => '已佩戴徽章';

  @override
  String badgeEquippedCount(int count, int total) {
    return '已佩戴 $count/$total';
  }

  @override
  String badgeEarnedCount(int count, int total) {
    return '已獲得 $count/$total';
  }

  @override
  String get badgeCollectionCategory => '收集數量徽章';

  @override
  String get badgeSpendingCategory => '累計消費徽章';

  @override
  String get badgeOrganizingCategory => '整理活動徽章';

  @override
  String badgeEquipLimit(int count) {
    return '最多可佩戴 $count 枚徽章。';
  }

  @override
  String get badgeEquippedStatus => '佩戴中';

  @override
  String get badgeTapToEquip => '點選佩戴';

  @override
  String get badgeLocked => '尚未解鎖';

  @override
  String get badgeBackgroundLocked => '所選背景尚未解鎖，目前顯示已解鎖的最高級背景。';

  @override
  String badgeRegisterGoods(int count) {
    return '登記至少 $count 件周邊';
  }

  @override
  String badgeSpendAmount(String amount) {
    return '累計記錄至少 $amount 的實際消費';
  }

  @override
  String get settingsGoogleUnlink => '取消 Google 帳戶連結';

  @override
  String get settingsUnlinkAction => '取消連結';

  @override
  String get settingsGoogleLinked => '已連結';

  @override
  String get settingsGoogleLinking => '正在連結…';

  @override
  String get settingsGoogleLinkAction => '連結 Google 帳戶';

  @override
  String get settingsGoogleSuccess => '已連結 Google 帳戶。';

  @override
  String get settingsGoogleUnlinked => '已取消 Google 帳戶連結。';

  @override
  String get settingsGoogleUnlinkHint => '取消連結後，此帳戶無法使用 Google 登入。仍可使用暱稱登入。';

  @override
  String get settingsGoogleLinkedHint => '暱稱與 Google 登入使用同一帳戶，共享個人資料和公告板紀錄。';

  @override
  String get settingsGoogleLinkSetup => '連結 Google 後，可在其他裝置存取同一帳戶與資料。';

  @override
  String get settingsGoogleLinkError => '無法連結 Google 帳戶。';

  @override
  String get settingsGoogleLinkCancelled => '已取消連結操作。';

  @override
  String get settingsGoogleLinkTaken => '此 Google 帳戶已連結其他帳戶。';

  @override
  String get settingsGoogleLinkLogin => '請先使用暱稱登入，再連結 Google。';

  @override
  String get settingsGoogleLinkMissing => '找不到帳戶資料，請重新登入。';

  @override
  String get goodsUnopened => '未拆封';

  @override
  String get goodsOpened => '已拆封';

  @override
  String get goodsUsed => '二手';

  @override
  String get goodsPreorder => '已預訂';

  @override
  String get badgeTitleCount01 => '收藏新手';

  @override
  String get badgeTitleCount02 => '一隻手不夠';

  @override
  String get badgeTitleCount03 => '兩隻手也不夠';

  @override
  String get badgeTitleCount04 => '桌面征服者';

  @override
  String get badgeTitleCount05 => '展示櫃居民';

  @override
  String get badgeTitleCount06 => '房間裡的倉庫';

  @override
  String get badgeTitleCount07 => '展覽主辦人';

  @override
  String get badgeTitleCount08 => '博物館館長';

  @override
  String get badgeTitleCount09 => '周邊收藏大神';

  @override
  String get badgeTitleSpend01 => '錢包初開';

  @override
  String get badgeTitleSpend02 => '小奢侈';

  @override
  String get badgeTitleSpend03 => '私房錢終結者';

  @override
  String get badgeTitleSpend04 => '錢包終結者';

  @override
  String get badgeTitleSpend05 => '榮譽 VIP';

  @override
  String get badgeTitleSpend06 => '薪水小偷';

  @override
  String get badgeTitleSpend07 => '帳戶清零俱樂部';

  @override
  String get badgeTitleSpend08 => '周邊大股東';

  @override
  String get badgeTitleSpend09 => '買房基金沒了';

  @override
  String get badgeTitleOrg01 => '初次記錄';

  @override
  String get badgeDescriptionOrg01 => '為至少 1 件周邊填寫詳細資料';

  @override
  String get badgeTitleOrg02 => '資料夾整理入門';

  @override
  String get badgeDescriptionOrg02 => '建立至少 1 個資料夾';

  @override
  String get badgeTitleOrg03 => '分類達人';

  @override
  String get badgeDescriptionOrg03 => '為至少 10 件周邊分類';

  @override
  String get badgeTitleOrg04 => '資訊分析師';

  @override
  String get badgeDescriptionOrg04 => '為至少 10 件周邊記錄官方價格';

  @override
  String get badgeTitleOrg05 => '基本資料齊全';

  @override
  String get badgeDescriptionOrg05 => '完善至少 20 件周邊的基本資料';

  @override
  String get badgeTitleOrg06 => '數量管理專家';

  @override
  String get badgeDescriptionOrg06 => '記錄至少 1 款數量達 3 件的周邊';

  @override
  String get badgeTitleOrg07 => '整理百科全書';

  @override
  String get badgeDescriptionOrg07 => '管理至少 5 個資料夾';

  @override
  String get badgeTitleOrg08 => '未拆封守護者';

  @override
  String get badgeDescriptionOrg08 => '記錄至少 10 件未拆封周邊';

  @override
  String get badgeTitleOrg09 => '整理大師';

  @override
  String get badgeDescriptionOrg09 => '獲得至少 5 枚整理徽章';

  @override
  String get officialXAccounts => '官方 X 帳號';

  @override
  String get officialXPost => '官方 X 貼文';

  @override
  String officialXSource(String account) {
    return '來源：$account';
  }

  @override
  String get officialXLoading => '正在載入貼文…';

  @override
  String get officialXUnavailable => '無法載入這則 X 貼文。';

  @override
  String get officialXTranslation => '自動翻譯';

  @override
  String get badgeEmptySlot => '空欄位';

  @override
  String get badgeChooseOwned => '選擇要裝備的徽章';

  @override
  String get badgeNoAvailable => '沒有可裝備的已獲得徽章。';

  @override
  String get badgeRemove => '卸下徽章';

  @override
  String get badgeShowcaseBackground => '徽章展示背景';

  @override
  String get badgeBackgroundOff => '關閉';

  @override
  String get badgeBackgroundLinen => '亞麻';

  @override
  String get badgeBackgroundCloud => '雲朵';

  @override
  String get badgeBackgroundPetal => '花瓣';

  @override
  String get badgeBackgroundWave => '波浪';

  @override
  String get badgeBackgroundStars => '星光';

  @override
  String get badgeBackgroundHint => '每五級解鎖一個新的徽章展示背景。';

  @override
  String get deviceSignIn => '在此裝置上以訪客身分開始';

  @override
  String get home => '首頁';

  @override
  String get board => '討論區';

  @override
  String get folders => '資料夾';

  @override
  String get calendar => '行事曆';

  @override
  String get settings => '設定';

  @override
  String get homeSectionNotice => '公告';

  @override
  String get homeSectionGoodsNews => '周邊消息';

  @override
  String get homeSectionEvent => '活動';

  @override
  String get boardSectionFreeTalk => '自由討論';

  @override
  String get boardSectionTrade => '交易';

  @override
  String get boardSectionEventSchedule => '活動日程';

  @override
  String get boardNewPost => '發布';

  @override
  String get boardEmptyState => '目前沒有貼文。';

  @override
  String get boardComingSoon => '討論區功能即將上線。';

  @override
  String get languageLabel => '語言';

  @override
  String get languageHelp => '請選擇應用程式顯示語言。';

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
  String get guest => '訪客';

  @override
  String get loginRequiredAccountId => '需要登入';

  @override
  String get authGuest => '訪客';

  @override
  String get authLocal => '一般帳號';

  @override
  String get authGoogle => 'Google帳號';

  @override
  String get defaultFolderName => '預設資料夾';

  @override
  String get wishlistFolderName => '願望清單';

  @override
  String get sortByName => '依名稱';

  @override
  String get sortByGoodsCount => '商品最多';

  @override
  String get sortByPriceLow => '價格由低到高';

  @override
  String get sortByPriceHigh => '價格由高到低';

  @override
  String get sortBySeries => '依系列';

  @override
  String get sortByCharacter => '依角色';

  @override
  String get sortByCategory => '依分類';

  @override
  String get sortByNewestPurchase => '最新購買';

  @override
  String get sortByOldestPurchase => '最早購買';

  @override
  String get sortByNewestRelease => '最新發售';

  @override
  String get sortByOldestRelease => '最早發售';

  @override
  String get sortByQuantity => '數量最多';

  @override
  String get sortByFavorites => '我的最愛優先';

  @override
  String get purchaseStateWished => '願望';

  @override
  String get purchaseStateOrdered => '已訂購';

  @override
  String get purchaseStateArrived => '已到貨';

  @override
  String get purchaseStateOwned => '已擁有';

  @override
  String get markAsPurchased => '標記為已購買';

  @override
  String get moveToOwnedFolder => '移到已擁有資料夾';

  @override
  String get addToWishlist => '加入願望清單';

  @override
  String get currencyKrw => '韓元 (KRW)';

  @override
  String get currencyUsd => '美元 (USD)';

  @override
  String get currencyJpy => '日圓 (JPY)';

  @override
  String get currencyEur => '歐元 (EUR)';

  @override
  String get currencyCny => '人民幣 (CNY)';

  @override
  String get tapToChangeCurrency => '點擊切換貨幣';

  @override
  String get categoryFigure => '公仔';

  @override
  String get categoryPlush => '絨毛玩偶';

  @override
  String get categoryPoster => '海報';

  @override
  String get categoryCard => '卡片';

  @override
  String get categoryBadge => '徽章';

  @override
  String get categoryKeyring => '鑰匙圈';

  @override
  String get categorySticker => '貼紙';

  @override
  String get categoryStandee => '立牌';

  @override
  String get categoryPhotoCard => '小卡';

  @override
  String get categoryArtBook => '畫集';

  @override
  String get categoryClothing => '服飾';

  @override
  String get categoryAccessory => '飾品';

  @override
  String get categoryOther => '其他';

  @override
  String get totalGoodsCount => '全部商品';

  @override
  String get totalSpending => '購買花費';

  @override
  String get exportCsv => '匯出CSV';

  @override
  String get csvExportedMessage => '商品清單已儲存為CSV。';

  @override
  String get csvExportFailed => 'CSV匯出失敗。';

  @override
  String get characterChartTitle => '依角色的商品數';

  @override
  String get categoryChartTitle => '依分類的商品數';

  @override
  String get noChartData => '目前沒有可顯示的資料。';

  @override
  String get autocompleteHint => '搜尋既有項目或新增輸入';

  @override
  String get addNewValue => '新增';

  @override
  String get releaseDateLabel => '發售日';

  @override
  String get characterNameLabel => '角色';

  @override
  String get selectDate => '選擇日期';

  @override
  String get backupStatusLoggedOut => '登入後可查看備份狀態。';

  @override
  String get backupStatusGoogle => '可使用個人Google Drive備份。';

  @override
  String get backupStatusLocal => '一般帳號的雲端備份將於稍後支援。';

  @override
  String get googleUnsupported => '目前平台不支援Google登入。';

  @override
  String get googleNotConfigured => 'Google登入設定尚未完成。';

  @override
  String get googleConfigError =>
      'Google登入設定未完成或認證失敗。請檢查Android的套件名稱與SHA-1、iOS的Client ID與URL Scheme。';

  @override
  String get googleInitializing => '正在初始化Google登入。';

  @override
  String get googleBackupEnabled => '使用Google帳號登入後即可載入資料並準備Google Drive備份。';

  @override
  String get googleAccountIdLocked => 'Google登入帳號無法修改ID。';

  @override
  String get accountIdHelp => '僅可使用字母與數字。';

  @override
  String get tagHelp => '僅可使用字母與數字,不支援空格。';

  @override
  String get profileSaveError => '無法儲存個人資料。請確認標籤與ID格式。';

  @override
  String get todayRecommendation => '今日推薦';

  @override
  String get close => '關閉';

  @override
  String get cameraCapture => '用相機拍攝';

  @override
  String get chooseFromLibrary => '從相簿選擇';

  @override
  String get editProfile => '編輯個人資料';

  @override
  String get displayName => '暱稱';

  @override
  String get accountId => '帳號ID';

  @override
  String get tag => '標籤';

  @override
  String get cancel => '取消';

  @override
  String get save => '儲存';

  @override
  String get login => '登入';

  @override
  String get loginWithGoogle => '使用Google登入';

  @override
  String get signOut => '登出';

  @override
  String get theme => '主題';

  @override
  String get darkMode => '深色模式';

  @override
  String get pushEnabled => '接收通知';

  @override
  String get support => '聯絡客服';

  @override
  String get homeSectionBanner => '推薦';

  @override
  String get homeSectionNews => '公告';

  @override
  String get homeBadgeShowcase => '徽章展示';

  @override
  String get noEquippedBadges => '尚未裝備任何徽章。';

  @override
  String get folderCountLabel => '資料夾';

  @override
  String get goodsCountLabel => '商品';

  @override
  String get badgeCountLabel => '徽章';

  @override
  String get inquiryCategoryGeneral => '一般諮詢';

  @override
  String get inquiryCategoryBug => 'Bug回報';

  @override
  String get inquiryCategoryAccount => '帳號諮詢';

  @override
  String get inquiryCategoryPayment => '付款諮詢';

  @override
  String get inquiryCategoryFeature => '功能建議';

  @override
  String get inquiryCategoryLabel => '諮詢分類';

  @override
  String get inquiryTitleLabel => '標題';

  @override
  String get inquiryTitleRequired => '請輸入標題。';

  @override
  String get inquiryContentLabel => '諮詢內容';

  @override
  String get inquiryContentRequired => '請輸入諮詢內容。';

  @override
  String get supportFormHeader => '撰寫客服信件';

  @override
  String get supportFormDescription => '撰寫內容後,系統會開啟寄至deokivecs@gmail.com的郵件草稿。';

  @override
  String get openMailComposer => '開啟郵件草稿';

  @override
  String get mailLaunchFailed => '無法開啟郵件應用程式,請確認應用程式設定。';

  @override
  String get mailComposeOpened => '郵件草稿已開啟,送出即可提交諮詢。';

  @override
  String get myInquiries => '我的諮詢';

  @override
  String get noInquiries => '尚未提交任何諮詢。';

  @override
  String get inquiryAnswered => '已回覆';

  @override
  String get inquiryPending => '等待回覆';

  @override
  String get inquiryDetailTitle => '諮詢詳細';

  @override
  String get adminAnswer => '管理員回覆';

  @override
  String get noAnswerYet => '尚未收到回覆。';

  @override
  String get newsDetailTitle => '公告詳細';

  @override
  String get noNewsPosts => '目前沒有已發布的內容。';

  @override
  String get authLoginTab => '登入';

  @override
  String get authSignupTab => '註冊';

  @override
  String get authNicknameLabel => '暱稱';

  @override
  String get authPasswordLabel => '密碼';

  @override
  String get authPasswordConfirmLabel => '確認密碼';

  @override
  String get authKeepSignedIn => '保持登入';

  @override
  String get authForgotPassword => '忘記密碼';

  @override
  String get authForgotPasswordEnterId => '已註冊的帳號ID';

  @override
  String get authCompleteSignup => '完成註冊';

  @override
  String get authMsgIdPasswordRequired => '請輸入帳號ID與密碼。';

  @override
  String get authMsgIdInvalidChars => '帳號ID只能使用字母與數字。';

  @override
  String get authMsgNicknameRequired => '請輸入暱稱。';

  @override
  String get authMsgPasswordMismatch => '確認密碼不一致。';

  @override
  String get authMsgPasswordTooShort => '密碼必須至少6個字元。';

  @override
  String get authMsgIdTaken => '此ID已被使用。';

  @override
  String get authMsgLoginFailed => '帳號資訊不正確。';

  @override
  String get authMsgIdEmptyOnReset => '請輸入帳號ID。';

  @override
  String authMsgResetSent(String id) {
    return '$id 帳號的密碼找回功能稍後開放。';
  }

  @override
  String authSignupNoticeTagPrefix(String tag) {
    return '首個標籤為 $tag。';
  }

  @override
  String get authSignupNoticeTagBody =>
      '註冊順序會在 @deokive 後加上編號,稍後可在設定中修改。標籤只能使用字母與數字。';

  @override
  String get authSignupNoticeBackup =>
      '一般註冊資訊儲存於本機資料庫。一般帳號的雲端備份有限制,Google Drive備份預計提供給Google登入帳號使用。';

  @override
  String get raidTab => '巡遊';

  @override
  String get mapTab => '地圖';

  @override
  String get editAccountTag => '編輯帳戶標籤';

  @override
  String get invalidAccountTag =>
      '請輸入 2–20 個英文字母、數字或底線。admin 和帶數字的 Deokive 標籤為保留標籤。';

  @override
  String get accountTagTaken => '該標籤已被使用。';

  @override
  String get accountTagUnavailable => '無法取得帳戶標籤。';

  @override
  String get retry => '重試';

  @override
  String get confirm => '確定';

  @override
  String get continueAction => '繼續';

  @override
  String get calendarCreate => '新增行程';

  @override
  String get calendarEdit => '編輯行程';

  @override
  String get calendarEventName => '行程名稱';

  @override
  String get calendarStart => '開始';

  @override
  String get calendarEnd => '結束';

  @override
  String get chooseColor => '選擇顏色';

  @override
  String get memo => '備註';

  @override
  String get calendarNameRequired => '請輸入行程名稱。';

  @override
  String get calendarEndAfterStart => '結束時間必須晚於開始時間。';

  @override
  String get calendarLoginRequired => '登入後才能新增行程。';

  @override
  String get calendarEmpty => '暫無行程。';

  @override
  String get calendarDelete => '刪除行程';

  @override
  String get calendarDeletePrompt => '刪除此行程嗎？刪除後無法復原。';

  @override
  String get deleteAction => '刪除';

  @override
  String get avatarTitle => '自訂頭像';

  @override
  String get avatarBackground => '背景';

  @override
  String get avatarBody => '身體';

  @override
  String get avatarHair => '髮型';

  @override
  String get avatarOutfit => '服裝';

  @override
  String get avatarAccessory => '配飾';

  @override
  String get avatarSkinTone => '膚色';

  @override
  String get avatarHairColor => '髮色';

  @override
  String get avatarUnset => '未設定';

  @override
  String get avatarMasculine => '男性';

  @override
  String get avatarFeminine => '女性';

  @override
  String get avatarBob => '蘑菇短髮';

  @override
  String get avatarAntlers => '馴鹿髮箍';

  @override
  String get avatarNose => '馴鹿鼻子';

  @override
  String get avatarBag => '包包';

  @override
  String get avatarRibbon => '紅絲帶';

  @override
  String get colorBasic => '預設';

  @override
  String get colorLight => '淺色';

  @override
  String get colorPeach => '杏色';

  @override
  String get colorTan => '小麥色';

  @override
  String get colorBrown => '棕色';

  @override
  String get colorBlue => '藍色';

  @override
  String get colorPurple => '紫色';

  @override
  String get colorPink => '粉色';

  @override
  String get colorBlack => '黑色';

  @override
  String get colorCamel => '駝色';

  @override
  String get colorMint => '薄荷色';

  @override
  String get deviceBackupTitle => '備份和裝置移轉';

  @override
  String get deviceBackupDescription =>
      '無需登入即可移轉商品、資料夾、照片、個人行程及支出紀錄。在接收裝置上以裝置模式開始，再於此畫面選取備份檔案，即可同時還原暱稱和個人資料樣式。請妥善保管備份檔案。';

  @override
  String get deviceBackupSave => '儲存備份檔案';

  @override
  String get deviceBackupShare => '傳送到另一部裝置';

  @override
  String get deviceBackupRestore => '從備份還原';

  @override
  String get deviceBackupReplace =>
      '此操作會取代目前裝置上的紀錄及裝置模式下可還原的個人資料。如要保留現有資料，請先儲存一份備份。';

  @override
  String get deviceBackupFileSaved => '已儲存備份檔案。';

  @override
  String get deviceBackupInvalidFile => '請選擇有效的 Deokive 備份檔案。';

  @override
  String get deviceBackupError => '備份操作未完成。請檢查檔案和可用空間。如要還原舊線上備份，請檢查網路連線。';

  @override
  String get deviceBackupRecoverLegacy => '還原舊線上備份';

  @override
  String get cloudBackup => '帳戶備份';

  @override
  String get cloudKakao => '使用 Kakao 繼續';

  @override
  String get cloudGoogle => '使用 Google 繼續';

  @override
  String get cloudCreateProfile => '建立 Deokive 個人資料';

  @override
  String get cloudNickname => 'Deokive 暱稱';

  @override
  String get cloudNicknameHelp => '請使用韓文、英文字母、數字或底線。';

  @override
  String get cloudSaveProfile => '儲存個人資料';

  @override
  String get cloudUpload => '將此裝置的資料儲存到雲端';

  @override
  String get cloudDownload => '從雲端還原到此裝置';

  @override
  String get cloudSignOut => '登出雲端帳戶';

  @override
  String get cloudNeedsHttps => '請透過 HTTPS 開啟網頁應用程式以登入帳戶。';

  @override
  String get cloudIntro => '周邊、資料夾、相片、個人行程與支出紀錄會自動儲存到你的帳戶。';

  @override
  String get cloudQuotaTitle => '已達免費儲存上限';

  @override
  String get cloudQuotaBody => '無法儲存帳戶個人資料。裝置紀錄和備份檔案仍可使用。';

  @override
  String get cloudConflictTitle => '其他裝置已更新備份';

  @override
  String get cloudConflictBody => '備份已在其他裝置上變更。請在設定的帳戶選單中檢查。';

  @override
  String get cloudConnectionError => '無法連接雲端';

  @override
  String get cloudConnectionHelp => '請檢查專案設定與網路連線。';

  @override
  String get cloudActionError => '無法完成操作';

  @override
  String get cloudActionHelp => '請檢查登入狀態與網路連線。';

  @override
  String get cloudGoogleUnavailable => '目前不支援';

  @override
  String get cloudGoogleAlternative => '你可以使用 Kakao 登入。';

  @override
  String get cloudSavePrompt => '儲存到雲端嗎？';

  @override
  String get cloudFirstSave => '將此裝置的周邊、資料夾、個人行程與支出紀錄儲存到帳戶。';

  @override
  String get cloudReplaceBackup => '使用此裝置的資料取代帳戶先前的備份。';

  @override
  String get cloudSaved => '已儲存到雲端。';

  @override
  String get cloudNoBackup => '找不到備份';

  @override
  String get cloudNoBackupHelp => '請先從其他裝置儲存到雲端。';

  @override
  String get cloudRestorePrompt => '還原雲端備份嗎？';

  @override
  String get cloudReplaceDevice => '使用帳戶備份取代此裝置的周邊、資料夾、個人行程與支出紀錄。';

  @override
  String get cloudRestored => '已將備份還原到此裝置。';

  @override
  String get deletePostTitle => '刪除貼文';

  @override
  String deleteSelectedPosts(int count) {
    return '刪除選取的 $count 篇貼文嗎？此操作無法復原。';
  }

  @override
  String deletePostNamed(String title) {
    return '刪除「$title」嗎？此操作無法復原。';
  }

  @override
  String get deletePostPrompt => '刪除這篇貼文嗎？';

  @override
  String get deleteTradeTitle => '刪除交易貼文';

  @override
  String get deleteTradePrompt => '刪除這篇交易貼文嗎？';

  @override
  String get catalogAddConfirm => '將此周邊加入收藏嗎？';

  @override
  String get moveToFolderPrompt => '要移到哪個資料夾？';

  @override
  String get deleteGoodsTitle => '刪除周邊';

  @override
  String deleteGoodsPrompt(int count) {
    return '刪除 $count 件周邊嗎？';
  }

  @override
  String get unlinkDeviceTitle => '解除裝置資料連結';

  @override
  String get unlinkDevicePrompt => '解除此裝置的暱稱連結嗎？裝置中的周邊資料會保留。';

  @override
  String get newCommentNotice => '新留言';

  @override
  String get informationTab => '資訊';

  @override
  String get informationBoard => '資訊列表';

  @override
  String get informationArchive => '資訊收藏';

  @override
  String get informationAllGenres => '全部';

  @override
  String get informationChiikawa => '吉伊卡哇';

  @override
  String get informationPokemon => '寶可夢';

  @override
  String get informationFigures => '模型公仔';

  @override
  String get informationLottery => '抽賞';

  @override
  String get informationOther => '其他';

  @override
  String get informationEmpty => '暫無資訊。';

  @override
  String get informationArchiveEmpty => '暫無收藏資訊。';

  @override
  String get informationLike => '按讚';

  @override
  String get informationUnlike => '取消按讚';

  @override
  String get informationViews => '瀏覽次數';

  @override
  String get informationSave => '收藏資訊';

  @override
  String get informationUnsave => '取消收藏';

  @override
  String get informationSource => '來源';

  @override
  String get ledgerTab => '帳本';

  @override
  String get ledgerMonthlyTotal => '本月支出';

  @override
  String get ledgerEmpty => '本月暫無支出紀錄。';

  @override
  String get ledgerAdd => '新增支出';

  @override
  String get ledgerEdit => '編輯支出';

  @override
  String get ledgerTitle => '支出項目';

  @override
  String get ledgerAmount => '金額';

  @override
  String get ledgerCurrency => '幣別';

  @override
  String get ledgerDate => '支出日期';

  @override
  String get ledgerInvalidAmount => '請輸入該幣別的有效金額。';

  @override
  String get ledgerTitleRequired => '請輸入支出項目。';

  @override
  String get ledgerGoods => '周邊購買';

  @override
  String get ledgerManual => '手動紀錄';

  @override
  String get ledgerUndated => '未填寫購買日期';

  @override
  String get ledgerDeletePrompt => '刪除此支出嗎？';

  @override
  String get homeBrand => 'Duckchive';

  @override
  String get homeCollected => '收藏周邊總數';

  @override
  String get homeFolderCount => '資料夾總數';

  @override
  String get homeBadgeCount => '徽章總數';

  @override
  String get homeCollectorTitle => '新手收藏家';

  @override
  String get homeDisplayCase => '我的周邊展示櫃';

  @override
  String get homeDecorate => '布置展示櫃';

  @override
  String get homeShowcaseDone => '完成';

  @override
  String get homeShowcaseHint => '點擊更換，長按拖曳可排序。';

  @override
  String get homeChooseGood => '選擇周邊';

  @override
  String get homeGoodSearch => '搜尋我的周邊';

  @override
  String get homeEmptySlot => '空展位';

  @override
  String get homeUnslot => '移出展示櫃';

  @override
  String get homeNoGoods => '暫無可展示的周邊。';

  @override
  String get homeCustomizeProfile => '裝飾個人資料';

  @override
  String get homeProfileSkin => '個人資料背景';

  @override
  String get homeAvatarFrame => '頭像邊框';

  @override
  String get homeCosmeticDefault => '預設';

  @override
  String get homeCosmeticRipple => '漣漪';

  @override
  String get homeCosmeticAurora => '極光';

  @override
  String get homeCosmeticHalo => '光環';

  @override
  String get homeCosmeticDoubleRing => '雙環';

  @override
  String get homeCosmeticApplied => '已套用';

  @override
  String get homeCosmeticOwned => '已解鎖';

  @override
  String get homeShareProfile => '分享個人資料卡';

  @override
  String get homeShareImage => '分享圖片';

  @override
  String get homeShareError => '無法建立或分享個人資料圖片。';

  @override
  String get homeCatalog => '周邊資料庫';

  @override
  String get homeOpenCatalog => '開啟資料庫';

  @override
  String get homeCatalogHint => '搜尋並加入收藏或願望清單';

  @override
  String get homeOpenStats => '查看收藏統計';

  @override
  String get informationNoticeCategory => '公告';

  @override
  String get informationSearchHint => '搜尋貼文';

  @override
  String get informationSort => '排序';

  @override
  String get informationNewest => '最新優先';

  @override
  String get informationOldest => '最早優先';

  @override
  String get informationWriteNotice => '撰寫公告';

  @override
  String get informationEditNotice => '編輯公告';

  @override
  String get informationPublish => '發布';

  @override
  String get informationNoticeTitle => '標題';

  @override
  String get informationNoticeBody => '內文';

  @override
  String get informationAttachPhoto => '附上照片';

  @override
  String get informationImageTooLarge => '請選擇 2 MB 以下的照片。';

  @override
  String get informationImageError => '無法開啟照片。';

  @override
  String get informationNoticeRequired => '請輸入標題及內文。';

  @override
  String get informationPublishError => '無法發布公告，請檢查管理員帳號與伺服器連線。';

  @override
  String get folderPurchaseCost => '購買費用';

  @override
  String get folderPurchaseEmpty => '本月沒有購買紀錄。';

  @override
  String get folderPurchaseUndated => '購買日期未填寫';

  @override
  String get cloudAccountTitle => '帳號';

  @override
  String get cloudSyncSaving => '正在儲存帳戶個人資料…';

  @override
  String get cloudSyncReady => '個人資料會自動同步到帳號，紀錄儲存在目前裝置。';

  @override
  String get cloudSyncPending => '無法同步帳戶個人資料。裝置紀錄仍可使用。';

  @override
  String get cloudReload => '重新載入已儲存的紀錄';

  @override
  String get cloudReloadWarning => '要捨棄未儲存的變更並從伺服器重新載入紀錄嗎？';

  @override
  String get catalogCollectionDestination => '我的周邊';

  @override
  String get catalogAddToChosenFolder => '加入所選資料夾';

  @override
  String catalogDestinationBatchAction(String label, int count) {
    return '$label（$count件）';
  }

  @override
  String get catalogOriginalName => '原商品名稱（機器翻譯）';

  @override
  String get catalogReferenceImage => '系列參考圖片';

  @override
  String get catalogProductPhotoPending => '單品圖片待確認';

  @override
  String get folderIconStorage => '收納';

  @override
  String get folderIconGoods => '周邊';

  @override
  String get folderIconMood => '氛圍';

  @override
  String get folderIconAlbum => '相簿';

  @override
  String get folderIconStatus => '狀態';

  @override
  String get folderIconSchedule => '行程';

  @override
  String get folderIconPlaces => '地點';

  @override
  String get folderIconInterests => '興趣';

  @override
  String get folderIconCharacters => '角色';

  @override
  String get folderColorRose => '玫瑰色 / 紅色 / 粉色';

  @override
  String get folderColorPeach => '蜜桃色 / 橙色 / 黃色';

  @override
  String get folderColorSand => '沙色 / 暖中性色';

  @override
  String get folderColorOlive => '橄欖色 / 綠色';

  @override
  String get folderColorMint => '薄荷色 / 藍綠色 / 青色';

  @override
  String get folderColorSky => '天藍色 / 藍色';

  @override
  String get folderColorIndigo => '靛藍色 / 紫羅蘭色 / 紫色';

  @override
  String get folderColorNeutral => '中性色';

  @override
  String get catalogPickerTitle => '搜尋周邊資料庫';

  @override
  String get catalogNameInput => '周邊名稱 *';

  @override
  String get catalogNameHint => '輸入名稱或在公開資料庫中搜尋';

  @override
  String get catalogNameRequired => '請輸入周邊名稱。';

  @override
  String get catalogPickerSearch => '依名稱、角色、作品或店家搜尋';

  @override
  String get catalogPickerPrompt => '可依已有周邊的名稱或角色搜尋。';

  @override
  String get catalogPickerEmpty => '沒有搜尋結果。你可以手動輸入名稱。';

  @override
  String catalogPickerCount(int count) {
    return '$count 筆搜尋結果';
  }

  @override
  String catalogPickerOwned(int count) {
    return '已擁有 $count 件';
  }
}
