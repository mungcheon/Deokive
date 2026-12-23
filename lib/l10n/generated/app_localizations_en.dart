// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get goodsDetailTitle => 'Goods details';

  @override
  String get goodsNameLabel => 'Name';

  @override
  String get goodsSeriesLabel => 'Series';

  @override
  String get goodsCategoryLabel => 'Category';

  @override
  String get goodsStatusLabel => 'Condition';

  @override
  String get goodsQuantityLabel => 'Quantity';

  @override
  String get goodsListPrice => 'List price';

  @override
  String get goodsPaidPrice => 'Purchase price';

  @override
  String get goodsPriceCompare => 'Price comparison';

  @override
  String get goodsPurchaseDateLabel => 'Purchase date';

  @override
  String get goodsMaker => 'Manufacturer';

  @override
  String get goodsMemo => 'Notes';

  @override
  String get goodsAtListPrice => 'Bought at list price';

  @override
  String goodsPriceSaved(String amount, String rate) {
    return 'Saved $amount ($rate%)';
  }

  @override
  String goodsPriceOver(String amount, String rate) {
    return 'Over list price by $amount ($rate%)';
  }

  @override
  String goodsConvertedListPrice(String amount) {
    return ' (converted list price: $amount)';
  }

  @override
  String get goodsMovedToFolder => 'Moved to your collection.';

  @override
  String get goodsImported => 'Added from the catalog';

  @override
  String goodsImportedSource(String source) {
    return 'Source: $source';
  }

  @override
  String get settingsTermsBody =>
      'Deokive terms of service (summary)\n\n1. Purpose\nDeokive is a personal archive for recording and organizing merchandise collections.\n\n2. Accounts and responsibility\nUsers are responsible for managing their connection information, such as nicknames and device information, and for problems caused by their own negligence.\n\n3. Content\nUsers are responsible for the posts, comments, and images they write or upload. Deokive processes this data only as needed to provide the service.\n\n4. Prohibited conduct\nInfringing on others’ rights, posting illegal content, and disrupting the service are prohibited.\n\n5. Changes to the terms\nChanges will be communicated through a notice or update.';

  @override
  String get settingsPrivacyBody =>
      'Deokive privacy policy (summary)\n\n1. Data collected\n• Device and profile: device identifier, nickname, and optional profile image\n• Personal archive: merchandise and folder details, private schedules, notes, and images entered by the user\n• Shared data: board posts, comments, likes, view records, administrator notices and information posts, and shared schedules\n• Optional: some basic profile information provided by Google when you link a Google account\n\n2. How the data is used\n• Provide web app features and maintain the archive on each device\n• Synchronize board activity, shared schedules, and notices\n• Support administration, respond to inquiries, and handle basic errors\n\n3. Where data is stored\n• Most personal data, including collections, folders, and private schedules, stays in this device’s browser storage.\n• Data shared between users, such as posts, comments, likes, view records, nicknames, device identifiers, administrator posts, and shared schedules, may be stored on a server.\n• Automatic cloud backup is currently unavailable.\n\n4. Sharing with third parties\nUser data is neither sold nor shared at our discretion unless required by law.\n\n5. User rights\n• Users can change their nickname, disconnect a device, and delete local browser data.\n• Personal data stored only locally may be unrecoverable after browser data is deleted or the device is replaced.\n\n6. Offline use\n• Some screens and personal data may be available offline through the device cache.\n• Offline changes may take time to appear in features that need a server connection.\n\nContact: deokivecs@gmail.com\n\nWishlist sharing temporarily stores selected names, catalog image paths and optional photo thumbnails on Supabase. Anyone with the link can view them until sharing is stopped or expires (up to 24 hours).';

  @override
  String get settingsNotice => 'Information';

  @override
  String get paletteZeroTwo => 'Zero Two Pink';

  @override
  String get palettePikachu => 'Pikachu Yellow';

  @override
  String get paletteMidoriya => 'Midoriya Green';

  @override
  String get paletteMiku => 'Miku Mint';

  @override
  String get paletteHoshino => 'Hoshino Purple';

  @override
  String get paletteKillua => 'Killua White';

  @override
  String get paletteHachiware => 'Hachiware Blue';

  @override
  String get paletteKotori => 'Kotori Beige';

  @override
  String get collectionManualHint => 'Touch and hold an item to move it.';

  @override
  String get collectionNameRequired => 'Enter a folder name.';

  @override
  String get collectionReservedName =>
      'Choose a name other than Wishlist or Favorites.';

  @override
  String get collectionEditFolder => 'Edit goods folder';

  @override
  String get collectionEditGroup => 'Edit folder group';

  @override
  String get collectionCreateFolder => 'Create goods folder';

  @override
  String get collectionCreateGroup => 'Create folder group';

  @override
  String get collectionNewFolder => 'New goods folder';

  @override
  String get collectionNewGroup => 'New folder group';

  @override
  String get collectionFolderName => 'Folder name';

  @override
  String get collectionGroupName => 'Group name';

  @override
  String get collectionCreate => 'Create';

  @override
  String get collectionIcon => 'Icon';

  @override
  String get collectionColor => 'Color';

  @override
  String get collectionFolderPreview => 'Goods folder preview';

  @override
  String get collectionGroupPreview => 'Folder group preview';

  @override
  String get catalogSearch => 'Search by name, series, character, or barcode';

  @override
  String get catalogClearSearch => 'Clear search';

  @override
  String get wishShare => 'Share wishlist';

  @override
  String get wishInfo =>
      'Anyone with the link or QR code can see the selected names and images. Later edits won’t appear.';

  @override
  String get wishDuration => 'Share for';

  @override
  String wishHours(Object hours) {
    return '$hours h';
  }

  @override
  String get wishPhotos => 'Include uploaded photos';

  @override
  String get wishPhotoNote =>
      'Only the first photo of each item is shared as a thumbnail.';

  @override
  String wishPreview(Object count) {
    return 'Items to share ($count)';
  }

  @override
  String get wishPublish => 'Create link';

  @override
  String wishUntil(Object time) {
    return 'Available until $time';
  }

  @override
  String get wishStop => 'Stop sharing';

  @override
  String get wishCopy => 'Copy link';

  @override
  String get wishCopied => 'Link copied.';

  @override
  String get wishSend => 'Share link';

  @override
  String get wishClosed => 'This link has expired or is invalid.';

  @override
  String get wishUnavailable => 'Temporary sharing hasn’t been set up yet.';

  @override
  String get wishError =>
      'Couldn’t reach the sharing service. Please try again.';

  @override
  String get wishLimit =>
      'Share up to 500 items. Select fewer items or turn off uploaded photos.';

  @override
  String get wishEmpty => 'Add items to your wishlist first.';

  @override
  String get wishHint => 'Share temporarily by link or QR code';

  @override
  String get wishSaveWarning =>
      'Stopping sharing won’t remove saved images or screenshots.';

  @override
  String get catalogAll => 'All';

  @override
  String catalogCategoryIncluded(Object category) {
    return '$category included';
  }

  @override
  String catalogCategoryExcluded(Object category) {
    return '$category excluded';
  }

  @override
  String get catalogMultiSelect => 'Select multiple';

  @override
  String catalogSelected(int count) {
    return '$count selected';
  }

  @override
  String get catalogCancelSelection => 'Cancel selection';

  @override
  String catalogAddSelected(int count) {
    return 'Add $count selected';
  }

  @override
  String get catalogAdd => 'Add';

  @override
  String get catalogAdding => 'Adding…';

  @override
  String get catalogAddOwned => 'Add to collection';

  @override
  String catalogOwnedCount(int count) {
    return '$count in your collection';
  }

  @override
  String catalogAlreadyOwned(int count) {
    return 'You already have $count in your collection. You can still add another.';
  }

  @override
  String get catalogPickFolder =>
      'Choose a folder in the next step. The top folder is selected by default.';

  @override
  String catalogDefaultFolder(String folder) {
    return '“$folder” is selected as the default destination.';
  }

  @override
  String get catalogNoResults => 'No search results';

  @override
  String get catalogTryAnother =>
      'Try a shorter search or a different category.';

  @override
  String get catalogDestinationHeader => 'Save catalog item';

  @override
  String catalogBatchDestinationHeader(int count) {
    return 'Save $count items';
  }

  @override
  String get catalogDestinationHint =>
      'Save owned goods in a folder and wanted goods in your wishlist.';

  @override
  String get catalogDestinationFolder => 'Folder to save in';

  @override
  String get catalogChooseFolder => 'Choose a folder';

  @override
  String catalogSavedTo(String folder) {
    return 'Save to $folder';
  }

  @override
  String get catalogViewFolder => 'View folder';

  @override
  String catalogSavedGood(String name, String folder) {
    return 'Added $name to $folder.';
  }

  @override
  String catalogSavedBatch(int count, String folder) {
    return 'Added $count items to $folder.';
  }

  @override
  String get catalogImportFailed => 'Could not add the catalog item.';

  @override
  String get catalogNoFolders => 'Create a folder before adding goods.';

  @override
  String get catalogDuplicateTitle => 'Already in your collection';

  @override
  String get catalogDuplicateConfirm =>
      'Some items are already in your collection. Add the selected items?';

  @override
  String get settingsNickname => 'Set nickname';

  @override
  String get settingsUnlink => 'Disconnect device';

  @override
  String get settingsUnlinked =>
      'Device disconnected. Local data stays on this device.';

  @override
  String get settingsPalette => 'Color palette';

  @override
  String get settingsTextSize => 'Text size';

  @override
  String get settingsFont => 'Font';

  @override
  String get settingsSmall => 'Small';

  @override
  String get settingsMedium => 'Medium';

  @override
  String get settingsLarge => 'Large';

  @override
  String get settingsDefaultFont => 'Pretendard (default)';

  @override
  String get settingsTerms => 'Terms of service';

  @override
  String get settingsPrivacy => 'Privacy policy';

  @override
  String get settingsLicenses => 'Licenses and copyright';

  @override
  String get settingsVersion => 'App version';

  @override
  String get settingsGoogleLink => 'Link Google account';

  @override
  String get settingsGoogleHint => 'Access the same account with Google';

  @override
  String get settingsAdjustPhoto => 'Adjust profile photo';

  @override
  String get settingsPhotoHint =>
      'Drag to center the photo and use the slider to adjust the zoom.';

  @override
  String get settingsZoom => 'Zoom';

  @override
  String get settingsApply => 'Apply';

  @override
  String get settingsNicknameLimit => 'Up to 15 characters';

  @override
  String get settingsAdminNickname => 'The administrator nickname is fixed.';

  @override
  String get settingsLicenseIntro =>
      'Deokive uses its own code alongside Flutter and other third-party packages.';

  @override
  String get settingsLicenseTitle => 'Deokive licenses';

  @override
  String get settingsCopyright => 'Copyright';

  @override
  String get settingsOpenSource => 'Open-source components';

  @override
  String get settingsLicenseHint =>
      'Use the button below to read the full open-source licenses.';

  @override
  String get settingsLicenseButton => 'View all open-source notices';

  @override
  String get collectionTitle => 'Collection';

  @override
  String get collectionFavorites => 'Favorites';

  @override
  String get collectionFavoriteRemove => 'Remove from favorites';

  @override
  String collectionItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String collectionChildCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subfolders',
      one: '$count subfolder',
    );
    return '$_temp0';
  }

  @override
  String collectionSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String collectionItemQuantity(int count) {
    return 'Quantity: $count';
  }

  @override
  String get collectionSearch => 'Search goods';

  @override
  String get collectionSearchAll => 'Search all goods';

  @override
  String get collectionSearchHint => 'Search by name, series, or barcode';

  @override
  String get collectionSearchEmpty => 'No matching goods.';

  @override
  String get collectionSearchInstructions =>
      'Enter keywords to find goods in your collection.';

  @override
  String get collectionNoFolder => 'No folder';

  @override
  String get collectionAddGoods => 'Add goods';

  @override
  String get collectionAddFolder => 'Create folder';

  @override
  String get collectionAddGroup => 'Create folder group';

  @override
  String get collectionSort => 'Sort';

  @override
  String get collectionGoodsSort => 'Sort goods';

  @override
  String get collectionCustomSort => 'Custom order';

  @override
  String get collectionSelect => 'Select';

  @override
  String get collectionSelectAll => 'Select all';

  @override
  String get collectionAllSelected => 'All selected';

  @override
  String get collectionDeselectAll => 'Deselect all';

  @override
  String get collectionMove => 'Move';

  @override
  String get collectionMoveFolder => 'Move to folder';

  @override
  String get collectionDestination => 'Destination folder';

  @override
  String get collectionNoDestination => 'No destination folders available.';

  @override
  String get collectionDeleteFolder => 'Delete folder';

  @override
  String collectionDeleteFolderPrompt(String folder) {
    return 'Delete the folder “$folder”?';
  }

  @override
  String get collectionFolderNotEmpty => 'Empty the folder before deleting it.';

  @override
  String get collectionCannotNestGroup => 'Folder groups cannot be nested.';

  @override
  String get collectionLoginRequired => 'Sign in to add folders or goods.';

  @override
  String get collectionEmpty => 'No goods yet.';

  @override
  String get collectionGroupEmpty => 'No goods yet. Tap + to add them.';

  @override
  String get collectionExportEmpty => 'There are no goods to export.';

  @override
  String get collectionMore => 'More options';

  @override
  String get collectionEdit => 'Edit';

  @override
  String get collectionGroupGoods => 'Goods in this group';

  @override
  String get collectionListView => 'List view';

  @override
  String get collectionGridView => 'Grid view';

  @override
  String get collectionNoDetails => 'No details';

  @override
  String get badgeCollectionTitle => 'Badge collection';

  @override
  String get badgeEquippedTitle => 'Equipped badges';

  @override
  String badgeEquippedCount(int count, int total) {
    return '$count/$total equipped';
  }

  @override
  String badgeEarnedCount(int count, int total) {
    return '$count/$total earned';
  }

  @override
  String get badgeCollectionCategory => 'Collection badges';

  @override
  String get badgeSpendingCategory => 'Spending badges';

  @override
  String get badgeOrganizingCategory => 'Organization badges';

  @override
  String badgeEquipLimit(int count) {
    return 'You can equip up to $count badges.';
  }

  @override
  String get badgeEquippedStatus => 'Equipped';

  @override
  String get badgeTapToEquip => 'Tap to equip';

  @override
  String get badgeLocked => 'Locked';

  @override
  String get badgeBackgroundLocked =>
      'The highest unlocked background is shown while this one is locked.';

  @override
  String badgeRegisterGoods(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '$count item',
    );
    return 'Register $_temp0';
  }

  @override
  String badgeSpendAmount(String amount) {
    return 'Record at least $amount in total spending';
  }

  @override
  String get settingsGoogleUnlink => 'Unlink Google account';

  @override
  String get settingsUnlinkAction => 'Unlink';

  @override
  String get settingsGoogleLinked => 'Linked';

  @override
  String get settingsGoogleLinking => 'Linking…';

  @override
  String get settingsGoogleLinkAction => 'Link a Google account';

  @override
  String get settingsGoogleSuccess => 'Google account linked.';

  @override
  String get settingsGoogleUnlinked => 'Google account unlinked.';

  @override
  String get settingsGoogleUnlinkHint =>
      'Unlinking disables Google sign-in for this account. You can still sign in with your nickname.';

  @override
  String get settingsGoogleLinkedHint =>
      'Nickname and Google sign-in use the same account, including your profile and board history.';

  @override
  String get settingsGoogleLinkSetup =>
      'Link Google to access the same account and data on other devices.';

  @override
  String get settingsGoogleLinkError => 'Could not link your Google account.';

  @override
  String get settingsGoogleLinkCancelled => 'Linking canceled.';

  @override
  String get settingsGoogleLinkTaken =>
      'This Google account is already linked to another account.';

  @override
  String get settingsGoogleLinkLogin =>
      'Sign in with your nickname before linking Google.';

  @override
  String get settingsGoogleLinkMissing =>
      'Account information is unavailable. Sign in again.';

  @override
  String get goodsUnopened => 'Unopened';

  @override
  String get goodsOpened => 'Opened';

  @override
  String get goodsUsed => 'Used';

  @override
  String get goodsPreorder => 'Preordered';

  @override
  String get badgeTitleCount01 => 'New Collector';

  @override
  String get badgeTitleCount02 => 'One Hand Is Not Enough';

  @override
  String get badgeTitleCount03 => 'Two Hands Are Not Enough';

  @override
  String get badgeTitleCount04 => 'Desk Takeover';

  @override
  String get badgeTitleCount05 => 'Display Case Resident';

  @override
  String get badgeTitleCount06 => 'Room-Sized Vault';

  @override
  String get badgeTitleCount07 => 'Exhibition Host';

  @override
  String get badgeTitleCount08 => 'Museum Director';

  @override
  String get badgeTitleCount09 => 'Collector Extraordinaire';

  @override
  String get badgeTitleSpend01 => 'Wallet Opener';

  @override
  String get badgeTitleSpend02 => 'Little Splurge';

  @override
  String get badgeTitleSpend03 => 'Rainy-Day Raider';

  @override
  String get badgeTitleSpend04 => 'Wallet Breaker';

  @override
  String get badgeTitleSpend05 => 'Honorary VIP';

  @override
  String get badgeTitleSpend06 => 'Payday Thief';

  @override
  String get badgeTitleSpend07 => 'Empty Account Club';

  @override
  String get badgeTitleSpend08 => 'Merch Mogul';

  @override
  String get badgeTitleSpend09 => 'There Goes the House Fund';

  @override
  String get badgeTitleOrg01 => 'First Record';

  @override
  String get badgeDescriptionOrg01 => 'Add details to at least one item';

  @override
  String get badgeTitleOrg02 => 'Folder Starter';

  @override
  String get badgeDescriptionOrg02 => 'Create at least one folder';

  @override
  String get badgeTitleOrg03 => 'Category Curator';

  @override
  String get badgeDescriptionOrg03 => 'Categorize at least 10 items';

  @override
  String get badgeTitleOrg04 => 'Information Analyst';

  @override
  String get badgeDescriptionOrg04 =>
      'Record official prices for at least 10 items';

  @override
  String get badgeTitleOrg05 => 'Basics Complete';

  @override
  String get badgeDescriptionOrg05 =>
      'Complete the basic details for at least 20 items';

  @override
  String get badgeTitleOrg06 => 'Quantity Expert';

  @override
  String get badgeDescriptionOrg06 =>
      'Record at least one item with a quantity of three or more';

  @override
  String get badgeTitleOrg07 => 'Organization Encyclopedia';

  @override
  String get badgeDescriptionOrg07 => 'Manage at least five folders';

  @override
  String get badgeTitleOrg08 => 'Sealed Goods Keeper';

  @override
  String get badgeDescriptionOrg08 => 'Record at least 10 unopened items';

  @override
  String get badgeTitleOrg09 => 'Master Organizer';

  @override
  String get badgeDescriptionOrg09 => 'Earn at least five organization badges';

  @override
  String get officialXAccounts => 'Official X accounts';

  @override
  String get officialXPost => 'Official X post';

  @override
  String officialXSource(String account) {
    return 'Source: $account';
  }

  @override
  String get officialXLoading => 'Loading post…';

  @override
  String get officialXUnavailable => 'This X post is unavailable.';

  @override
  String get officialXTranslation => 'Automatic translation';

  @override
  String get badgeEmptySlot => 'Empty slot';

  @override
  String get badgeChooseOwned => 'Choose an earned badge';

  @override
  String get badgeNoAvailable => 'No earned badges are available to equip.';

  @override
  String get badgeRemove => 'Remove badge';

  @override
  String get badgeShowcaseBackground => 'Badge showcase background';

  @override
  String get badgeBackgroundOff => 'Off';

  @override
  String get badgeBackgroundLinen => 'Linen';

  @override
  String get badgeBackgroundCloud => 'Clouds';

  @override
  String get badgeBackgroundPetal => 'Petals';

  @override
  String get badgeBackgroundWave => 'Waves';

  @override
  String get badgeBackgroundStars => 'Starlight';

  @override
  String get badgeBackgroundHint =>
      'A new badge showcase background unlocks every five levels.';

  @override
  String get deviceSignIn => 'Continue as a guest on this device';

  @override
  String get home => 'Home';

  @override
  String get board => 'Board';

  @override
  String get folders => 'Folders';

  @override
  String get calendar => 'Calendar';

  @override
  String get settings => 'Settings';

  @override
  String get homeSectionNotice => 'Notices';

  @override
  String get homeSectionGoodsNews => 'Goods News';

  @override
  String get homeSectionEvent => 'Events';

  @override
  String get boardSectionFreeTalk => 'Free Talk';

  @override
  String get boardSectionTrade => 'Trade';

  @override
  String get boardSectionEventSchedule => 'Event Schedule';

  @override
  String get boardNewPost => 'New Post';

  @override
  String get boardEmptyState => 'No posts yet.';

  @override
  String get boardComingSoon => 'Board feature is coming soon.';

  @override
  String get languageLabel => 'Language';

  @override
  String get languageHelp => 'Choose the app display language.';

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
  String get guest => 'Guest';

  @override
  String get loginRequiredAccountId => 'Login required';

  @override
  String get authGuest => 'Guest';

  @override
  String get authLocal => 'Local account';

  @override
  String get authGoogle => 'Google account';

  @override
  String get defaultFolderName => 'Default Folder';

  @override
  String get wishlistFolderName => 'Wishlist';

  @override
  String get sortByName => 'Name';

  @override
  String get sortByGoodsCount => 'Most goods';

  @override
  String get sortByPriceLow => 'Lowest price';

  @override
  String get sortByPriceHigh => 'Highest price';

  @override
  String get sortBySeries => 'Series';

  @override
  String get sortByCharacter => 'Character';

  @override
  String get sortByCategory => 'Category';

  @override
  String get sortByNewestPurchase => 'Newest purchase';

  @override
  String get sortByOldestPurchase => 'Oldest purchase';

  @override
  String get sortByNewestRelease => 'Newest release';

  @override
  String get sortByOldestRelease => 'Oldest release';

  @override
  String get sortByQuantity => 'Most quantity';

  @override
  String get sortByFavorites => 'Favorites first';

  @override
  String get purchaseStateWished => 'Wished';

  @override
  String get purchaseStateOrdered => 'Ordered';

  @override
  String get purchaseStateArrived => 'Arrived';

  @override
  String get purchaseStateOwned => 'Owned';

  @override
  String get markAsPurchased => 'Mark as purchased';

  @override
  String get moveToOwnedFolder => 'Move to owned folder';

  @override
  String get addToWishlist => 'Add to wishlist';

  @override
  String get currencyKrw => 'Won (KRW)';

  @override
  String get currencyUsd => 'Dollar (USD)';

  @override
  String get currencyJpy => 'Yen (JPY)';

  @override
  String get currencyEur => 'Euro (EUR)';

  @override
  String get currencyCny => 'Yuan (CNY)';

  @override
  String get tapToChangeCurrency => 'Tap to change currency';

  @override
  String get categoryFigure => 'Figure';

  @override
  String get categoryPlush => 'Plush';

  @override
  String get categoryPoster => 'Poster';

  @override
  String get categoryCard => 'Card';

  @override
  String get categoryBadge => 'Badge';

  @override
  String get categoryKeyring => 'Keyring';

  @override
  String get categorySticker => 'Sticker';

  @override
  String get categoryStandee => 'Standee';

  @override
  String get categoryPhotoCard => 'Photo card';

  @override
  String get categoryArtBook => 'Art book';

  @override
  String get categoryClothing => 'Clothing';

  @override
  String get categoryAccessory => 'Accessory';

  @override
  String get categoryOther => 'Other';

  @override
  String get totalGoodsCount => 'Total goods';

  @override
  String get totalSpending => 'Total spending';

  @override
  String get exportCsv => 'Export CSV';

  @override
  String get csvExportedMessage => 'Goods list exported as CSV.';

  @override
  String get csvExportFailed => 'Failed to export CSV.';

  @override
  String get characterChartTitle => 'Goods by character';

  @override
  String get categoryChartTitle => 'Goods by category';

  @override
  String get noChartData => 'No data to display yet.';

  @override
  String get autocompleteHint => 'Search existing or enter new value';

  @override
  String get addNewValue => 'Add new';

  @override
  String get releaseDateLabel => 'Release date';

  @override
  String get characterNameLabel => 'Character';

  @override
  String get selectDate => 'Pick date';

  @override
  String get backupStatusLoggedOut => 'Sign in to check your backup status.';

  @override
  String get backupStatusGoogle => 'Personal Google Drive backup is available.';

  @override
  String get backupStatusLocal =>
      'Cloud backup for local accounts will be added later.';

  @override
  String get googleUnsupported =>
      'Google Sign-In is not supported on this platform.';

  @override
  String get googleNotConfigured => 'Google Sign-In is not configured yet.';

  @override
  String get googleConfigError =>
      'Google Sign-In is incomplete or authentication failed. Check the Android package name and SHA-1, and the iOS Client ID and URL scheme.';

  @override
  String get googleInitializing => 'Initializing Google Sign-In.';

  @override
  String get googleBackupEnabled =>
      'When you sign in with Google, the app can load your account profile and prepare Google Drive backup.';

  @override
  String get googleAccountIdLocked =>
      'You cannot change the ID of a Google sign-in account.';

  @override
  String get accountIdHelp => 'Use letters and numbers only.';

  @override
  String get tagHelp => 'Use letters and numbers only, without spaces.';

  @override
  String get profileSaveError =>
      'Could not save the profile. Check the tag and account ID format.';

  @override
  String get todayRecommendation => 'Today\'s pick';

  @override
  String get close => 'Close';

  @override
  String get cameraCapture => 'Take photo';

  @override
  String get chooseFromLibrary => 'Choose from library';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get displayName => 'Display name';

  @override
  String get accountId => 'Account ID';

  @override
  String get tag => 'Tag';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get login => 'Log in';

  @override
  String get loginWithGoogle => 'Continue with Google';

  @override
  String get signOut => 'Sign out';

  @override
  String get theme => 'Theme';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get pushEnabled => 'Push notifications';

  @override
  String get support => 'Contact support';

  @override
  String get homeSectionBanner => 'Highlights';

  @override
  String get homeSectionNews => 'News';

  @override
  String get homeBadgeShowcase => 'Badge showcase';

  @override
  String get noEquippedBadges => 'No badges are equipped yet.';

  @override
  String get folderCountLabel => 'Folders';

  @override
  String get goodsCountLabel => 'Goods';

  @override
  String get badgeCountLabel => 'Badges';

  @override
  String get inquiryCategoryGeneral => 'General inquiry';

  @override
  String get inquiryCategoryBug => 'Bug report';

  @override
  String get inquiryCategoryAccount => 'Account inquiry';

  @override
  String get inquiryCategoryPayment => 'Payment inquiry';

  @override
  String get inquiryCategoryFeature => 'Feature request';

  @override
  String get inquiryCategoryLabel => 'Inquiry category';

  @override
  String get inquiryTitleLabel => 'Title';

  @override
  String get inquiryTitleRequired => 'Please enter a title.';

  @override
  String get inquiryContentLabel => 'Inquiry content';

  @override
  String get inquiryContentRequired => 'Please enter the inquiry content.';

  @override
  String get supportFormHeader => 'Compose support email';

  @override
  String get supportFormDescription =>
      'Once you write the content, the system will open a draft email to deokivecs@gmail.com.';

  @override
  String get openMailComposer => 'Open mail composer';

  @override
  String get mailLaunchFailed =>
      'Unable to open the mail app. Check your mail app settings.';

  @override
  String get mailComposeOpened =>
      'Mail draft opened. Send it to submit your inquiry.';

  @override
  String get myInquiries => 'My inquiries';

  @override
  String get noInquiries => 'You haven\'t submitted any inquiries yet.';

  @override
  String get inquiryAnswered => 'Answered';

  @override
  String get inquiryPending => 'Pending';

  @override
  String get inquiryDetailTitle => 'Inquiry detail';

  @override
  String get adminAnswer => 'Admin reply';

  @override
  String get noAnswerYet => 'No reply has been posted yet.';

  @override
  String get newsDetailTitle => 'News detail';

  @override
  String get noNewsPosts => 'No posts have been published yet.';

  @override
  String get authLoginTab => 'Log in';

  @override
  String get authSignupTab => 'Sign up';

  @override
  String get authNicknameLabel => 'Display name';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get authPasswordConfirmLabel => 'Confirm password';

  @override
  String get authKeepSignedIn => 'Keep me signed in';

  @override
  String get authForgotPassword => 'Forgot password';

  @override
  String get authForgotPasswordEnterId => 'Enter your account ID';

  @override
  String get authCompleteSignup => 'Complete sign up';

  @override
  String get authMsgIdPasswordRequired => 'Please enter both ID and password.';

  @override
  String get authMsgIdInvalidChars =>
      'Account ID may only contain letters and numbers.';

  @override
  String get authMsgNicknameRequired => 'Please enter a display name.';

  @override
  String get authMsgPasswordMismatch => 'Password confirmation does not match.';

  @override
  String get authMsgPasswordTooShort =>
      'Password must be at least 6 characters.';

  @override
  String get authMsgIdTaken => 'This ID is already taken.';

  @override
  String get authMsgLoginFailed => 'Account ID or password is incorrect.';

  @override
  String get authMsgIdEmptyOnReset => 'Please enter your ID.';

  @override
  String authMsgResetSent(String id) {
    return 'Password reset for $id will be available later.';
  }

  @override
  String authSignupNoticeTagPrefix(String tag) {
    return 'Your first tag will be $tag.';
  }

  @override
  String get authSignupNoticeTagBody =>
      'New accounts get @deokive plus an incrementing number; you can change it later in Settings. Tags allow only letters and numbers.';

  @override
  String get authSignupNoticeBackup =>
      'Local sign-up data is stored on the device. Cloud backup is limited for local accounts; Google Drive backup is reserved for Google sign-in accounts.';

  @override
  String get raidTab => 'Raids';

  @override
  String get mapTab => 'Map';

  @override
  String get editAccountTag => 'Edit account tag';

  @override
  String get invalidAccountTag =>
      'Use 2–20 letters, digits, or underscores. Admin and numbered Deokive tags are reserved.';

  @override
  String get accountTagTaken => 'That tag is already in use.';

  @override
  String get accountTagUnavailable => 'The account tag is unavailable.';

  @override
  String get retry => 'Retry';

  @override
  String get confirm => 'OK';

  @override
  String get continueAction => 'Continue';

  @override
  String get calendarCreate => 'Create event';

  @override
  String get calendarEdit => 'Edit event';

  @override
  String get calendarEventName => 'Event name';

  @override
  String get calendarStart => 'Start';

  @override
  String get calendarEnd => 'End';

  @override
  String get chooseColor => 'Choose a color';

  @override
  String get memo => 'Note';

  @override
  String get calendarNameRequired => 'Enter an event name.';

  @override
  String get calendarEndAfterStart =>
      'The end time must be after the start time.';

  @override
  String get calendarLoginRequired => 'Sign in to add an event.';

  @override
  String get calendarEmpty => 'No events scheduled.';

  @override
  String get calendarDelete => 'Delete event';

  @override
  String get calendarDeletePrompt =>
      'Delete this event? This action cannot be undone.';

  @override
  String get deleteAction => 'Delete';

  @override
  String get avatarTitle => 'Customize avatar';

  @override
  String get avatarBackground => 'Background';

  @override
  String get avatarBody => 'Body';

  @override
  String get avatarHair => 'Hair';

  @override
  String get avatarOutfit => 'Outfit';

  @override
  String get avatarAccessory => 'Accessories';

  @override
  String get avatarSkinTone => 'Skin tone';

  @override
  String get avatarHairColor => 'Hair color';

  @override
  String get avatarUnset => 'None';

  @override
  String get avatarMasculine => 'Masculine';

  @override
  String get avatarFeminine => 'Feminine';

  @override
  String get avatarBob => 'Rounded bob';

  @override
  String get avatarAntlers => 'Reindeer antlers';

  @override
  String get avatarNose => 'Reindeer nose';

  @override
  String get avatarBag => 'Bag';

  @override
  String get avatarRibbon => 'Red ribbon';

  @override
  String get colorBasic => 'Default';

  @override
  String get colorLight => 'Light';

  @override
  String get colorPeach => 'Peach';

  @override
  String get colorTan => 'Tan';

  @override
  String get colorBrown => 'Brown';

  @override
  String get colorBlue => 'Blue';

  @override
  String get colorPurple => 'Purple';

  @override
  String get colorPink => 'Pink';

  @override
  String get colorBlack => 'Black';

  @override
  String get colorCamel => 'Camel';

  @override
  String get colorMint => 'Mint';

  @override
  String get deviceBackupTitle => 'Backup and device transfer';

  @override
  String get deviceBackupDescription =>
      'Move your goods, folders, photos, personal events and spending without signing in. To restore your nickname and profile style too, start in device mode and select the backup file on this screen. Store backup files securely.';

  @override
  String get deviceBackupSave => 'Save backup file';

  @override
  String get deviceBackupShare => 'Send to another device';

  @override
  String get deviceBackupRestore => 'Restore from backup';

  @override
  String get deviceBackupReplace =>
      'This replaces the current records and any profile details restored in device mode. Save a backup first to keep a copy of your current data.';

  @override
  String get deviceBackupFileSaved => 'Backup file saved.';

  @override
  String get deviceBackupInvalidFile => 'Choose a valid Deokive backup file.';

  @override
  String get deviceBackupError =>
      'The backup operation could not finish. Check the file and available storage. For an old online backup, check your connection.';

  @override
  String get deviceBackupRecoverLegacy => 'Recover an old online backup';

  @override
  String get cloudBackup => 'Account backup';

  @override
  String get cloudKakao => 'Continue with Kakao';

  @override
  String get cloudGoogle => 'Continue with Google';

  @override
  String get cloudCreateProfile => 'Create your Deokive profile';

  @override
  String get cloudNickname => 'Deokive nickname';

  @override
  String get cloudNicknameHelp =>
      'Use Korean or English letters, digits, and underscores.';

  @override
  String get cloudSaveProfile => 'Save profile';

  @override
  String get cloudUpload => 'Save this device’s data to the cloud';

  @override
  String get cloudDownload => 'Restore cloud backup to this device';

  @override
  String get cloudSignOut => 'Sign out of cloud account';

  @override
  String get cloudNeedsHttps =>
      'Account sign-in is available in the web app over HTTPS.';

  @override
  String get cloudIntro =>
      'Merch, folders, photos, personal events, and expenses are saved to your account automatically.';

  @override
  String get cloudQuotaTitle => 'Free storage limit reached';

  @override
  String get cloudQuotaBody =>
      'Your account profile could not be saved. Device records and backup files are still available.';

  @override
  String get cloudConflictTitle => 'Your backup changed on another device';

  @override
  String get cloudConflictBody =>
      'The backup changed on another device. Check Account in Settings and try again.';

  @override
  String get cloudConnectionError => 'Could not connect to the cloud';

  @override
  String get cloudConnectionHelp =>
      'Check the project settings and network connection.';

  @override
  String get cloudActionError => 'Could not complete the operation';

  @override
  String get cloudActionHelp =>
      'Check your sign-in status and network connection.';

  @override
  String get cloudGoogleUnavailable => 'Currently unavailable';

  @override
  String get cloudGoogleAlternative => 'You can sign in with Kakao instead.';

  @override
  String get cloudSavePrompt => 'Save to the cloud?';

  @override
  String get cloudFirstSave =>
      'Save this device’s merch, folders, personal events, and expenses to your account.';

  @override
  String get cloudReplaceBackup =>
      'Replace the account’s previous backup with data from this device.';

  @override
  String get cloudSaved => 'Saved to the cloud.';

  @override
  String get cloudNoBackup => 'No backup found';

  @override
  String get cloudNoBackupHelp =>
      'Save to the cloud from your other device first.';

  @override
  String get cloudRestorePrompt => 'Restore the cloud backup?';

  @override
  String get cloudReplaceDevice =>
      'Replace this device’s merch, folders, personal events, and expenses with the account backup.';

  @override
  String get cloudRestored => 'Backup restored to this device.';

  @override
  String get deletePostTitle => 'Delete post';

  @override
  String deleteSelectedPosts(int count) {
    return 'Delete the $count selected posts? This cannot be undone.';
  }

  @override
  String deletePostNamed(String title) {
    return 'Delete “$title”? This cannot be undone.';
  }

  @override
  String get deletePostPrompt => 'Delete this post?';

  @override
  String get deleteTradeTitle => 'Delete trade post';

  @override
  String get deleteTradePrompt => 'Delete this trade post?';

  @override
  String get catalogAddConfirm => 'Add this item to your collection?';

  @override
  String get moveToFolderPrompt => 'Which folder should this item move to?';

  @override
  String get deleteGoodsTitle => 'Delete merch';

  @override
  String deleteGoodsPrompt(int count) {
    return 'Delete $count items?';
  }

  @override
  String get unlinkDeviceTitle => 'Unlink device profile';

  @override
  String get unlinkDevicePrompt =>
      'Unlink the nickname on this device? Merch stored on this device will be kept.';

  @override
  String get newCommentNotice => 'New comment';

  @override
  String get informationTab => 'Info';

  @override
  String get informationBoard => 'Information feed';

  @override
  String get informationArchive => 'Saved information';

  @override
  String get informationAllGenres => 'All genres';

  @override
  String get informationChiikawa => 'Chiikawa';

  @override
  String get informationPokemon => 'Pokémon';

  @override
  String get informationFigures => 'Figures';

  @override
  String get informationLottery => 'Prize lotteries';

  @override
  String get informationOther => 'Other';

  @override
  String get informationEmpty => 'No information posts yet.';

  @override
  String get informationArchiveEmpty => 'No saved posts yet.';

  @override
  String get informationLike => 'Like';

  @override
  String get informationUnlike => 'Remove like';

  @override
  String get informationViews => 'Views';

  @override
  String get informationSave => 'Save post';

  @override
  String get informationUnsave => 'Unsave post';

  @override
  String get informationSource => 'Source';

  @override
  String get ledgerTab => 'Ledger';

  @override
  String get ledgerMonthlyTotal => 'Monthly spending';

  @override
  String get ledgerEmpty => 'No spending recorded this month.';

  @override
  String get ledgerAdd => 'Add expense';

  @override
  String get ledgerEdit => 'Edit expense';

  @override
  String get ledgerTitle => 'Expense name';

  @override
  String get ledgerAmount => 'Amount';

  @override
  String get ledgerCurrency => 'Currency';

  @override
  String get ledgerDate => 'Expense date';

  @override
  String get ledgerInvalidAmount => 'Enter a valid amount for the currency.';

  @override
  String get ledgerTitleRequired => 'Enter an expense name.';

  @override
  String get ledgerGoods => 'Merch purchase';

  @override
  String get ledgerManual => 'Manual entry';

  @override
  String get ledgerUndated => 'Purchases without a date';

  @override
  String get ledgerDeletePrompt => 'Delete this expense?';

  @override
  String get homeBrand => 'Duckchive';

  @override
  String get homeCollected => 'Collected items';

  @override
  String get homeFolderCount => 'Total folders';

  @override
  String get homeBadgeCount => 'Total badges';

  @override
  String get homeCollectorTitle => 'New collector';

  @override
  String get homeDisplayCase => 'My merch showcase';

  @override
  String get homeDecorate => 'Edit showcase';

  @override
  String get homeShowcaseDone => 'Done';

  @override
  String get homeShowcaseHint =>
      'Tap to replace an item. Hold and drag to move it.';

  @override
  String get homeChooseGood => 'Choose an item';

  @override
  String get homeGoodSearch => 'Find my merch';

  @override
  String get homeEmptySlot => 'Empty slot';

  @override
  String get homeUnslot => 'Remove from showcase';

  @override
  String get homeNoGoods => 'No items to display.';

  @override
  String get homeCustomizeProfile => 'Customize profile';

  @override
  String get homeProfileSkin => 'Profile background';

  @override
  String get homeAvatarFrame => 'Avatar frame';

  @override
  String get homeCosmeticDefault => 'Default';

  @override
  String get homeCosmeticRipple => 'Ripple';

  @override
  String get homeCosmeticAurora => 'Aurora';

  @override
  String get homeCosmeticHalo => 'Halo';

  @override
  String get homeCosmeticDoubleRing => 'Double ring';

  @override
  String get homeCosmeticApplied => 'Applied';

  @override
  String get homeCosmeticOwned => 'Unlocked';

  @override
  String get homeShareProfile => 'Share profile card';

  @override
  String get homeShareImage => 'Share image';

  @override
  String get homeShareError => 'Could not create or share the profile image.';

  @override
  String get homeCatalog => 'Merch catalog';

  @override
  String get homeOpenCatalog => 'Open catalog';

  @override
  String get homeCatalogHint =>
      'Find items to add to your collection or wishlist';

  @override
  String get homeOpenStats => 'Collection stats';

  @override
  String get informationNoticeCategory => 'Notices';

  @override
  String get informationSearchHint => 'Search posts';

  @override
  String get informationSort => 'Sort';

  @override
  String get informationNewest => 'Newest first';

  @override
  String get informationOldest => 'Oldest first';

  @override
  String get informationWriteNotice => 'Write notice';

  @override
  String get informationEditNotice => 'Edit notice';

  @override
  String get informationPublish => 'Publish';

  @override
  String get informationNoticeTitle => 'Title';

  @override
  String get informationNoticeBody => 'Content';

  @override
  String get informationAttachPhoto => 'Attach photo';

  @override
  String get informationImageTooLarge => 'Choose a photo smaller than 2 MB.';

  @override
  String get informationImageError => 'Could not open the photo.';

  @override
  String get informationNoticeRequired => 'Enter a title and content.';

  @override
  String get informationPublishError =>
      'Could not publish the notice. Check the administrator account and server connection.';

  @override
  String get folderPurchaseCost => 'Purchase costs';

  @override
  String get folderPurchaseEmpty => 'No purchases recorded this month.';

  @override
  String get folderPurchaseUndated => 'Purchase date missing';

  @override
  String get cloudAccountTitle => 'Account';

  @override
  String get cloudSyncSaving => 'Saving your account profile…';

  @override
  String get cloudSyncReady =>
      'Profile changes sync to your account. Records are stored on this device.';

  @override
  String get cloudSyncPending =>
      'Your account profile could not sync. Device records are still available.';

  @override
  String get cloudReload => 'Reload saved records';

  @override
  String get cloudReloadWarning =>
      'Discard unsaved changes here and reload the records from the server?';

  @override
  String get catalogCollectionDestination => 'My goods';

  @override
  String get catalogAddToChosenFolder => 'Add to selected folder';

  @override
  String catalogDestinationBatchAction(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get catalogOriginalName => 'Original name (machine translation)';

  @override
  String get catalogReferenceImage => 'Collection reference image';

  @override
  String get catalogProductPhotoPending => 'Individual product photo pending';

  @override
  String get folderIconStorage => 'Storage';

  @override
  String get folderIconGoods => 'Merchandise';

  @override
  String get folderIconMood => 'Mood';

  @override
  String get folderIconAlbum => 'Photo album';

  @override
  String get folderIconStatus => 'Status';

  @override
  String get folderIconSchedule => 'Schedule';

  @override
  String get folderIconPlaces => 'Places';

  @override
  String get folderIconInterests => 'Interests';

  @override
  String get folderIconCharacters => 'Characters';

  @override
  String get folderColorRose => 'Rose / Red / Pink';

  @override
  String get folderColorPeach => 'Peach / Orange / Yellow';

  @override
  String get folderColorSand => 'Sand / Warm neutrals';

  @override
  String get folderColorOlive => 'Olive / Green';

  @override
  String get folderColorMint => 'Mint / Teal / Cyan';

  @override
  String get folderColorSky => 'Sky / Blue';

  @override
  String get folderColorIndigo => 'Indigo / Violet / Purple';

  @override
  String get folderColorNeutral => 'Neutrals';

  @override
  String get catalogPickerTitle => 'Search goods database';

  @override
  String get catalogNameInput => 'Goods name *';

  @override
  String get catalogNameHint => 'Enter a name or search the public database';

  @override
  String get catalogNameRequired => 'Enter a goods name.';

  @override
  String get catalogPickerSearch =>
      'Search by name, character, series, or shop';

  @override
  String get catalogPickerPrompt =>
      'Search for your goods by name or character.';

  @override
  String get catalogPickerEmpty =>
      'No results. You can enter the goods name manually.';

  @override
  String catalogPickerCount(int count) {
    return '$count results';
  }

  @override
  String catalogPickerOwned(int count) {
    return '$count already owned';
  }
}
