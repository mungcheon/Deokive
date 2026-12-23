import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
    Locale('ko'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
  ];

  /// No description provided for @goodsDetailTitle.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 상세'**
  String get goodsDetailTitle;

  /// No description provided for @goodsNameLabel.
  ///
  /// In ko, this message translates to:
  /// **'이름'**
  String get goodsNameLabel;

  /// No description provided for @goodsSeriesLabel.
  ///
  /// In ko, this message translates to:
  /// **'시리즈'**
  String get goodsSeriesLabel;

  /// No description provided for @goodsCategoryLabel.
  ///
  /// In ko, this message translates to:
  /// **'카테고리'**
  String get goodsCategoryLabel;

  /// No description provided for @goodsStatusLabel.
  ///
  /// In ko, this message translates to:
  /// **'상태'**
  String get goodsStatusLabel;

  /// No description provided for @goodsQuantityLabel.
  ///
  /// In ko, this message translates to:
  /// **'개수'**
  String get goodsQuantityLabel;

  /// No description provided for @goodsListPrice.
  ///
  /// In ko, this message translates to:
  /// **'정가'**
  String get goodsListPrice;

  /// No description provided for @goodsPaidPrice.
  ///
  /// In ko, this message translates to:
  /// **'구매가'**
  String get goodsPaidPrice;

  /// No description provided for @goodsPriceCompare.
  ///
  /// In ko, this message translates to:
  /// **'가격 비교'**
  String get goodsPriceCompare;

  /// No description provided for @goodsPurchaseDateLabel.
  ///
  /// In ko, this message translates to:
  /// **'구매 날짜'**
  String get goodsPurchaseDateLabel;

  /// No description provided for @goodsMaker.
  ///
  /// In ko, this message translates to:
  /// **'제조사'**
  String get goodsMaker;

  /// No description provided for @goodsMemo.
  ///
  /// In ko, this message translates to:
  /// **'메모'**
  String get goodsMemo;

  /// No description provided for @goodsAtListPrice.
  ///
  /// In ko, this message translates to:
  /// **'정가 구매'**
  String get goodsAtListPrice;

  /// No description provided for @goodsPriceSaved.
  ///
  /// In ko, this message translates to:
  /// **'{amount} 이득 ({rate}%)'**
  String goodsPriceSaved(String amount, String rate);

  /// No description provided for @goodsPriceOver.
  ///
  /// In ko, this message translates to:
  /// **'{amount} 손해 ({rate}%)'**
  String goodsPriceOver(String amount, String rate);

  /// No description provided for @goodsConvertedListPrice.
  ///
  /// In ko, this message translates to:
  /// **' (정가 환산 {amount})'**
  String goodsConvertedListPrice(String amount);

  /// No description provided for @goodsMovedToFolder.
  ///
  /// In ko, this message translates to:
  /// **'보유 폴더로 이동했어요.'**
  String get goodsMovedToFolder;

  /// No description provided for @goodsImported.
  ///
  /// In ko, this message translates to:
  /// **'DB에서 추가'**
  String get goodsImported;

  /// No description provided for @goodsImportedSource.
  ///
  /// In ko, this message translates to:
  /// **'출처: {source}'**
  String goodsImportedSource(String source);

  /// No description provided for @settingsTermsBody.
  ///
  /// In ko, this message translates to:
  /// **'Deokive 이용약관 (요약)\n\n1. 서비스 목적\nDeokive는 굿즈 컬렉션을 기록하고 정리하기 위한 개인 아카이브 서비스입니다.\n\n2. 계정과 책임\n이용자는 닉네임, 기기 정보 등 자신의 연결 정보를 스스로 관리해야 하며, 부주의로 인한 문제에 대한 책임은 이용자 본인에게 있습니다.\n\n3. 콘텐츠\n이용자가 작성하거나 업로드한 글, 댓글, 이미지의 책임은 이용자에게 있습니다. Deokive는 서비스 제공을 위한 범위 안에서만 해당 데이터를 처리합니다.\n\n4. 금지 행위\n타인의 권리를 침해하는 행위, 불법 콘텐츠 게시, 서비스 운영을 방해하는 행위는 금지됩니다.\n\n5. 약관 변경\n약관이 변경되면 공지나 업데이트를 통해 안내합니다.'**
  String get settingsTermsBody;

  /// No description provided for @settingsPrivacyBody.
  ///
  /// In ko, this message translates to:
  /// **'Deokive 개인정보 처리방침 (요약)\n\n1. 수집 항목\n- 기기/프로필: 기기 식별값, 닉네임, 프로필 이미지(선택)\n- 개인 보관 데이터: 사용자가 입력한 굿즈 정보, 폴더 정보, 개인 일정, 메모, 이미지\n- 공유 데이터: 게시판 글, 댓글, 좋아요, 조회 기록, 관리자 공지/정보글, 공유 일정\n- 선택 항목: 구글 계정 연동 시 구글이 제공하는 기본 프로필 정보 일부\n\n2. 이용 목적\n- 웹앱 기능 제공\n- 기기별 로컬 보관함 유지\n- 게시판/공유 일정/공지 데이터 동기화\n- 관리자 운영, 문의 응답, 기본적인 오류 대응\n\n3. 저장 위치\n- 개인 굿즈 보관함, 폴더, 개인 일정 등 대부분의 개인 데이터는 현재 이 기기의 브라우저 로컬 저장소에 저장됩니다.\n- 게시판 글/댓글, 좋아요, 조회 기록, 닉네임, 기기 식별값, 관리자 공지/정보글, 공유 일정처럼 여러 사용자가 함께 봐야 하는 데이터는 서버에 저장될 수 있습니다.\n- 현재 별도의 자동 클라우드 백업 기능은 제공하지 않습니다.\n\n4. 제3자 제공\n법령에 따른 경우를 제외하고 이용자 데이터를 외부에 판매하거나 임의 제공하지 않습니다.\n\n5. 이용자 권리\n- 이용자는 닉네임 변경, 기기 연결 해제, 브라우저 로컬 데이터 삭제 등을 직접 수행할 수 있습니다.\n- 브라우저 데이터 삭제 또는 기기 변경 시, 로컬에만 저장된 개인 보관 데이터는 복구되지 않을 수 있습니다.\n\n6. 오프라인 사용\n- 일부 화면과 개인 보관 데이터는 오프라인 상태에서도 기기 캐시를 통해 열람될 수 있습니다.\n- 오프라인 상태에서 변경한 내용은 서버 연결이 필요한 기능에 즉시 반영되지 않을 수 있습니다.\n\n문의: deokivecs@gmail.com\n\n위시리스트 공유를 선택하면 상품명과 DB 사진 경로, 선택한 경우 직접 추가한 사진의 축소본을 Supabase에 임시 저장합니다. 링크를 가진 사람은 누구나 볼 수 있으며, 중단하거나 설정한 시간(최대 24시간)이 지나면 열람이 차단됩니다.'**
  String get settingsPrivacyBody;

  /// No description provided for @settingsNotice.
  ///
  /// In ko, this message translates to:
  /// **'안내'**
  String get settingsNotice;

  /// No description provided for @paletteZeroTwo.
  ///
  /// In ko, this message translates to:
  /// **'제로투 핑크'**
  String get paletteZeroTwo;

  /// No description provided for @palettePikachu.
  ///
  /// In ko, this message translates to:
  /// **'피카츄 옐로우'**
  String get palettePikachu;

  /// No description provided for @paletteMidoriya.
  ///
  /// In ko, this message translates to:
  /// **'미도리야 그린'**
  String get paletteMidoriya;

  /// No description provided for @paletteMiku.
  ///
  /// In ko, this message translates to:
  /// **'미쿠 민트'**
  String get paletteMiku;

  /// No description provided for @paletteHoshino.
  ///
  /// In ko, this message translates to:
  /// **'호시노 퍼플'**
  String get paletteHoshino;

  /// No description provided for @paletteKillua.
  ///
  /// In ko, this message translates to:
  /// **'키르아 화이트'**
  String get paletteKillua;

  /// No description provided for @paletteHachiware.
  ///
  /// In ko, this message translates to:
  /// **'하치와레 블루'**
  String get paletteHachiware;

  /// No description provided for @paletteKotori.
  ///
  /// In ko, this message translates to:
  /// **'코토리 베이지'**
  String get paletteKotori;

  /// No description provided for @collectionManualHint.
  ///
  /// In ko, this message translates to:
  /// **'항목을 길게 눌러 원하는 위치로 이동하세요.'**
  String get collectionManualHint;

  /// No description provided for @collectionNameRequired.
  ///
  /// In ko, this message translates to:
  /// **'폴더 이름을 입력해 주세요.'**
  String get collectionNameRequired;

  /// No description provided for @collectionReservedName.
  ///
  /// In ko, this message translates to:
  /// **'위시리스트, 즐겨찾기 같은 시스템 이름은 사용할 수 없어요.'**
  String get collectionReservedName;

  /// No description provided for @collectionEditFolder.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 폴더 수정'**
  String get collectionEditFolder;

  /// No description provided for @collectionEditGroup.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 묶음 수정'**
  String get collectionEditGroup;

  /// No description provided for @collectionCreateFolder.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 폴더 만들기'**
  String get collectionCreateFolder;

  /// No description provided for @collectionCreateGroup.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 묶음 만들기'**
  String get collectionCreateGroup;

  /// No description provided for @collectionNewFolder.
  ///
  /// In ko, this message translates to:
  /// **'새 굿즈 폴더'**
  String get collectionNewFolder;

  /// No description provided for @collectionNewGroup.
  ///
  /// In ko, this message translates to:
  /// **'새 굿즈 묶음'**
  String get collectionNewGroup;

  /// No description provided for @collectionFolderName.
  ///
  /// In ko, this message translates to:
  /// **'폴더 이름'**
  String get collectionFolderName;

  /// No description provided for @collectionGroupName.
  ///
  /// In ko, this message translates to:
  /// **'묶음 이름'**
  String get collectionGroupName;

  /// No description provided for @collectionCreate.
  ///
  /// In ko, this message translates to:
  /// **'생성'**
  String get collectionCreate;

  /// No description provided for @collectionIcon.
  ///
  /// In ko, this message translates to:
  /// **'아이콘'**
  String get collectionIcon;

  /// No description provided for @collectionColor.
  ///
  /// In ko, this message translates to:
  /// **'색상'**
  String get collectionColor;

  /// No description provided for @collectionFolderPreview.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 폴더 미리보기'**
  String get collectionFolderPreview;

  /// No description provided for @collectionGroupPreview.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 묶음 미리보기'**
  String get collectionGroupPreview;

  /// No description provided for @catalogSearch.
  ///
  /// In ko, this message translates to:
  /// **'굿즈명, 작품, 캐릭터, 바코드 검색'**
  String get catalogSearch;

  /// No description provided for @catalogClearSearch.
  ///
  /// In ko, this message translates to:
  /// **'검색어 지우기'**
  String get catalogClearSearch;

  /// No description provided for @wishShare.
  ///
  /// In ko, this message translates to:
  /// **'위시리스트 공유'**
  String get wishShare;

  /// No description provided for @wishInfo.
  ///
  /// In ko, this message translates to:
  /// **'링크나 QR을 받은 누구나 선택한 상품명과 사진을 볼 수 있어요. 공유한 뒤의 변경 사항은 반영되지 않아요.'**
  String get wishInfo;

  /// No description provided for @wishDuration.
  ///
  /// In ko, this message translates to:
  /// **'공유 시간'**
  String get wishDuration;

  /// No description provided for @wishHours.
  ///
  /// In ko, this message translates to:
  /// **'{hours}시간'**
  String wishHours(Object hours);

  /// No description provided for @wishPhotos.
  ///
  /// In ko, this message translates to:
  /// **'직접 올린 사진도 포함'**
  String get wishPhotos;

  /// No description provided for @wishPhotoNote.
  ///
  /// In ko, this message translates to:
  /// **'상품마다 첫 사진 한 장만 축소해서 공유해요.'**
  String get wishPhotoNote;

  /// No description provided for @wishPreview.
  ///
  /// In ko, this message translates to:
  /// **'공유할 상품 {count}개'**
  String wishPreview(Object count);

  /// No description provided for @wishPublish.
  ///
  /// In ko, this message translates to:
  /// **'공유 링크 만들기'**
  String get wishPublish;

  /// No description provided for @wishUntil.
  ///
  /// In ko, this message translates to:
  /// **'{time}까지 열람 가능'**
  String wishUntil(Object time);

  /// No description provided for @wishStop.
  ///
  /// In ko, this message translates to:
  /// **'공유 중단'**
  String get wishStop;

  /// No description provided for @wishCopy.
  ///
  /// In ko, this message translates to:
  /// **'링크 복사'**
  String get wishCopy;

  /// No description provided for @wishCopied.
  ///
  /// In ko, this message translates to:
  /// **'링크를 복사했어요.'**
  String get wishCopied;

  /// No description provided for @wishSend.
  ///
  /// In ko, this message translates to:
  /// **'링크 공유'**
  String get wishSend;

  /// No description provided for @wishClosed.
  ///
  /// In ko, this message translates to:
  /// **'공유가 종료되었거나 유효하지 않은 링크예요.'**
  String get wishClosed;

  /// No description provided for @wishUnavailable.
  ///
  /// In ko, this message translates to:
  /// **'임시 공유 서버가 아직 연결되지 않았어요.'**
  String get wishUnavailable;

  /// No description provided for @wishError.
  ///
  /// In ko, this message translates to:
  /// **'공유 서버에 연결할 수 없어요. 잠시 후 다시 시도해 주세요.'**
  String get wishError;

  /// No description provided for @wishLimit.
  ///
  /// In ko, this message translates to:
  /// **'한 번에 500개까지 공유할 수 있어요. 상품 수를 줄이거나 직접 올린 사진을 빼 주세요.'**
  String get wishLimit;

  /// No description provided for @wishEmpty.
  ///
  /// In ko, this message translates to:
  /// **'위시리스트에 상품을 추가해 주세요.'**
  String get wishEmpty;

  /// No description provided for @wishHint.
  ///
  /// In ko, this message translates to:
  /// **'링크와 QR 코드로 잠시 보여주기'**
  String get wishHint;

  /// No description provided for @wishSaveWarning.
  ///
  /// In ko, this message translates to:
  /// **'공유를 중단해도 상대가 저장한 사진이나 화면 캡처는 회수할 수 없어요.'**
  String get wishSaveWarning;

  /// No description provided for @catalogAll.
  ///
  /// In ko, this message translates to:
  /// **'전체'**
  String get catalogAll;

  /// No description provided for @catalogCategoryIncluded.
  ///
  /// In ko, this message translates to:
  /// **'{category} 포함'**
  String catalogCategoryIncluded(Object category);

  /// No description provided for @catalogCategoryExcluded.
  ///
  /// In ko, this message translates to:
  /// **'{category} 제외'**
  String catalogCategoryExcluded(Object category);

  /// No description provided for @catalogMultiSelect.
  ///
  /// In ko, this message translates to:
  /// **'여러 개 선택'**
  String get catalogMultiSelect;

  /// No description provided for @catalogSelected.
  ///
  /// In ko, this message translates to:
  /// **'{count}개 선택됨'**
  String catalogSelected(int count);

  /// No description provided for @catalogCancelSelection.
  ///
  /// In ko, this message translates to:
  /// **'선택 취소'**
  String get catalogCancelSelection;

  /// No description provided for @catalogAddSelected.
  ///
  /// In ko, this message translates to:
  /// **'선택한 {count}개 추가'**
  String catalogAddSelected(int count);

  /// No description provided for @catalogAdd.
  ///
  /// In ko, this message translates to:
  /// **'추가하기'**
  String get catalogAdd;

  /// No description provided for @catalogAdding.
  ///
  /// In ko, this message translates to:
  /// **'추가 중'**
  String get catalogAdding;

  /// No description provided for @catalogAddOwned.
  ///
  /// In ko, this message translates to:
  /// **'내 굿즈에 추가'**
  String get catalogAddOwned;

  /// No description provided for @catalogOwnedCount.
  ///
  /// In ko, this message translates to:
  /// **'내 굿즈함 {count}개'**
  String catalogOwnedCount(int count);

  /// No description provided for @catalogAlreadyOwned.
  ///
  /// In ko, this message translates to:
  /// **'이미 내 굿즈함에 {count}개 있어요. 그래도 추가할 수 있어요.'**
  String catalogAlreadyOwned(int count);

  /// No description provided for @catalogPickFolder.
  ///
  /// In ko, this message translates to:
  /// **'다음 단계에서 저장할 폴더를 고를 수 있어요. 가장 위 폴더가 기본값이에요.'**
  String get catalogPickFolder;

  /// No description provided for @catalogDefaultFolder.
  ///
  /// In ko, this message translates to:
  /// **'\'{folder}\' 폴더가 기본 저장 위치로 먼저 선택돼요.'**
  String catalogDefaultFolder(String folder);

  /// No description provided for @catalogNoResults.
  ///
  /// In ko, this message translates to:
  /// **'검색 결과가 없어요'**
  String get catalogNoResults;

  /// No description provided for @catalogTryAnother.
  ///
  /// In ko, this message translates to:
  /// **'검색어를 줄이거나 다른 분류를 선택해 보세요.'**
  String get catalogTryAnother;

  /// No description provided for @catalogDestinationHeader.
  ///
  /// In ko, this message translates to:
  /// **'DB 굿즈 추가 위치'**
  String get catalogDestinationHeader;

  /// No description provided for @catalogBatchDestinationHeader.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 {count}개 추가 위치'**
  String catalogBatchDestinationHeader(int count);

  /// No description provided for @catalogDestinationHint.
  ///
  /// In ko, this message translates to:
  /// **'가지고 있는 굿즈는 폴더에, 사고 싶은 굿즈는 위시리스트에 담을 수 있어요.'**
  String get catalogDestinationHint;

  /// No description provided for @catalogDestinationFolder.
  ///
  /// In ko, this message translates to:
  /// **'저장할 폴더'**
  String get catalogDestinationFolder;

  /// No description provided for @catalogChooseFolder.
  ///
  /// In ko, this message translates to:
  /// **'폴더 선택 필요'**
  String get catalogChooseFolder;

  /// No description provided for @catalogSavedTo.
  ///
  /// In ko, this message translates to:
  /// **'{folder} 저장'**
  String catalogSavedTo(String folder);

  /// No description provided for @catalogViewFolder.
  ///
  /// In ko, this message translates to:
  /// **'폴더 보기'**
  String get catalogViewFolder;

  /// No description provided for @catalogSavedGood.
  ///
  /// In ko, this message translates to:
  /// **'{name}을(를) {folder}에 추가했어요.'**
  String catalogSavedGood(String name, String folder);

  /// No description provided for @catalogSavedBatch.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 {count}개를 {folder}에 추가했어요.'**
  String catalogSavedBatch(int count, String folder);

  /// No description provided for @catalogImportFailed.
  ///
  /// In ko, this message translates to:
  /// **'DB 추가에 실패했어요.'**
  String get catalogImportFailed;

  /// No description provided for @catalogNoFolders.
  ///
  /// In ko, this message translates to:
  /// **'먼저 굿즈를 넣을 폴더를 만들어 주세요.'**
  String get catalogNoFolders;

  /// No description provided for @catalogDuplicateTitle.
  ///
  /// In ko, this message translates to:
  /// **'이미 보유 중인 굿즈예요'**
  String get catalogDuplicateTitle;

  /// No description provided for @catalogDuplicateConfirm.
  ///
  /// In ko, this message translates to:
  /// **'이미 보유한 굿즈가 있어요. 선택한 굿즈를 추가할까요?'**
  String get catalogDuplicateConfirm;

  /// No description provided for @settingsNickname.
  ///
  /// In ko, this message translates to:
  /// **'닉네임 설정'**
  String get settingsNickname;

  /// No description provided for @settingsUnlink.
  ///
  /// In ko, this message translates to:
  /// **'탈퇴하기'**
  String get settingsUnlink;

  /// No description provided for @settingsUnlinked.
  ///
  /// In ko, this message translates to:
  /// **'탈퇴했어요. 이 기기의 로컬 데이터는 그대로 유지돼요.'**
  String get settingsUnlinked;

  /// No description provided for @settingsPalette.
  ///
  /// In ko, this message translates to:
  /// **'팔레트'**
  String get settingsPalette;

  /// No description provided for @settingsTextSize.
  ///
  /// In ko, this message translates to:
  /// **'글자 크기'**
  String get settingsTextSize;

  /// No description provided for @settingsFont.
  ///
  /// In ko, this message translates to:
  /// **'글꼴'**
  String get settingsFont;

  /// No description provided for @settingsSmall.
  ///
  /// In ko, this message translates to:
  /// **'작게'**
  String get settingsSmall;

  /// No description provided for @settingsMedium.
  ///
  /// In ko, this message translates to:
  /// **'중간'**
  String get settingsMedium;

  /// No description provided for @settingsLarge.
  ///
  /// In ko, this message translates to:
  /// **'크게'**
  String get settingsLarge;

  /// No description provided for @settingsDefaultFont.
  ///
  /// In ko, this message translates to:
  /// **'Pretendard (기본)'**
  String get settingsDefaultFont;

  /// No description provided for @settingsTerms.
  ///
  /// In ko, this message translates to:
  /// **'이용약관'**
  String get settingsTerms;

  /// No description provided for @settingsPrivacy.
  ///
  /// In ko, this message translates to:
  /// **'개인정보 처리방침'**
  String get settingsPrivacy;

  /// No description provided for @settingsLicenses.
  ///
  /// In ko, this message translates to:
  /// **'라이선스 / 저작권'**
  String get settingsLicenses;

  /// No description provided for @settingsVersion.
  ///
  /// In ko, this message translates to:
  /// **'앱 버전'**
  String get settingsVersion;

  /// No description provided for @settingsGoogleLink.
  ///
  /// In ko, this message translates to:
  /// **'구글 계정 연동'**
  String get settingsGoogleLink;

  /// No description provided for @settingsGoogleHint.
  ///
  /// In ko, this message translates to:
  /// **'구글 로그인으로도 같은 계정에 접속'**
  String get settingsGoogleHint;

  /// No description provided for @settingsAdjustPhoto.
  ///
  /// In ko, this message translates to:
  /// **'프로필 사진 조정'**
  String get settingsAdjustPhoto;

  /// No description provided for @settingsPhotoHint.
  ///
  /// In ko, this message translates to:
  /// **'사진을 드래그해서 중앙을 맞추고, 아래 슬라이더로 확대를 조정해 주세요.'**
  String get settingsPhotoHint;

  /// No description provided for @settingsZoom.
  ///
  /// In ko, this message translates to:
  /// **'확대'**
  String get settingsZoom;

  /// No description provided for @settingsApply.
  ///
  /// In ko, this message translates to:
  /// **'적용'**
  String get settingsApply;

  /// No description provided for @settingsNicknameLimit.
  ///
  /// In ko, this message translates to:
  /// **'최대 15자'**
  String get settingsNicknameLimit;

  /// No description provided for @settingsAdminNickname.
  ///
  /// In ko, this message translates to:
  /// **'관리자 닉네임은 변경할 수 없어요.'**
  String get settingsAdminNickname;

  /// No description provided for @settingsLicenseIntro.
  ///
  /// In ko, this message translates to:
  /// **'Deokive는 자체 제작 코드와 오픈소스 Flutter 및 여러 서드파티 패키지를 함께 사용하고 있습니다.'**
  String get settingsLicenseIntro;

  /// No description provided for @settingsLicenseTitle.
  ///
  /// In ko, this message translates to:
  /// **'Deokive 라이선스 안내'**
  String get settingsLicenseTitle;

  /// No description provided for @settingsCopyright.
  ///
  /// In ko, this message translates to:
  /// **'저작권'**
  String get settingsCopyright;

  /// No description provided for @settingsOpenSource.
  ///
  /// In ko, this message translates to:
  /// **'사용 중인 주요 오픈소스'**
  String get settingsOpenSource;

  /// No description provided for @settingsLicenseHint.
  ///
  /// In ko, this message translates to:
  /// **'각 오픈소스 라이선스 전문은 아래 버튼에서 확인할 수 있습니다.'**
  String get settingsLicenseHint;

  /// No description provided for @settingsLicenseButton.
  ///
  /// In ko, this message translates to:
  /// **'전체 오픈소스 고지 보기'**
  String get settingsLicenseButton;

  /// No description provided for @collectionTitle.
  ///
  /// In ko, this message translates to:
  /// **'컬렉션'**
  String get collectionTitle;

  /// No description provided for @collectionFavorites.
  ///
  /// In ko, this message translates to:
  /// **'즐겨찾기'**
  String get collectionFavorites;

  /// No description provided for @collectionFavoriteRemove.
  ///
  /// In ko, this message translates to:
  /// **'즐겨찾기 해제'**
  String get collectionFavoriteRemove;

  /// No description provided for @collectionItemCount.
  ///
  /// In ko, this message translates to:
  /// **'{count}개'**
  String collectionItemCount(int count);

  /// No description provided for @collectionChildCount.
  ///
  /// In ko, this message translates to:
  /// **'하위 {count}개'**
  String collectionChildCount(int count);

  /// No description provided for @collectionSelectedCount.
  ///
  /// In ko, this message translates to:
  /// **'{count}개 선택'**
  String collectionSelectedCount(int count);

  /// No description provided for @collectionItemQuantity.
  ///
  /// In ko, this message translates to:
  /// **'수량 {count}개'**
  String collectionItemQuantity(int count);

  /// No description provided for @collectionSearch.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 검색'**
  String get collectionSearch;

  /// No description provided for @collectionSearchAll.
  ///
  /// In ko, this message translates to:
  /// **'전체 굿즈 검색'**
  String get collectionSearchAll;

  /// No description provided for @collectionSearchHint.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 이름, 시리즈, 바코드 검색'**
  String get collectionSearchHint;

  /// No description provided for @collectionSearchEmpty.
  ///
  /// In ko, this message translates to:
  /// **'연관된 굿즈가 없어요.'**
  String get collectionSearchEmpty;

  /// No description provided for @collectionSearchInstructions.
  ///
  /// In ko, this message translates to:
  /// **'주소 검색하듯 키워드를 입력하면 연관 굿즈를 바로 찾을 수 있어요.'**
  String get collectionSearchInstructions;

  /// No description provided for @collectionNoFolder.
  ///
  /// In ko, this message translates to:
  /// **'폴더 없음'**
  String get collectionNoFolder;

  /// No description provided for @collectionAddGoods.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 생성'**
  String get collectionAddGoods;

  /// No description provided for @collectionAddFolder.
  ///
  /// In ko, this message translates to:
  /// **'폴더 생성'**
  String get collectionAddFolder;

  /// No description provided for @collectionAddGroup.
  ///
  /// In ko, this message translates to:
  /// **'그룹폴더 생성'**
  String get collectionAddGroup;

  /// No description provided for @collectionSort.
  ///
  /// In ko, this message translates to:
  /// **'정렬'**
  String get collectionSort;

  /// No description provided for @collectionGoodsSort.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 정렬'**
  String get collectionGoodsSort;

  /// No description provided for @collectionCustomSort.
  ///
  /// In ko, this message translates to:
  /// **'커스텀'**
  String get collectionCustomSort;

  /// No description provided for @collectionSelect.
  ///
  /// In ko, this message translates to:
  /// **'선택'**
  String get collectionSelect;

  /// No description provided for @collectionSelectAll.
  ///
  /// In ko, this message translates to:
  /// **'전체선택'**
  String get collectionSelectAll;

  /// No description provided for @collectionAllSelected.
  ///
  /// In ko, this message translates to:
  /// **'전체선택됨'**
  String get collectionAllSelected;

  /// No description provided for @collectionDeselectAll.
  ///
  /// In ko, this message translates to:
  /// **'선택해제'**
  String get collectionDeselectAll;

  /// No description provided for @collectionMove.
  ///
  /// In ko, this message translates to:
  /// **'이동'**
  String get collectionMove;

  /// No description provided for @collectionMoveFolder.
  ///
  /// In ko, this message translates to:
  /// **'폴더 이동'**
  String get collectionMoveFolder;

  /// No description provided for @collectionDestination.
  ///
  /// In ko, this message translates to:
  /// **'이동할 폴더'**
  String get collectionDestination;

  /// No description provided for @collectionNoDestination.
  ///
  /// In ko, this message translates to:
  /// **'이동할 폴더가 없습니다.'**
  String get collectionNoDestination;

  /// No description provided for @collectionDeleteFolder.
  ///
  /// In ko, this message translates to:
  /// **'폴더 삭제'**
  String get collectionDeleteFolder;

  /// No description provided for @collectionDeleteFolderPrompt.
  ///
  /// In ko, this message translates to:
  /// **'\'{folder}\' 폴더를 삭제할까요?'**
  String collectionDeleteFolderPrompt(String folder);

  /// No description provided for @collectionFolderNotEmpty.
  ///
  /// In ko, this message translates to:
  /// **'폴더가 비어 있어야 삭제할 수 있습니다.'**
  String get collectionFolderNotEmpty;

  /// No description provided for @collectionCannotNestGroup.
  ///
  /// In ko, this message translates to:
  /// **'그룹폴더는 다른 그룹폴더 안으로 이동할 수 없습니다.'**
  String get collectionCannotNestGroup;

  /// No description provided for @collectionLoginRequired.
  ///
  /// In ko, this message translates to:
  /// **'로그인이 필요합니다. 게스트 계정으로는 폴더나 굿즈를 추가할 수 없습니다.'**
  String get collectionLoginRequired;

  /// No description provided for @collectionEmpty.
  ///
  /// In ko, this message translates to:
  /// **'굿즈가 없습니다.'**
  String get collectionEmpty;

  /// No description provided for @collectionGroupEmpty.
  ///
  /// In ko, this message translates to:
  /// **'아직 굿즈가 없어요. 오른쪽 아래 + 버튼으로 추가해 주세요.'**
  String get collectionGroupEmpty;

  /// No description provided for @collectionExportEmpty.
  ///
  /// In ko, this message translates to:
  /// **'내보낼 굿즈가 없습니다.'**
  String get collectionExportEmpty;

  /// No description provided for @collectionMore.
  ///
  /// In ko, this message translates to:
  /// **'더보기'**
  String get collectionMore;

  /// No description provided for @collectionEdit.
  ///
  /// In ko, this message translates to:
  /// **'수정'**
  String get collectionEdit;

  /// No description provided for @collectionGroupGoods.
  ///
  /// In ko, this message translates to:
  /// **'이 그룹의 굿즈'**
  String get collectionGroupGoods;

  /// No description provided for @collectionListView.
  ///
  /// In ko, this message translates to:
  /// **'목록형 보기'**
  String get collectionListView;

  /// No description provided for @collectionGridView.
  ///
  /// In ko, this message translates to:
  /// **'격자형 보기'**
  String get collectionGridView;

  /// No description provided for @collectionNoDetails.
  ///
  /// In ko, this message translates to:
  /// **'상세 정보 없음'**
  String get collectionNoDetails;

  /// No description provided for @badgeCollectionTitle.
  ///
  /// In ko, this message translates to:
  /// **'배지 컬렉션'**
  String get badgeCollectionTitle;

  /// No description provided for @badgeEquippedTitle.
  ///
  /// In ko, this message translates to:
  /// **'장착 배지'**
  String get badgeEquippedTitle;

  /// No description provided for @badgeEquippedCount.
  ///
  /// In ko, this message translates to:
  /// **'장착 {count}/{total}'**
  String badgeEquippedCount(int count, int total);

  /// No description provided for @badgeEarnedCount.
  ///
  /// In ko, this message translates to:
  /// **'{count}/{total} 획득'**
  String badgeEarnedCount(int count, int total);

  /// No description provided for @badgeCollectionCategory.
  ///
  /// In ko, this message translates to:
  /// **'수집 개수 배지'**
  String get badgeCollectionCategory;

  /// No description provided for @badgeSpendingCategory.
  ///
  /// In ko, this message translates to:
  /// **'누적 금액 배지'**
  String get badgeSpendingCategory;

  /// No description provided for @badgeOrganizingCategory.
  ///
  /// In ko, this message translates to:
  /// **'정리 활동 배지'**
  String get badgeOrganizingCategory;

  /// No description provided for @badgeEquipLimit.
  ///
  /// In ko, this message translates to:
  /// **'장착 배지는 최대 {count}개까지 사용할 수 있습니다.'**
  String badgeEquipLimit(int count);

  /// No description provided for @badgeEquippedStatus.
  ///
  /// In ko, this message translates to:
  /// **'장착 중'**
  String get badgeEquippedStatus;

  /// No description provided for @badgeTapToEquip.
  ///
  /// In ko, this message translates to:
  /// **'탭해서 장착'**
  String get badgeTapToEquip;

  /// No description provided for @badgeLocked.
  ///
  /// In ko, this message translates to:
  /// **'아직 잠겨 있어요'**
  String get badgeLocked;

  /// No description provided for @badgeBackgroundLocked.
  ///
  /// In ko, this message translates to:
  /// **'선택한 배경은 잠겨있어서 가장 높은 해금 배경으로 표시돼요.'**
  String get badgeBackgroundLocked;

  /// No description provided for @badgeRegisterGoods.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 {count}개 이상 등록'**
  String badgeRegisterGoods(int count);

  /// No description provided for @badgeSpendAmount.
  ///
  /// In ko, this message translates to:
  /// **'누적 실구매가 {amount} 이상'**
  String badgeSpendAmount(String amount);

  /// No description provided for @settingsGoogleUnlink.
  ///
  /// In ko, this message translates to:
  /// **'구글 계정 연동 해제'**
  String get settingsGoogleUnlink;

  /// No description provided for @settingsUnlinkAction.
  ///
  /// In ko, this message translates to:
  /// **'해제'**
  String get settingsUnlinkAction;

  /// No description provided for @settingsGoogleLinked.
  ///
  /// In ko, this message translates to:
  /// **'연동됨'**
  String get settingsGoogleLinked;

  /// No description provided for @settingsGoogleLinking.
  ///
  /// In ko, this message translates to:
  /// **'연동 중...'**
  String get settingsGoogleLinking;

  /// No description provided for @settingsGoogleLinkAction.
  ///
  /// In ko, this message translates to:
  /// **'구글 계정 연동하기'**
  String get settingsGoogleLinkAction;

  /// No description provided for @settingsGoogleSuccess.
  ///
  /// In ko, this message translates to:
  /// **'구글 계정을 연동했어요.'**
  String get settingsGoogleSuccess;

  /// No description provided for @settingsGoogleUnlinked.
  ///
  /// In ko, this message translates to:
  /// **'구글 계정 연동을 해제했어요.'**
  String get settingsGoogleUnlinked;

  /// No description provided for @settingsGoogleUnlinkHint.
  ///
  /// In ko, this message translates to:
  /// **'연동을 해제하면 구글 로그인으로는 이 계정에 자동 접속할 수 없게 돼요. 일반 닉네임 계정은 계속 사용할 수 있어요.'**
  String get settingsGoogleUnlinkHint;

  /// No description provided for @settingsGoogleLinkedHint.
  ///
  /// In ko, this message translates to:
  /// **'일반 로그인과 구글 로그인 모두 같은 계정으로 연결됩니다. 닉네임과 게시판 기록도 함께 유지돼요.'**
  String get settingsGoogleLinkedHint;

  /// No description provided for @settingsGoogleLinkSetup.
  ///
  /// In ko, this message translates to:
  /// **'구글 계정을 연동하면 일반 로그인과 구글 로그인 모두 같은 계정으로 이어져서, 다른 기기에서도 같은 데이터를 이어서 사용할 수 있어요.'**
  String get settingsGoogleLinkSetup;

  /// No description provided for @settingsGoogleLinkError.
  ///
  /// In ko, this message translates to:
  /// **'구글 계정 연동에 실패했어요.'**
  String get settingsGoogleLinkError;

  /// No description provided for @settingsGoogleLinkCancelled.
  ///
  /// In ko, this message translates to:
  /// **'연동을 취소했어요.'**
  String get settingsGoogleLinkCancelled;

  /// No description provided for @settingsGoogleLinkTaken.
  ///
  /// In ko, this message translates to:
  /// **'이 구글 계정은 이미 다른 계정에 연동되어 있어요.'**
  String get settingsGoogleLinkTaken;

  /// No description provided for @settingsGoogleLinkLogin.
  ///
  /// In ko, this message translates to:
  /// **'일반 계정 로그인 상태에서만 연동할 수 있어요.'**
  String get settingsGoogleLinkLogin;

  /// No description provided for @settingsGoogleLinkMissing.
  ///
  /// In ko, this message translates to:
  /// **'계정 정보를 찾을 수 없어요. 다시 로그인해 주세요.'**
  String get settingsGoogleLinkMissing;

  /// No description provided for @goodsUnopened.
  ///
  /// In ko, this message translates to:
  /// **'미개봉'**
  String get goodsUnopened;

  /// No description provided for @goodsOpened.
  ///
  /// In ko, this message translates to:
  /// **'개봉'**
  String get goodsOpened;

  /// No description provided for @goodsUsed.
  ///
  /// In ko, this message translates to:
  /// **'중고'**
  String get goodsUsed;

  /// No description provided for @goodsPreorder.
  ///
  /// In ko, this message translates to:
  /// **'예약'**
  String get goodsPreorder;

  /// No description provided for @badgeTitleCount01.
  ///
  /// In ko, this message translates to:
  /// **'갓 태어난 덕후'**
  String get badgeTitleCount01;

  /// No description provided for @badgeTitleCount02.
  ///
  /// In ko, this message translates to:
  /// **'한 손이 부족해'**
  String get badgeTitleCount02;

  /// No description provided for @badgeTitleCount03.
  ///
  /// In ko, this message translates to:
  /// **'두 손도 부족해'**
  String get badgeTitleCount03;

  /// No description provided for @badgeTitleCount04.
  ///
  /// In ko, this message translates to:
  /// **'책상 점령군'**
  String get badgeTitleCount04;

  /// No description provided for @badgeTitleCount05.
  ///
  /// In ko, this message translates to:
  /// **'장식장 입주민'**
  String get badgeTitleCount05;

  /// No description provided for @badgeTitleCount06.
  ///
  /// In ko, this message translates to:
  /// **'방 안의 창고'**
  String get badgeTitleCount06;

  /// No description provided for @badgeTitleCount07.
  ///
  /// In ko, this message translates to:
  /// **'전시회 개최자'**
  String get badgeTitleCount07;

  /// No description provided for @badgeTitleCount08.
  ///
  /// In ko, this message translates to:
  /// **'박물관 관장님'**
  String get badgeTitleCount08;

  /// No description provided for @badgeTitleCount09.
  ///
  /// In ko, this message translates to:
  /// **'굿즈의 신'**
  String get badgeTitleCount09;

  /// No description provided for @badgeTitleSpend01.
  ///
  /// In ko, this message translates to:
  /// **'지갑 오픈'**
  String get badgeTitleSpend01;

  /// No description provided for @badgeTitleSpend02.
  ///
  /// In ko, this message translates to:
  /// **'소소한 플렉스'**
  String get badgeTitleSpend02;

  /// No description provided for @badgeTitleSpend03.
  ///
  /// In ko, this message translates to:
  /// **'비상금 브레이커'**
  String get badgeTitleSpend03;

  /// No description provided for @badgeTitleSpend04.
  ///
  /// In ko, this message translates to:
  /// **'지갑 브레이커'**
  String get badgeTitleSpend04;

  /// No description provided for @badgeTitleSpend05.
  ///
  /// In ko, this message translates to:
  /// **'명예 VIP'**
  String get badgeTitleSpend05;

  /// No description provided for @badgeTitleSpend06.
  ///
  /// In ko, this message translates to:
  /// **'월급 도둑'**
  String get badgeTitleSpend06;

  /// No description provided for @badgeTitleSpend07.
  ///
  /// In ko, this message translates to:
  /// **'통장 무소유'**
  String get badgeTitleSpend07;

  /// No description provided for @badgeTitleSpend08.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 대주주'**
  String get badgeTitleSpend08;

  /// No description provided for @badgeTitleSpend09.
  ///
  /// In ko, this message translates to:
  /// **'내 집 마련 포기자'**
  String get badgeTitleSpend09;

  /// No description provided for @badgeTitleOrg01.
  ///
  /// In ko, this message translates to:
  /// **'첫 기록의 시작'**
  String get badgeTitleOrg01;

  /// No description provided for @badgeDescriptionOrg01.
  ///
  /// In ko, this message translates to:
  /// **'상세 정보가 입력된 굿즈 1개 이상'**
  String get badgeDescriptionOrg01;

  /// No description provided for @badgeTitleOrg02.
  ///
  /// In ko, this message translates to:
  /// **'폴더 정리 입문'**
  String get badgeTitleOrg02;

  /// No description provided for @badgeDescriptionOrg02.
  ///
  /// In ko, this message translates to:
  /// **'사용자 폴더 1개 이상 생성'**
  String get badgeDescriptionOrg02;

  /// No description provided for @badgeTitleOrg03.
  ///
  /// In ko, this message translates to:
  /// **'카테고리 분류가'**
  String get badgeTitleOrg03;

  /// No description provided for @badgeDescriptionOrg03.
  ///
  /// In ko, this message translates to:
  /// **'카테고리가 입력된 굿즈 10개 이상'**
  String get badgeDescriptionOrg03;

  /// No description provided for @badgeTitleOrg04.
  ///
  /// In ko, this message translates to:
  /// **'정보 분석가'**
  String get badgeTitleOrg04;

  /// No description provided for @badgeDescriptionOrg04.
  ///
  /// In ko, this message translates to:
  /// **'공식 가격이 입력된 굿즈 10개 이상'**
  String get badgeDescriptionOrg04;

  /// No description provided for @badgeTitleOrg05.
  ///
  /// In ko, this message translates to:
  /// **'기본기 완성'**
  String get badgeTitleOrg05;

  /// No description provided for @badgeDescriptionOrg05.
  ///
  /// In ko, this message translates to:
  /// **'기본 정보가 완성된 굿즈 20개 이상'**
  String get badgeDescriptionOrg05;

  /// No description provided for @badgeTitleOrg06.
  ///
  /// In ko, this message translates to:
  /// **'수량 보유 전문가'**
  String get badgeTitleOrg06;

  /// No description provided for @badgeDescriptionOrg06.
  ///
  /// In ko, this message translates to:
  /// **'수량 3개 이상인 굿즈 1개 이상'**
  String get badgeDescriptionOrg06;

  /// No description provided for @badgeTitleOrg07.
  ///
  /// In ko, this message translates to:
  /// **'정리 백과사전'**
  String get badgeTitleOrg07;

  /// No description provided for @badgeDescriptionOrg07.
  ///
  /// In ko, this message translates to:
  /// **'관리 중인 폴더 5개 이상'**
  String get badgeDescriptionOrg07;

  /// No description provided for @badgeTitleOrg08.
  ///
  /// In ko, this message translates to:
  /// **'미개봉 보존가'**
  String get badgeTitleOrg08;

  /// No description provided for @badgeDescriptionOrg08.
  ///
  /// In ko, this message translates to:
  /// **'미개봉 굿즈 10개 이상'**
  String get badgeDescriptionOrg08;

  /// No description provided for @badgeTitleOrg09.
  ///
  /// In ko, this message translates to:
  /// **'정리의 마스터'**
  String get badgeTitleOrg09;

  /// No description provided for @badgeDescriptionOrg09.
  ///
  /// In ko, this message translates to:
  /// **'정리 활동 배지 5개 이상 획득'**
  String get badgeDescriptionOrg09;

  /// No description provided for @officialXAccounts.
  ///
  /// In ko, this message translates to:
  /// **'공식 X 계정'**
  String get officialXAccounts;

  /// No description provided for @officialXPost.
  ///
  /// In ko, this message translates to:
  /// **'공식 X 게시물'**
  String get officialXPost;

  /// No description provided for @officialXSource.
  ///
  /// In ko, this message translates to:
  /// **'출처: {account}'**
  String officialXSource(String account);

  /// No description provided for @officialXLoading.
  ///
  /// In ko, this message translates to:
  /// **'게시물을 불러오는 중…'**
  String get officialXLoading;

  /// No description provided for @officialXUnavailable.
  ///
  /// In ko, this message translates to:
  /// **'이 X 게시물을 불러올 수 없어요.'**
  String get officialXUnavailable;

  /// No description provided for @officialXTranslation.
  ///
  /// In ko, this message translates to:
  /// **'자동 번역'**
  String get officialXTranslation;

  /// No description provided for @badgeEmptySlot.
  ///
  /// In ko, this message translates to:
  /// **'빈 슬롯'**
  String get badgeEmptySlot;

  /// No description provided for @badgeChooseOwned.
  ///
  /// In ko, this message translates to:
  /// **'장착할 배지 선택'**
  String get badgeChooseOwned;

  /// No description provided for @badgeNoAvailable.
  ///
  /// In ko, this message translates to:
  /// **'장착할 수 있는 획득 배지가 없어요.'**
  String get badgeNoAvailable;

  /// No description provided for @badgeRemove.
  ///
  /// In ko, this message translates to:
  /// **'배지 장착 해제'**
  String get badgeRemove;

  /// No description provided for @badgeShowcaseBackground.
  ///
  /// In ko, this message translates to:
  /// **'배지 전시대 배경'**
  String get badgeShowcaseBackground;

  /// No description provided for @badgeBackgroundOff.
  ///
  /// In ko, this message translates to:
  /// **'해제'**
  String get badgeBackgroundOff;

  /// No description provided for @badgeBackgroundLinen.
  ///
  /// In ko, this message translates to:
  /// **'린넨'**
  String get badgeBackgroundLinen;

  /// No description provided for @badgeBackgroundCloud.
  ///
  /// In ko, this message translates to:
  /// **'구름'**
  String get badgeBackgroundCloud;

  /// No description provided for @badgeBackgroundPetal.
  ///
  /// In ko, this message translates to:
  /// **'꽃잎'**
  String get badgeBackgroundPetal;

  /// No description provided for @badgeBackgroundWave.
  ///
  /// In ko, this message translates to:
  /// **'물결'**
  String get badgeBackgroundWave;

  /// No description provided for @badgeBackgroundStars.
  ///
  /// In ko, this message translates to:
  /// **'별빛'**
  String get badgeBackgroundStars;

  /// No description provided for @badgeBackgroundHint.
  ///
  /// In ko, this message translates to:
  /// **'5레벨마다 새 배지 전시대 배경이 열려요.'**
  String get badgeBackgroundHint;

  /// No description provided for @deviceSignIn.
  ///
  /// In ko, this message translates to:
  /// **'이 기기에서 게스트로 시작하기'**
  String get deviceSignIn;

  /// No description provided for @home.
  ///
  /// In ko, this message translates to:
  /// **'홈'**
  String get home;

  /// No description provided for @board.
  ///
  /// In ko, this message translates to:
  /// **'게시판'**
  String get board;

  /// No description provided for @folders.
  ///
  /// In ko, this message translates to:
  /// **'폴더'**
  String get folders;

  /// No description provided for @calendar.
  ///
  /// In ko, this message translates to:
  /// **'캘린더'**
  String get calendar;

  /// No description provided for @settings.
  ///
  /// In ko, this message translates to:
  /// **'설정'**
  String get settings;

  /// No description provided for @homeSectionNotice.
  ///
  /// In ko, this message translates to:
  /// **'공지'**
  String get homeSectionNotice;

  /// No description provided for @homeSectionGoodsNews.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 소식'**
  String get homeSectionGoodsNews;

  /// No description provided for @homeSectionEvent.
  ///
  /// In ko, this message translates to:
  /// **'이벤트'**
  String get homeSectionEvent;

  /// No description provided for @boardSectionFreeTalk.
  ///
  /// In ko, this message translates to:
  /// **'자유 게시판'**
  String get boardSectionFreeTalk;

  /// No description provided for @boardSectionTrade.
  ///
  /// In ko, this message translates to:
  /// **'거래 게시판'**
  String get boardSectionTrade;

  /// No description provided for @boardSectionEventSchedule.
  ///
  /// In ko, this message translates to:
  /// **'행사 일정'**
  String get boardSectionEventSchedule;

  /// No description provided for @boardNewPost.
  ///
  /// In ko, this message translates to:
  /// **'새 글 쓰기'**
  String get boardNewPost;

  /// No description provided for @boardEmptyState.
  ///
  /// In ko, this message translates to:
  /// **'아직 등록된 글이 없습니다.'**
  String get boardEmptyState;

  /// No description provided for @boardComingSoon.
  ///
  /// In ko, this message translates to:
  /// **'게시판 기능은 곧 열립니다.'**
  String get boardComingSoon;

  /// No description provided for @languageLabel.
  ///
  /// In ko, this message translates to:
  /// **'언어'**
  String get languageLabel;

  /// No description provided for @languageHelp.
  ///
  /// In ko, this message translates to:
  /// **'앱에 표시할 언어를 선택하세요.'**
  String get languageHelp;

  /// No description provided for @korean.
  ///
  /// In ko, this message translates to:
  /// **'한국어'**
  String get korean;

  /// No description provided for @english.
  ///
  /// In ko, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @japanese.
  ///
  /// In ko, this message translates to:
  /// **'日本語'**
  String get japanese;

  /// No description provided for @chineseSimplified.
  ///
  /// In ko, this message translates to:
  /// **'简体中文'**
  String get chineseSimplified;

  /// No description provided for @chineseTraditional.
  ///
  /// In ko, this message translates to:
  /// **'繁體中文'**
  String get chineseTraditional;

  /// No description provided for @guest.
  ///
  /// In ko, this message translates to:
  /// **'게스트'**
  String get guest;

  /// No description provided for @loginRequiredAccountId.
  ///
  /// In ko, this message translates to:
  /// **'로그인이 필요합니다'**
  String get loginRequiredAccountId;

  /// No description provided for @authGuest.
  ///
  /// In ko, this message translates to:
  /// **'게스트'**
  String get authGuest;

  /// No description provided for @authLocal.
  ///
  /// In ko, this message translates to:
  /// **'일반 계정'**
  String get authLocal;

  /// No description provided for @authGoogle.
  ///
  /// In ko, this message translates to:
  /// **'구글 계정'**
  String get authGoogle;

  /// No description provided for @defaultFolderName.
  ///
  /// In ko, this message translates to:
  /// **'기본 폴더'**
  String get defaultFolderName;

  /// No description provided for @wishlistFolderName.
  ///
  /// In ko, this message translates to:
  /// **'위시리스트'**
  String get wishlistFolderName;

  /// No description provided for @sortByName.
  ///
  /// In ko, this message translates to:
  /// **'이름순'**
  String get sortByName;

  /// No description provided for @sortByGoodsCount.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 많은 순'**
  String get sortByGoodsCount;

  /// No description provided for @sortByPriceLow.
  ///
  /// In ko, this message translates to:
  /// **'가격 낮은 순'**
  String get sortByPriceLow;

  /// No description provided for @sortByPriceHigh.
  ///
  /// In ko, this message translates to:
  /// **'가격 높은 순'**
  String get sortByPriceHigh;

  /// No description provided for @sortBySeries.
  ///
  /// In ko, this message translates to:
  /// **'시리즈순'**
  String get sortBySeries;

  /// No description provided for @sortByCharacter.
  ///
  /// In ko, this message translates to:
  /// **'캐릭터순'**
  String get sortByCharacter;

  /// No description provided for @sortByCategory.
  ///
  /// In ko, this message translates to:
  /// **'카테고리순'**
  String get sortByCategory;

  /// No description provided for @sortByNewestPurchase.
  ///
  /// In ko, this message translates to:
  /// **'구매일 최신순'**
  String get sortByNewestPurchase;

  /// No description provided for @sortByOldestPurchase.
  ///
  /// In ko, this message translates to:
  /// **'구매일 오래된 순'**
  String get sortByOldestPurchase;

  /// No description provided for @sortByNewestRelease.
  ///
  /// In ko, this message translates to:
  /// **'발매일 최신순'**
  String get sortByNewestRelease;

  /// No description provided for @sortByOldestRelease.
  ///
  /// In ko, this message translates to:
  /// **'발매일 오래된 순'**
  String get sortByOldestRelease;

  /// No description provided for @sortByQuantity.
  ///
  /// In ko, this message translates to:
  /// **'수량 많은 순'**
  String get sortByQuantity;

  /// No description provided for @sortByFavorites.
  ///
  /// In ko, this message translates to:
  /// **'즐겨찾기 우선'**
  String get sortByFavorites;

  /// No description provided for @purchaseStateWished.
  ///
  /// In ko, this message translates to:
  /// **'위시'**
  String get purchaseStateWished;

  /// No description provided for @purchaseStateOrdered.
  ///
  /// In ko, this message translates to:
  /// **'주문함'**
  String get purchaseStateOrdered;

  /// No description provided for @purchaseStateArrived.
  ///
  /// In ko, this message translates to:
  /// **'도착'**
  String get purchaseStateArrived;

  /// No description provided for @purchaseStateOwned.
  ///
  /// In ko, this message translates to:
  /// **'보유 중'**
  String get purchaseStateOwned;

  /// No description provided for @markAsPurchased.
  ///
  /// In ko, this message translates to:
  /// **'구매 완료로 표시'**
  String get markAsPurchased;

  /// No description provided for @moveToOwnedFolder.
  ///
  /// In ko, this message translates to:
  /// **'보유 폴더로 이동'**
  String get moveToOwnedFolder;

  /// No description provided for @addToWishlist.
  ///
  /// In ko, this message translates to:
  /// **'위시리스트에 추가'**
  String get addToWishlist;

  /// No description provided for @currencyKrw.
  ///
  /// In ko, this message translates to:
  /// **'원 (KRW)'**
  String get currencyKrw;

  /// No description provided for @currencyUsd.
  ///
  /// In ko, this message translates to:
  /// **'달러 (USD)'**
  String get currencyUsd;

  /// No description provided for @currencyJpy.
  ///
  /// In ko, this message translates to:
  /// **'엔 (JPY)'**
  String get currencyJpy;

  /// No description provided for @currencyEur.
  ///
  /// In ko, this message translates to:
  /// **'유로 (EUR)'**
  String get currencyEur;

  /// No description provided for @currencyCny.
  ///
  /// In ko, this message translates to:
  /// **'위안 (CNY)'**
  String get currencyCny;

  /// No description provided for @tapToChangeCurrency.
  ///
  /// In ko, this message translates to:
  /// **'탭하여 통화 변경'**
  String get tapToChangeCurrency;

  /// No description provided for @categoryFigure.
  ///
  /// In ko, this message translates to:
  /// **'피규어'**
  String get categoryFigure;

  /// No description provided for @categoryPlush.
  ///
  /// In ko, this message translates to:
  /// **'봉제 인형'**
  String get categoryPlush;

  /// No description provided for @categoryPoster.
  ///
  /// In ko, this message translates to:
  /// **'포스터'**
  String get categoryPoster;

  /// No description provided for @categoryCard.
  ///
  /// In ko, this message translates to:
  /// **'카드'**
  String get categoryCard;

  /// No description provided for @categoryBadge.
  ///
  /// In ko, this message translates to:
  /// **'뱃지'**
  String get categoryBadge;

  /// No description provided for @categoryKeyring.
  ///
  /// In ko, this message translates to:
  /// **'키링'**
  String get categoryKeyring;

  /// No description provided for @categorySticker.
  ///
  /// In ko, this message translates to:
  /// **'스티커'**
  String get categorySticker;

  /// No description provided for @categoryStandee.
  ///
  /// In ko, this message translates to:
  /// **'스탠디'**
  String get categoryStandee;

  /// No description provided for @categoryPhotoCard.
  ///
  /// In ko, this message translates to:
  /// **'포토카드'**
  String get categoryPhotoCard;

  /// No description provided for @categoryArtBook.
  ///
  /// In ko, this message translates to:
  /// **'아트북'**
  String get categoryArtBook;

  /// No description provided for @categoryClothing.
  ///
  /// In ko, this message translates to:
  /// **'의류'**
  String get categoryClothing;

  /// No description provided for @categoryAccessory.
  ///
  /// In ko, this message translates to:
  /// **'액세서리'**
  String get categoryAccessory;

  /// No description provided for @categoryOther.
  ///
  /// In ko, this message translates to:
  /// **'기타'**
  String get categoryOther;

  /// No description provided for @totalGoodsCount.
  ///
  /// In ko, this message translates to:
  /// **'전체 굿즈'**
  String get totalGoodsCount;

  /// No description provided for @totalSpending.
  ///
  /// In ko, this message translates to:
  /// **'구매 비용'**
  String get totalSpending;

  /// No description provided for @exportCsv.
  ///
  /// In ko, this message translates to:
  /// **'CSV 내보내기'**
  String get exportCsv;

  /// No description provided for @csvExportedMessage.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 목록을 CSV로 저장했습니다.'**
  String get csvExportedMessage;

  /// No description provided for @csvExportFailed.
  ///
  /// In ko, this message translates to:
  /// **'CSV 내보내기에 실패했습니다.'**
  String get csvExportFailed;

  /// No description provided for @characterChartTitle.
  ///
  /// In ko, this message translates to:
  /// **'캐릭터별 굿즈 수'**
  String get characterChartTitle;

  /// No description provided for @categoryChartTitle.
  ///
  /// In ko, this message translates to:
  /// **'카테고리별 굿즈 수'**
  String get categoryChartTitle;

  /// No description provided for @noChartData.
  ///
  /// In ko, this message translates to:
  /// **'아직 표시할 데이터가 없습니다.'**
  String get noChartData;

  /// No description provided for @autocompleteHint.
  ///
  /// In ko, this message translates to:
  /// **'기존 입력값 검색 또는 새로 입력'**
  String get autocompleteHint;

  /// No description provided for @addNewValue.
  ///
  /// In ko, this message translates to:
  /// **'새로 추가'**
  String get addNewValue;

  /// No description provided for @releaseDateLabel.
  ///
  /// In ko, this message translates to:
  /// **'발매일'**
  String get releaseDateLabel;

  /// No description provided for @characterNameLabel.
  ///
  /// In ko, this message translates to:
  /// **'캐릭터'**
  String get characterNameLabel;

  /// No description provided for @selectDate.
  ///
  /// In ko, this message translates to:
  /// **'날짜 선택'**
  String get selectDate;

  /// No description provided for @backupStatusLoggedOut.
  ///
  /// In ko, this message translates to:
  /// **'로그인 후 백업 상태를 확인할 수 있습니다.'**
  String get backupStatusLoggedOut;

  /// No description provided for @backupStatusGoogle.
  ///
  /// In ko, this message translates to:
  /// **'개인 Google Drive 백업을 사용할 수 있습니다.'**
  String get backupStatusGoogle;

  /// No description provided for @backupStatusLocal.
  ///
  /// In ko, this message translates to:
  /// **'일반 계정은 추후 클라우드 백업을 지원할 예정입니다.'**
  String get backupStatusLocal;

  /// No description provided for @googleUnsupported.
  ///
  /// In ko, this message translates to:
  /// **'현재 플랫폼에서는 구글 로그인을 지원하지 않습니다.'**
  String get googleUnsupported;

  /// No description provided for @googleNotConfigured.
  ///
  /// In ko, this message translates to:
  /// **'구글 로그인 설정이 아직 완료되지 않았습니다.'**
  String get googleNotConfigured;

  /// No description provided for @googleConfigError.
  ///
  /// In ko, this message translates to:
  /// **'구글 로그인 설정이 완료되지 않았거나 인증에 실패했습니다. Android 패키지명과 SHA-1, iOS Client ID와 URL Scheme 설정을 확인하세요.'**
  String get googleConfigError;

  /// No description provided for @googleInitializing.
  ///
  /// In ko, this message translates to:
  /// **'구글 로그인을 초기화하는 중입니다.'**
  String get googleInitializing;

  /// No description provided for @googleBackupEnabled.
  ///
  /// In ko, this message translates to:
  /// **'구글 계정으로 로그인하면 계정 정보와 프로필 사진을 가져오고 Google Drive 백업을 준비할 수 있습니다.'**
  String get googleBackupEnabled;

  /// No description provided for @googleAccountIdLocked.
  ///
  /// In ko, this message translates to:
  /// **'구글 로그인 계정은 아이디를 변경할 수 없습니다.'**
  String get googleAccountIdLocked;

  /// No description provided for @accountIdHelp.
  ///
  /// In ko, this message translates to:
  /// **'영문과 숫자만 사용할 수 있습니다.'**
  String get accountIdHelp;

  /// No description provided for @tagHelp.
  ///
  /// In ko, this message translates to:
  /// **'영문과 숫자만 사용할 수 있고 띄어쓰기는 지원하지 않습니다.'**
  String get tagHelp;

  /// No description provided for @profileSaveError.
  ///
  /// In ko, this message translates to:
  /// **'프로필 정보를 저장할 수 없습니다. 태그와 아이디 형식을 확인해주세요.'**
  String get profileSaveError;

  /// No description provided for @todayRecommendation.
  ///
  /// In ko, this message translates to:
  /// **'오늘의 추천'**
  String get todayRecommendation;

  /// No description provided for @close.
  ///
  /// In ko, this message translates to:
  /// **'닫기'**
  String get close;

  /// No description provided for @cameraCapture.
  ///
  /// In ko, this message translates to:
  /// **'카메라로 촬영'**
  String get cameraCapture;

  /// No description provided for @chooseFromLibrary.
  ///
  /// In ko, this message translates to:
  /// **'앨범에서 선택'**
  String get chooseFromLibrary;

  /// No description provided for @editProfile.
  ///
  /// In ko, this message translates to:
  /// **'프로필 수정'**
  String get editProfile;

  /// No description provided for @displayName.
  ///
  /// In ko, this message translates to:
  /// **'닉네임'**
  String get displayName;

  /// No description provided for @accountId.
  ///
  /// In ko, this message translates to:
  /// **'아이디'**
  String get accountId;

  /// No description provided for @tag.
  ///
  /// In ko, this message translates to:
  /// **'태그'**
  String get tag;

  /// No description provided for @cancel.
  ///
  /// In ko, this message translates to:
  /// **'취소'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In ko, this message translates to:
  /// **'저장'**
  String get save;

  /// No description provided for @login.
  ///
  /// In ko, this message translates to:
  /// **'로그인'**
  String get login;

  /// No description provided for @loginWithGoogle.
  ///
  /// In ko, this message translates to:
  /// **'구글로 로그인'**
  String get loginWithGoogle;

  /// No description provided for @signOut.
  ///
  /// In ko, this message translates to:
  /// **'로그아웃'**
  String get signOut;

  /// No description provided for @theme.
  ///
  /// In ko, this message translates to:
  /// **'테마'**
  String get theme;

  /// No description provided for @darkMode.
  ///
  /// In ko, this message translates to:
  /// **'다크 모드'**
  String get darkMode;

  /// No description provided for @pushEnabled.
  ///
  /// In ko, this message translates to:
  /// **'알림 받기'**
  String get pushEnabled;

  /// No description provided for @support.
  ///
  /// In ko, this message translates to:
  /// **'문의하기'**
  String get support;

  /// No description provided for @homeSectionBanner.
  ///
  /// In ko, this message translates to:
  /// **'추천 배너'**
  String get homeSectionBanner;

  /// No description provided for @homeSectionNews.
  ///
  /// In ko, this message translates to:
  /// **'소식'**
  String get homeSectionNews;

  /// No description provided for @homeBadgeShowcase.
  ///
  /// In ko, this message translates to:
  /// **'배지 전시대'**
  String get homeBadgeShowcase;

  /// No description provided for @noEquippedBadges.
  ///
  /// In ko, this message translates to:
  /// **'아직 장착한 배지가 없습니다.'**
  String get noEquippedBadges;

  /// No description provided for @folderCountLabel.
  ///
  /// In ko, this message translates to:
  /// **'폴더'**
  String get folderCountLabel;

  /// No description provided for @goodsCountLabel.
  ///
  /// In ko, this message translates to:
  /// **'굿즈'**
  String get goodsCountLabel;

  /// No description provided for @badgeCountLabel.
  ///
  /// In ko, this message translates to:
  /// **'배지'**
  String get badgeCountLabel;

  /// No description provided for @inquiryCategoryGeneral.
  ///
  /// In ko, this message translates to:
  /// **'일반 문의'**
  String get inquiryCategoryGeneral;

  /// No description provided for @inquiryCategoryBug.
  ///
  /// In ko, this message translates to:
  /// **'버그 제보'**
  String get inquiryCategoryBug;

  /// No description provided for @inquiryCategoryAccount.
  ///
  /// In ko, this message translates to:
  /// **'계정 문의'**
  String get inquiryCategoryAccount;

  /// No description provided for @inquiryCategoryPayment.
  ///
  /// In ko, this message translates to:
  /// **'결제 문의'**
  String get inquiryCategoryPayment;

  /// No description provided for @inquiryCategoryFeature.
  ///
  /// In ko, this message translates to:
  /// **'기능 제안'**
  String get inquiryCategoryFeature;

  /// No description provided for @inquiryCategoryLabel.
  ///
  /// In ko, this message translates to:
  /// **'문의 카테고리'**
  String get inquiryCategoryLabel;

  /// No description provided for @inquiryTitleLabel.
  ///
  /// In ko, this message translates to:
  /// **'제목'**
  String get inquiryTitleLabel;

  /// No description provided for @inquiryTitleRequired.
  ///
  /// In ko, this message translates to:
  /// **'제목을 입력해 주세요.'**
  String get inquiryTitleRequired;

  /// No description provided for @inquiryContentLabel.
  ///
  /// In ko, this message translates to:
  /// **'문의 내용'**
  String get inquiryContentLabel;

  /// No description provided for @inquiryContentRequired.
  ///
  /// In ko, this message translates to:
  /// **'문의 내용을 입력해 주세요.'**
  String get inquiryContentRequired;

  /// No description provided for @supportFormHeader.
  ///
  /// In ko, this message translates to:
  /// **'문의 메일 작성'**
  String get supportFormHeader;

  /// No description provided for @supportFormDescription.
  ///
  /// In ko, this message translates to:
  /// **'문의 내용을 작성하면 deokivecs@gmail.com으로 메일 작성 화면이 열립니다.'**
  String get supportFormDescription;

  /// No description provided for @openMailComposer.
  ///
  /// In ko, this message translates to:
  /// **'메일 작성 열기'**
  String get openMailComposer;

  /// No description provided for @mailLaunchFailed.
  ///
  /// In ko, this message translates to:
  /// **'메일 앱을 열 수 없습니다. 메일 앱 설정을 확인해 주세요.'**
  String get mailLaunchFailed;

  /// No description provided for @mailComposeOpened.
  ///
  /// In ko, this message translates to:
  /// **'메일 작성 화면을 열었습니다. 보내기를 누르면 문의가 접수됩니다.'**
  String get mailComposeOpened;

  /// No description provided for @myInquiries.
  ///
  /// In ko, this message translates to:
  /// **'내 문의'**
  String get myInquiries;

  /// No description provided for @noInquiries.
  ///
  /// In ko, this message translates to:
  /// **'아직 등록한 문의가 없어요.'**
  String get noInquiries;

  /// No description provided for @inquiryAnswered.
  ///
  /// In ko, this message translates to:
  /// **'답변 완료'**
  String get inquiryAnswered;

  /// No description provided for @inquiryPending.
  ///
  /// In ko, this message translates to:
  /// **'답변 대기'**
  String get inquiryPending;

  /// No description provided for @inquiryDetailTitle.
  ///
  /// In ko, this message translates to:
  /// **'문의 상세'**
  String get inquiryDetailTitle;

  /// No description provided for @adminAnswer.
  ///
  /// In ko, this message translates to:
  /// **'관리자 답변'**
  String get adminAnswer;

  /// No description provided for @noAnswerYet.
  ///
  /// In ko, this message translates to:
  /// **'아직 답변이 등록되지 않았어요.'**
  String get noAnswerYet;

  /// No description provided for @newsDetailTitle.
  ///
  /// In ko, this message translates to:
  /// **'소식 상세'**
  String get newsDetailTitle;

  /// No description provided for @noNewsPosts.
  ///
  /// In ko, this message translates to:
  /// **'아직 등록된 글이 없습니다.'**
  String get noNewsPosts;

  /// No description provided for @authLoginTab.
  ///
  /// In ko, this message translates to:
  /// **'로그인'**
  String get authLoginTab;

  /// No description provided for @authSignupTab.
  ///
  /// In ko, this message translates to:
  /// **'회원가입'**
  String get authSignupTab;

  /// No description provided for @authNicknameLabel.
  ///
  /// In ko, this message translates to:
  /// **'닉네임'**
  String get authNicknameLabel;

  /// No description provided for @authPasswordLabel.
  ///
  /// In ko, this message translates to:
  /// **'비밀번호'**
  String get authPasswordLabel;

  /// No description provided for @authPasswordConfirmLabel.
  ///
  /// In ko, this message translates to:
  /// **'비밀번호 확인'**
  String get authPasswordConfirmLabel;

  /// No description provided for @authKeepSignedIn.
  ///
  /// In ko, this message translates to:
  /// **'로그인 유지'**
  String get authKeepSignedIn;

  /// No description provided for @authForgotPassword.
  ///
  /// In ko, this message translates to:
  /// **'비밀번호 찾기'**
  String get authForgotPassword;

  /// No description provided for @authForgotPasswordEnterId.
  ///
  /// In ko, this message translates to:
  /// **'가입한 아이디'**
  String get authForgotPasswordEnterId;

  /// No description provided for @authCompleteSignup.
  ///
  /// In ko, this message translates to:
  /// **'회원가입 완료'**
  String get authCompleteSignup;

  /// No description provided for @authMsgIdPasswordRequired.
  ///
  /// In ko, this message translates to:
  /// **'아이디와 비밀번호를 입력해주세요.'**
  String get authMsgIdPasswordRequired;

  /// No description provided for @authMsgIdInvalidChars.
  ///
  /// In ko, this message translates to:
  /// **'아이디는 영문과 숫자만 사용할 수 있습니다.'**
  String get authMsgIdInvalidChars;

  /// No description provided for @authMsgNicknameRequired.
  ///
  /// In ko, this message translates to:
  /// **'닉네임을 입력해주세요.'**
  String get authMsgNicknameRequired;

  /// No description provided for @authMsgPasswordMismatch.
  ///
  /// In ko, this message translates to:
  /// **'비밀번호 확인이 일치하지 않습니다.'**
  String get authMsgPasswordMismatch;

  /// No description provided for @authMsgPasswordTooShort.
  ///
  /// In ko, this message translates to:
  /// **'비밀번호는 6자 이상이어야 합니다.'**
  String get authMsgPasswordTooShort;

  /// No description provided for @authMsgIdTaken.
  ///
  /// In ko, this message translates to:
  /// **'이미 사용 중인 아이디입니다.'**
  String get authMsgIdTaken;

  /// No description provided for @authMsgLoginFailed.
  ///
  /// In ko, this message translates to:
  /// **'등록된 계정 정보와 일치하지 않습니다.'**
  String get authMsgLoginFailed;

  /// No description provided for @authMsgIdEmptyOnReset.
  ///
  /// In ko, this message translates to:
  /// **'아이디를 입력해주세요.'**
  String get authMsgIdEmptyOnReset;

  /// No description provided for @authMsgResetSent.
  ///
  /// In ko, this message translates to:
  /// **'{id} 계정의 비밀번호 찾기 기능은 추후 연결됩니다.'**
  String authMsgResetSent(String id);

  /// No description provided for @authSignupNoticeTagPrefix.
  ///
  /// In ko, this message translates to:
  /// **'첫 태그는 {tag} 로 생성됩니다.'**
  String authSignupNoticeTagPrefix(String tag);

  /// No description provided for @authSignupNoticeTagBody.
  ///
  /// In ko, this message translates to:
  /// **'회원가입 순서대로 @deokive 뒤에 번호가 붙고, 이후 설정에서 원하는 태그로 바꿀 수 있습니다. 태그는 영문과 숫자만 사용할 수 있습니다.'**
  String get authSignupNoticeTagBody;

  /// No description provided for @authSignupNoticeBackup.
  ///
  /// In ko, this message translates to:
  /// **'일반 회원가입 정보는 로컬 DB에 저장됩니다. 일반 계정은 주기적인 클라우드 백업이 제한될 수 있으며 Google Drive 백업은 구글 로그인 계정에서 사용될 예정입니다.'**
  String get authSignupNoticeBackup;

  /// No description provided for @raidTab.
  ///
  /// In ko, this message translates to:
  /// **'토벌'**
  String get raidTab;

  /// No description provided for @mapTab.
  ///
  /// In ko, this message translates to:
  /// **'지도'**
  String get mapTab;

  /// No description provided for @editAccountTag.
  ///
  /// In ko, this message translates to:
  /// **'계정 태그 수정'**
  String get editAccountTag;

  /// No description provided for @invalidAccountTag.
  ///
  /// In ko, this message translates to:
  /// **'영문·숫자·밑줄 2~20자를 입력해 주세요. admin과 deokive 숫자 태그는 예약되어 있어요.'**
  String get invalidAccountTag;

  /// No description provided for @accountTagTaken.
  ///
  /// In ko, this message translates to:
  /// **'이미 사용 중인 태그예요.'**
  String get accountTagTaken;

  /// No description provided for @accountTagUnavailable.
  ///
  /// In ko, this message translates to:
  /// **'계정 태그를 불러올 수 없어요.'**
  String get accountTagUnavailable;

  /// No description provided for @retry.
  ///
  /// In ko, this message translates to:
  /// **'다시 시도'**
  String get retry;

  /// No description provided for @confirm.
  ///
  /// In ko, this message translates to:
  /// **'확인'**
  String get confirm;

  /// No description provided for @continueAction.
  ///
  /// In ko, this message translates to:
  /// **'계속'**
  String get continueAction;

  /// No description provided for @calendarCreate.
  ///
  /// In ko, this message translates to:
  /// **'일정 생성'**
  String get calendarCreate;

  /// No description provided for @calendarEdit.
  ///
  /// In ko, this message translates to:
  /// **'일정 수정'**
  String get calendarEdit;

  /// No description provided for @calendarEventName.
  ///
  /// In ko, this message translates to:
  /// **'일정명'**
  String get calendarEventName;

  /// No description provided for @calendarStart.
  ///
  /// In ko, this message translates to:
  /// **'시작'**
  String get calendarStart;

  /// No description provided for @calendarEnd.
  ///
  /// In ko, this message translates to:
  /// **'종료'**
  String get calendarEnd;

  /// No description provided for @chooseColor.
  ///
  /// In ko, this message translates to:
  /// **'색상 선택'**
  String get chooseColor;

  /// No description provided for @memo.
  ///
  /// In ko, this message translates to:
  /// **'메모'**
  String get memo;

  /// No description provided for @calendarNameRequired.
  ///
  /// In ko, this message translates to:
  /// **'일정명을 입력해 주세요.'**
  String get calendarNameRequired;

  /// No description provided for @calendarEndAfterStart.
  ///
  /// In ko, this message translates to:
  /// **'종료 시간은 시작 시간보다 늦어야 해요.'**
  String get calendarEndAfterStart;

  /// No description provided for @calendarLoginRequired.
  ///
  /// In ko, this message translates to:
  /// **'로그인 후에만 일정을 추가할 수 있습니다.'**
  String get calendarLoginRequired;

  /// No description provided for @calendarEmpty.
  ///
  /// In ko, this message translates to:
  /// **'등록된 일정이 없습니다.'**
  String get calendarEmpty;

  /// No description provided for @calendarDelete.
  ///
  /// In ko, this message translates to:
  /// **'일정 삭제'**
  String get calendarDelete;

  /// No description provided for @calendarDeletePrompt.
  ///
  /// In ko, this message translates to:
  /// **'이 일정을 삭제할까요? 삭제한 일정은 복구할 수 없어요.'**
  String get calendarDeletePrompt;

  /// No description provided for @deleteAction.
  ///
  /// In ko, this message translates to:
  /// **'삭제'**
  String get deleteAction;

  /// No description provided for @avatarTitle.
  ///
  /// In ko, this message translates to:
  /// **'아바타 꾸미기'**
  String get avatarTitle;

  /// No description provided for @avatarBackground.
  ///
  /// In ko, this message translates to:
  /// **'배경'**
  String get avatarBackground;

  /// No description provided for @avatarBody.
  ///
  /// In ko, this message translates to:
  /// **'몸'**
  String get avatarBody;

  /// No description provided for @avatarHair.
  ///
  /// In ko, this message translates to:
  /// **'머리'**
  String get avatarHair;

  /// No description provided for @avatarOutfit.
  ///
  /// In ko, this message translates to:
  /// **'의상'**
  String get avatarOutfit;

  /// No description provided for @avatarAccessory.
  ///
  /// In ko, this message translates to:
  /// **'소품'**
  String get avatarAccessory;

  /// No description provided for @avatarSkinTone.
  ///
  /// In ko, this message translates to:
  /// **'피부색'**
  String get avatarSkinTone;

  /// No description provided for @avatarHairColor.
  ///
  /// In ko, this message translates to:
  /// **'머리색'**
  String get avatarHairColor;

  /// No description provided for @avatarUnset.
  ///
  /// In ko, this message translates to:
  /// **'미설정'**
  String get avatarUnset;

  /// No description provided for @avatarMasculine.
  ///
  /// In ko, this message translates to:
  /// **'남자 몸'**
  String get avatarMasculine;

  /// No description provided for @avatarFeminine.
  ///
  /// In ko, this message translates to:
  /// **'여자 몸'**
  String get avatarFeminine;

  /// No description provided for @avatarBob.
  ///
  /// In ko, this message translates to:
  /// **'초코송이 단발'**
  String get avatarBob;

  /// No description provided for @avatarAntlers.
  ///
  /// In ko, this message translates to:
  /// **'루돌프 머리띠'**
  String get avatarAntlers;

  /// No description provided for @avatarNose.
  ///
  /// In ko, this message translates to:
  /// **'루돌프 사슴코'**
  String get avatarNose;

  /// No description provided for @avatarBag.
  ///
  /// In ko, this message translates to:
  /// **'가방'**
  String get avatarBag;

  /// No description provided for @avatarRibbon.
  ///
  /// In ko, this message translates to:
  /// **'빨간 리본'**
  String get avatarRibbon;

  /// No description provided for @colorBasic.
  ///
  /// In ko, this message translates to:
  /// **'기본'**
  String get colorBasic;

  /// No description provided for @colorLight.
  ///
  /// In ko, this message translates to:
  /// **'밝은 톤'**
  String get colorLight;

  /// No description provided for @colorPeach.
  ///
  /// In ko, this message translates to:
  /// **'살구 톤'**
  String get colorPeach;

  /// No description provided for @colorTan.
  ///
  /// In ko, this message translates to:
  /// **'태닝'**
  String get colorTan;

  /// No description provided for @colorBrown.
  ///
  /// In ko, this message translates to:
  /// **'브라운'**
  String get colorBrown;

  /// No description provided for @colorBlue.
  ///
  /// In ko, this message translates to:
  /// **'블루'**
  String get colorBlue;

  /// No description provided for @colorPurple.
  ///
  /// In ko, this message translates to:
  /// **'퍼플'**
  String get colorPurple;

  /// No description provided for @colorPink.
  ///
  /// In ko, this message translates to:
  /// **'핑크'**
  String get colorPink;

  /// No description provided for @colorBlack.
  ///
  /// In ko, this message translates to:
  /// **'블랙'**
  String get colorBlack;

  /// No description provided for @colorCamel.
  ///
  /// In ko, this message translates to:
  /// **'카멜'**
  String get colorCamel;

  /// No description provided for @colorMint.
  ///
  /// In ko, this message translates to:
  /// **'민트'**
  String get colorMint;

  /// No description provided for @deviceBackupTitle.
  ///
  /// In ko, this message translates to:
  /// **'백업 및 기기 이동'**
  String get deviceBackupTitle;

  /// No description provided for @deviceBackupDescription.
  ///
  /// In ko, this message translates to:
  /// **'로그인 없이 굿즈, 폴더, 사진, 개인 일정, 가계부를 옮길 수 있어요. 받는 기기를 기기 모드로 시작하면 닉네임과 프로필 꾸미기도 복원돼요. 이 화면에서 받은 백업 파일을 불러오고 파일은 안전한 곳에 보관하세요.'**
  String get deviceBackupDescription;

  /// No description provided for @deviceBackupSave.
  ///
  /// In ko, this message translates to:
  /// **'백업 파일 저장'**
  String get deviceBackupSave;

  /// No description provided for @deviceBackupShare.
  ///
  /// In ko, this message translates to:
  /// **'다른 기기로 보내기'**
  String get deviceBackupShare;

  /// No description provided for @deviceBackupRestore.
  ///
  /// In ko, this message translates to:
  /// **'백업 파일 불러오기'**
  String get deviceBackupRestore;

  /// No description provided for @deviceBackupReplace.
  ///
  /// In ko, this message translates to:
  /// **'이 기기의 현재 기록과, 기기 모드에서 복원 가능한 프로필을 백업 내용으로 교체해요. 지금 데이터를 보관하려면 먼저 백업 파일을 저장하세요.'**
  String get deviceBackupReplace;

  /// No description provided for @deviceBackupFileSaved.
  ///
  /// In ko, this message translates to:
  /// **'백업 파일을 저장했어요.'**
  String get deviceBackupFileSaved;

  /// No description provided for @deviceBackupInvalidFile.
  ///
  /// In ko, this message translates to:
  /// **'덕카이브 백업 파일을 확인해 주세요.'**
  String get deviceBackupInvalidFile;

  /// No description provided for @deviceBackupError.
  ///
  /// In ko, this message translates to:
  /// **'백업 작업을 완료하지 못했어요. 파일과 기기의 저장 공간을 확인하고, 이전 온라인 백업이라면 인터넷 연결을 확인해 주세요.'**
  String get deviceBackupError;

  /// No description provided for @deviceBackupRecoverLegacy.
  ///
  /// In ko, this message translates to:
  /// **'이전 온라인 백업 복구'**
  String get deviceBackupRecoverLegacy;

  /// No description provided for @cloudBackup.
  ///
  /// In ko, this message translates to:
  /// **'계정 백업'**
  String get cloudBackup;

  /// No description provided for @cloudKakao.
  ///
  /// In ko, this message translates to:
  /// **'카카오로 계속하기'**
  String get cloudKakao;

  /// No description provided for @cloudGoogle.
  ///
  /// In ko, this message translates to:
  /// **'Google로 계속하기'**
  String get cloudGoogle;

  /// No description provided for @cloudCreateProfile.
  ///
  /// In ko, this message translates to:
  /// **'덕이브 프로필 만들기'**
  String get cloudCreateProfile;

  /// No description provided for @cloudNickname.
  ///
  /// In ko, this message translates to:
  /// **'덕이브 닉네임'**
  String get cloudNickname;

  /// No description provided for @cloudNicknameHelp.
  ///
  /// In ko, this message translates to:
  /// **'한글, 영문, 숫자, 밑줄로 닉네임을 입력해 주세요.'**
  String get cloudNicknameHelp;

  /// No description provided for @cloudSaveProfile.
  ///
  /// In ko, this message translates to:
  /// **'프로필 저장'**
  String get cloudSaveProfile;

  /// No description provided for @cloudUpload.
  ///
  /// In ko, this message translates to:
  /// **'이 기기의 데이터를 클라우드에 저장'**
  String get cloudUpload;

  /// No description provided for @cloudDownload.
  ///
  /// In ko, this message translates to:
  /// **'클라우드에서 이 기기로 불러오기'**
  String get cloudDownload;

  /// No description provided for @cloudSignOut.
  ///
  /// In ko, this message translates to:
  /// **'클라우드 계정 로그아웃'**
  String get cloudSignOut;

  /// No description provided for @cloudNeedsHttps.
  ///
  /// In ko, this message translates to:
  /// **'계정 로그인은 HTTPS로 열린 웹 앱에서 사용할 수 있어요.'**
  String get cloudNeedsHttps;

  /// No description provided for @cloudIntro.
  ///
  /// In ko, this message translates to:
  /// **'굿즈, 폴더, 사진, 개인 일정과 가계부가 계정에 자동으로 저장돼요.'**
  String get cloudIntro;

  /// No description provided for @cloudQuotaTitle.
  ///
  /// In ko, this message translates to:
  /// **'무료 저장 한도를 모두 사용했어요'**
  String get cloudQuotaTitle;

  /// No description provided for @cloudQuotaBody.
  ///
  /// In ko, this message translates to:
  /// **'계정 프로필을 저장하지 못했어요. 이 기기의 기록과 백업 파일은 계속 사용할 수 있어요.'**
  String get cloudQuotaBody;

  /// No description provided for @cloudConflictTitle.
  ///
  /// In ko, this message translates to:
  /// **'다른 기기에서 백업이 바뀌었어요'**
  String get cloudConflictTitle;

  /// No description provided for @cloudConflictBody.
  ///
  /// In ko, this message translates to:
  /// **'다른 기기에서 백업이 변경됐어요. 계정 메뉴에서 다시 확인해 주세요.'**
  String get cloudConflictBody;

  /// No description provided for @cloudConnectionError.
  ///
  /// In ko, this message translates to:
  /// **'클라우드에 연결할 수 없어요'**
  String get cloudConnectionError;

  /// No description provided for @cloudConnectionHelp.
  ///
  /// In ko, this message translates to:
  /// **'프로젝트 설정과 인터넷 연결을 확인해 주세요.'**
  String get cloudConnectionHelp;

  /// No description provided for @cloudActionError.
  ///
  /// In ko, this message translates to:
  /// **'작업을 완료할 수 없어요'**
  String get cloudActionError;

  /// No description provided for @cloudActionHelp.
  ///
  /// In ko, this message translates to:
  /// **'로그인 상태와 인터넷 연결을 확인해 주세요.'**
  String get cloudActionHelp;

  /// No description provided for @cloudGoogleUnavailable.
  ///
  /// In ko, this message translates to:
  /// **'지금은 지원이 안됩니다'**
  String get cloudGoogleUnavailable;

  /// No description provided for @cloudGoogleAlternative.
  ///
  /// In ko, this message translates to:
  /// **'카카오로 로그인해 주세요.'**
  String get cloudGoogleAlternative;

  /// No description provided for @cloudSavePrompt.
  ///
  /// In ko, this message translates to:
  /// **'클라우드에 저장할까요?'**
  String get cloudSavePrompt;

  /// No description provided for @cloudFirstSave.
  ///
  /// In ko, this message translates to:
  /// **'이 기기의 굿즈, 폴더, 개인 일정, 가계부 기록을 로그인한 계정에 저장해요.'**
  String get cloudFirstSave;

  /// No description provided for @cloudReplaceBackup.
  ///
  /// In ko, this message translates to:
  /// **'이 기기의 굿즈, 폴더, 개인 일정, 가계부 기록으로 이 계정의 이전 백업을 교체해요.'**
  String get cloudReplaceBackup;

  /// No description provided for @cloudSaved.
  ///
  /// In ko, this message translates to:
  /// **'클라우드에 저장했어요.'**
  String get cloudSaved;

  /// No description provided for @cloudNoBackup.
  ///
  /// In ko, this message translates to:
  /// **'저장된 백업이 없어요'**
  String get cloudNoBackup;

  /// No description provided for @cloudNoBackupHelp.
  ///
  /// In ko, this message translates to:
  /// **'다른 기기에서 먼저 클라우드에 저장해 주세요.'**
  String get cloudNoBackupHelp;

  /// No description provided for @cloudRestorePrompt.
  ///
  /// In ko, this message translates to:
  /// **'클라우드 백업을 불러올까요?'**
  String get cloudRestorePrompt;

  /// No description provided for @cloudReplaceDevice.
  ///
  /// In ko, this message translates to:
  /// **'이 기기의 굿즈, 폴더, 개인 일정, 가계부 기록을 선택한 계정의 백업으로 교체해요.'**
  String get cloudReplaceDevice;

  /// No description provided for @cloudRestored.
  ///
  /// In ko, this message translates to:
  /// **'이 기기에 백업을 불러왔어요.'**
  String get cloudRestored;

  /// No description provided for @deletePostTitle.
  ///
  /// In ko, this message translates to:
  /// **'게시글 삭제'**
  String get deletePostTitle;

  /// No description provided for @deleteSelectedPosts.
  ///
  /// In ko, this message translates to:
  /// **'선택한 게시글 {count}개를 삭제할까요? 이 작업은 되돌릴 수 없어요.'**
  String deleteSelectedPosts(int count);

  /// No description provided for @deletePostNamed.
  ///
  /// In ko, this message translates to:
  /// **'“{title}” 글을 삭제할까요? 삭제한 글은 복구할 수 없어요.'**
  String deletePostNamed(String title);

  /// No description provided for @deletePostPrompt.
  ///
  /// In ko, this message translates to:
  /// **'이 게시글을 삭제할까요?'**
  String get deletePostPrompt;

  /// No description provided for @deleteTradeTitle.
  ///
  /// In ko, this message translates to:
  /// **'거래 글 삭제'**
  String get deleteTradeTitle;

  /// No description provided for @deleteTradePrompt.
  ///
  /// In ko, this message translates to:
  /// **'이 거래 글을 삭제할까요?'**
  String get deleteTradePrompt;

  /// No description provided for @catalogAddConfirm.
  ///
  /// In ko, this message translates to:
  /// **'이 굿즈를 내 굿즈함에 추가하겠습니까?'**
  String get catalogAddConfirm;

  /// No description provided for @moveToFolderPrompt.
  ///
  /// In ko, this message translates to:
  /// **'어느 폴더로 옮길까요?'**
  String get moveToFolderPrompt;

  /// No description provided for @deleteGoodsTitle.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 삭제'**
  String get deleteGoodsTitle;

  /// No description provided for @deleteGoodsPrompt.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 {count}개를 삭제할까요?'**
  String deleteGoodsPrompt(int count);

  /// No description provided for @unlinkDeviceTitle.
  ///
  /// In ko, this message translates to:
  /// **'탈퇴하기'**
  String get unlinkDeviceTitle;

  /// No description provided for @unlinkDevicePrompt.
  ///
  /// In ko, this message translates to:
  /// **'이 기기의 닉네임 연결을 해제할까요? 기기에 저장된 굿즈 데이터는 유지돼요.'**
  String get unlinkDevicePrompt;

  /// No description provided for @newCommentNotice.
  ///
  /// In ko, this message translates to:
  /// **'새 댓글 알림'**
  String get newCommentNotice;

  /// No description provided for @informationTab.
  ///
  /// In ko, this message translates to:
  /// **'정보'**
  String get informationTab;

  /// No description provided for @informationBoard.
  ///
  /// In ko, this message translates to:
  /// **'정보게시판'**
  String get informationBoard;

  /// No description provided for @informationArchive.
  ///
  /// In ko, this message translates to:
  /// **'정보 저장소'**
  String get informationArchive;

  /// No description provided for @informationAllGenres.
  ///
  /// In ko, this message translates to:
  /// **'전체'**
  String get informationAllGenres;

  /// No description provided for @informationChiikawa.
  ///
  /// In ko, this message translates to:
  /// **'치이카와'**
  String get informationChiikawa;

  /// No description provided for @informationPokemon.
  ///
  /// In ko, this message translates to:
  /// **'포켓몬'**
  String get informationPokemon;

  /// No description provided for @informationFigures.
  ///
  /// In ko, this message translates to:
  /// **'피규어'**
  String get informationFigures;

  /// No description provided for @informationLottery.
  ///
  /// In ko, this message translates to:
  /// **'쿠지'**
  String get informationLottery;

  /// No description provided for @informationOther.
  ///
  /// In ko, this message translates to:
  /// **'기타'**
  String get informationOther;

  /// No description provided for @informationEmpty.
  ///
  /// In ko, this message translates to:
  /// **'등록된 정보글이 없어요.'**
  String get informationEmpty;

  /// No description provided for @informationArchiveEmpty.
  ///
  /// In ko, this message translates to:
  /// **'저장한 정보글이 없어요.'**
  String get informationArchiveEmpty;

  /// No description provided for @informationLike.
  ///
  /// In ko, this message translates to:
  /// **'하트'**
  String get informationLike;

  /// No description provided for @informationUnlike.
  ///
  /// In ko, this message translates to:
  /// **'하트 취소'**
  String get informationUnlike;

  /// No description provided for @informationViews.
  ///
  /// In ko, this message translates to:
  /// **'조회수'**
  String get informationViews;

  /// No description provided for @informationSave.
  ///
  /// In ko, this message translates to:
  /// **'글 저장'**
  String get informationSave;

  /// No description provided for @informationUnsave.
  ///
  /// In ko, this message translates to:
  /// **'저장 해제'**
  String get informationUnsave;

  /// No description provided for @informationSource.
  ///
  /// In ko, this message translates to:
  /// **'출처'**
  String get informationSource;

  /// No description provided for @ledgerTab.
  ///
  /// In ko, this message translates to:
  /// **'가계부'**
  String get ledgerTab;

  /// No description provided for @ledgerMonthlyTotal.
  ///
  /// In ko, this message translates to:
  /// **'이달 지출'**
  String get ledgerMonthlyTotal;

  /// No description provided for @ledgerEmpty.
  ///
  /// In ko, this message translates to:
  /// **'이달에 기록된 지출이 없어요.'**
  String get ledgerEmpty;

  /// No description provided for @ledgerAdd.
  ///
  /// In ko, this message translates to:
  /// **'지출 추가'**
  String get ledgerAdd;

  /// No description provided for @ledgerEdit.
  ///
  /// In ko, this message translates to:
  /// **'지출 수정'**
  String get ledgerEdit;

  /// No description provided for @ledgerTitle.
  ///
  /// In ko, this message translates to:
  /// **'지출 항목'**
  String get ledgerTitle;

  /// No description provided for @ledgerAmount.
  ///
  /// In ko, this message translates to:
  /// **'금액'**
  String get ledgerAmount;

  /// No description provided for @ledgerCurrency.
  ///
  /// In ko, this message translates to:
  /// **'통화'**
  String get ledgerCurrency;

  /// No description provided for @ledgerDate.
  ///
  /// In ko, this message translates to:
  /// **'지출 날짜'**
  String get ledgerDate;

  /// No description provided for @ledgerInvalidAmount.
  ///
  /// In ko, this message translates to:
  /// **'통화에 맞는 금액을 입력해 주세요.'**
  String get ledgerInvalidAmount;

  /// No description provided for @ledgerTitleRequired.
  ///
  /// In ko, this message translates to:
  /// **'지출 항목을 입력해 주세요.'**
  String get ledgerTitleRequired;

  /// No description provided for @ledgerGoods.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 구매'**
  String get ledgerGoods;

  /// No description provided for @ledgerManual.
  ///
  /// In ko, this message translates to:
  /// **'직접 기록'**
  String get ledgerManual;

  /// No description provided for @ledgerUndated.
  ///
  /// In ko, this message translates to:
  /// **'구매일 미입력'**
  String get ledgerUndated;

  /// No description provided for @ledgerDeletePrompt.
  ///
  /// In ko, this message translates to:
  /// **'이 지출 기록을 삭제할까요?'**
  String get ledgerDeletePrompt;

  /// No description provided for @homeBrand.
  ///
  /// In ko, this message translates to:
  /// **'덕카이브'**
  String get homeBrand;

  /// No description provided for @homeCollected.
  ///
  /// In ko, this message translates to:
  /// **'총 수집 굿즈 수'**
  String get homeCollected;

  /// No description provided for @homeFolderCount.
  ///
  /// In ko, this message translates to:
  /// **'총 폴더 수'**
  String get homeFolderCount;

  /// No description provided for @homeBadgeCount.
  ///
  /// In ko, this message translates to:
  /// **'총 배지 수'**
  String get homeBadgeCount;

  /// No description provided for @homeCollectorTitle.
  ///
  /// In ko, this message translates to:
  /// **'새내기 수집가'**
  String get homeCollectorTitle;

  /// No description provided for @homeDisplayCase.
  ///
  /// In ko, this message translates to:
  /// **'나만의 굿즈 전시대'**
  String get homeDisplayCase;

  /// No description provided for @homeDecorate.
  ///
  /// In ko, this message translates to:
  /// **'장식장 꾸미기'**
  String get homeDecorate;

  /// No description provided for @homeShowcaseDone.
  ///
  /// In ko, this message translates to:
  /// **'완료'**
  String get homeShowcaseDone;

  /// No description provided for @homeShowcaseHint.
  ///
  /// In ko, this message translates to:
  /// **'슬롯을 눌러 교체하고, 길게 눌러 끌면 순서를 바꿀 수 있어요.'**
  String get homeShowcaseHint;

  /// No description provided for @homeChooseGood.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 고르기'**
  String get homeChooseGood;

  /// No description provided for @homeGoodSearch.
  ///
  /// In ko, this message translates to:
  /// **'내 굿즈 검색'**
  String get homeGoodSearch;

  /// No description provided for @homeEmptySlot.
  ///
  /// In ko, this message translates to:
  /// **'빈 슬롯'**
  String get homeEmptySlot;

  /// No description provided for @homeUnslot.
  ///
  /// In ko, this message translates to:
  /// **'전시에서 빼기'**
  String get homeUnslot;

  /// No description provided for @homeNoGoods.
  ///
  /// In ko, this message translates to:
  /// **'전시할 굿즈가 없어요.'**
  String get homeNoGoods;

  /// No description provided for @homeCustomizeProfile.
  ///
  /// In ko, this message translates to:
  /// **'프로필 꾸미기'**
  String get homeCustomizeProfile;

  /// No description provided for @homeProfileSkin.
  ///
  /// In ko, this message translates to:
  /// **'프로필 배경'**
  String get homeProfileSkin;

  /// No description provided for @homeAvatarFrame.
  ///
  /// In ko, this message translates to:
  /// **'아바타 프레임'**
  String get homeAvatarFrame;

  /// No description provided for @homeCosmeticDefault.
  ///
  /// In ko, this message translates to:
  /// **'기본'**
  String get homeCosmeticDefault;

  /// No description provided for @homeCosmeticRipple.
  ///
  /// In ko, this message translates to:
  /// **'잔물결'**
  String get homeCosmeticRipple;

  /// No description provided for @homeCosmeticAurora.
  ///
  /// In ko, this message translates to:
  /// **'오로라'**
  String get homeCosmeticAurora;

  /// No description provided for @homeCosmeticHalo.
  ///
  /// In ko, this message translates to:
  /// **'헤일로'**
  String get homeCosmeticHalo;

  /// No description provided for @homeCosmeticDoubleRing.
  ///
  /// In ko, this message translates to:
  /// **'더블 링'**
  String get homeCosmeticDoubleRing;

  /// No description provided for @homeCosmeticApplied.
  ///
  /// In ko, this message translates to:
  /// **'적용 중'**
  String get homeCosmeticApplied;

  /// No description provided for @homeCosmeticOwned.
  ///
  /// In ko, this message translates to:
  /// **'보유 중'**
  String get homeCosmeticOwned;

  /// No description provided for @homeShareProfile.
  ///
  /// In ko, this message translates to:
  /// **'프로필 카드 공유'**
  String get homeShareProfile;

  /// No description provided for @homeShareImage.
  ///
  /// In ko, this message translates to:
  /// **'이미지 공유'**
  String get homeShareImage;

  /// No description provided for @homeShareError.
  ///
  /// In ko, this message translates to:
  /// **'프로필 카드 이미지를 만들거나 공유할 수 없어요.'**
  String get homeShareError;

  /// No description provided for @homeCatalog.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 DB'**
  String get homeCatalog;

  /// No description provided for @homeOpenCatalog.
  ///
  /// In ko, this message translates to:
  /// **'DB 보기'**
  String get homeOpenCatalog;

  /// No description provided for @homeCatalogHint.
  ///
  /// In ko, this message translates to:
  /// **'검색해서 내 굿즈함이나 위시리스트에 바로 담기'**
  String get homeCatalogHint;

  /// No description provided for @homeOpenStats.
  ///
  /// In ko, this message translates to:
  /// **'수집 통계 보기'**
  String get homeOpenStats;

  /// No description provided for @informationNoticeCategory.
  ///
  /// In ko, this message translates to:
  /// **'공지'**
  String get informationNoticeCategory;

  /// No description provided for @informationSearchHint.
  ///
  /// In ko, this message translates to:
  /// **'게시글 검색'**
  String get informationSearchHint;

  /// No description provided for @informationSort.
  ///
  /// In ko, this message translates to:
  /// **'정렬'**
  String get informationSort;

  /// No description provided for @informationNewest.
  ///
  /// In ko, this message translates to:
  /// **'최신순'**
  String get informationNewest;

  /// No description provided for @informationOldest.
  ///
  /// In ko, this message translates to:
  /// **'오래된 순'**
  String get informationOldest;

  /// No description provided for @informationWriteNotice.
  ///
  /// In ko, this message translates to:
  /// **'공지 작성'**
  String get informationWriteNotice;

  /// No description provided for @informationEditNotice.
  ///
  /// In ko, this message translates to:
  /// **'공지 수정'**
  String get informationEditNotice;

  /// No description provided for @informationPublish.
  ///
  /// In ko, this message translates to:
  /// **'발행'**
  String get informationPublish;

  /// No description provided for @informationNoticeTitle.
  ///
  /// In ko, this message translates to:
  /// **'제목'**
  String get informationNoticeTitle;

  /// No description provided for @informationNoticeBody.
  ///
  /// In ko, this message translates to:
  /// **'본문'**
  String get informationNoticeBody;

  /// No description provided for @informationAttachPhoto.
  ///
  /// In ko, this message translates to:
  /// **'사진 첨부'**
  String get informationAttachPhoto;

  /// No description provided for @informationImageTooLarge.
  ///
  /// In ko, this message translates to:
  /// **'사진은 2MB 이하로 첨부해 주세요.'**
  String get informationImageTooLarge;

  /// No description provided for @informationImageError.
  ///
  /// In ko, this message translates to:
  /// **'사진을 불러올 수 없어요.'**
  String get informationImageError;

  /// No description provided for @informationNoticeRequired.
  ///
  /// In ko, this message translates to:
  /// **'제목과 본문을 입력해 주세요.'**
  String get informationNoticeRequired;

  /// No description provided for @informationPublishError.
  ///
  /// In ko, this message translates to:
  /// **'공지를 발행할 수 없어요. 관리자 계정과 서버 연결을 확인해 주세요.'**
  String get informationPublishError;

  /// No description provided for @folderPurchaseCost.
  ///
  /// In ko, this message translates to:
  /// **'구매 비용'**
  String get folderPurchaseCost;

  /// No description provided for @folderPurchaseEmpty.
  ///
  /// In ko, this message translates to:
  /// **'이 달에 기록한 구매가 없어요.'**
  String get folderPurchaseEmpty;

  /// No description provided for @folderPurchaseUndated.
  ///
  /// In ko, this message translates to:
  /// **'구매일 미입력'**
  String get folderPurchaseUndated;

  /// No description provided for @cloudAccountTitle.
  ///
  /// In ko, this message translates to:
  /// **'계정'**
  String get cloudAccountTitle;

  /// No description provided for @cloudSyncSaving.
  ///
  /// In ko, this message translates to:
  /// **'프로필을 계정에 저장하는 중…'**
  String get cloudSyncSaving;

  /// No description provided for @cloudSyncReady.
  ///
  /// In ko, this message translates to:
  /// **'프로필은 계정에 자동 저장되고, 내역은 이 기기에 저장됩니다.'**
  String get cloudSyncReady;

  /// No description provided for @cloudSyncPending.
  ///
  /// In ko, this message translates to:
  /// **'계정 프로필을 동기화하지 못했어요. 이 기기의 기록은 계속 사용할 수 있어요.'**
  String get cloudSyncPending;

  /// No description provided for @cloudReload.
  ///
  /// In ko, this message translates to:
  /// **'서버 기록 다시 불러오기'**
  String get cloudReload;

  /// No description provided for @cloudReloadWarning.
  ///
  /// In ko, this message translates to:
  /// **'이 화면의 저장되지 않은 변경을 버리고 서버의 기록을 불러올까요?'**
  String get cloudReloadWarning;

  /// No description provided for @catalogCollectionDestination.
  ///
  /// In ko, this message translates to:
  /// **'내 굿즈함'**
  String get catalogCollectionDestination;

  /// No description provided for @catalogAddToChosenFolder.
  ///
  /// In ko, this message translates to:
  /// **'선택한 폴더에 추가'**
  String get catalogAddToChosenFolder;

  /// No description provided for @catalogDestinationBatchAction.
  ///
  /// In ko, this message translates to:
  /// **'{label} ({count}개)'**
  String catalogDestinationBatchAction(String label, int count);

  /// No description provided for @catalogOriginalName.
  ///
  /// In ko, this message translates to:
  /// **'원문 (자동 번역)'**
  String get catalogOriginalName;

  /// No description provided for @catalogReferenceImage.
  ///
  /// In ko, this message translates to:
  /// **'공통 참고 이미지'**
  String get catalogReferenceImage;

  /// No description provided for @catalogProductPhotoPending.
  ///
  /// In ko, this message translates to:
  /// **'개별 상품 사진 확인 중'**
  String get catalogProductPhotoPending;

  /// No description provided for @folderIconStorage.
  ///
  /// In ko, this message translates to:
  /// **'보관'**
  String get folderIconStorage;

  /// No description provided for @folderIconGoods.
  ///
  /// In ko, this message translates to:
  /// **'굿즈'**
  String get folderIconGoods;

  /// No description provided for @folderIconMood.
  ///
  /// In ko, this message translates to:
  /// **'분위기'**
  String get folderIconMood;

  /// No description provided for @folderIconAlbum.
  ///
  /// In ko, this message translates to:
  /// **'사진첩'**
  String get folderIconAlbum;

  /// No description provided for @folderIconStatus.
  ///
  /// In ko, this message translates to:
  /// **'상태'**
  String get folderIconStatus;

  /// No description provided for @folderIconSchedule.
  ///
  /// In ko, this message translates to:
  /// **'일정'**
  String get folderIconSchedule;

  /// No description provided for @folderIconPlaces.
  ///
  /// In ko, this message translates to:
  /// **'장소'**
  String get folderIconPlaces;

  /// No description provided for @folderIconInterests.
  ///
  /// In ko, this message translates to:
  /// **'취향'**
  String get folderIconInterests;

  /// No description provided for @folderIconCharacters.
  ///
  /// In ko, this message translates to:
  /// **'캐릭터'**
  String get folderIconCharacters;

  /// No description provided for @folderColorRose.
  ///
  /// In ko, this message translates to:
  /// **'로즈 / 레드 / 핑크'**
  String get folderColorRose;

  /// No description provided for @folderColorPeach.
  ///
  /// In ko, this message translates to:
  /// **'피치 / 오렌지 / 옐로우'**
  String get folderColorPeach;

  /// No description provided for @folderColorSand.
  ///
  /// In ko, this message translates to:
  /// **'샌드 / 웜 뉴트럴'**
  String get folderColorSand;

  /// No description provided for @folderColorOlive.
  ///
  /// In ko, this message translates to:
  /// **'올리브 / 그린'**
  String get folderColorOlive;

  /// No description provided for @folderColorMint.
  ///
  /// In ko, this message translates to:
  /// **'민트 / 틸 / 시안'**
  String get folderColorMint;

  /// No description provided for @folderColorSky.
  ///
  /// In ko, this message translates to:
  /// **'스카이 / 블루'**
  String get folderColorSky;

  /// No description provided for @folderColorIndigo.
  ///
  /// In ko, this message translates to:
  /// **'인디고 / 바이올렛 / 퍼플'**
  String get folderColorIndigo;

  /// No description provided for @folderColorNeutral.
  ///
  /// In ko, this message translates to:
  /// **'뉴트럴'**
  String get folderColorNeutral;

  /// No description provided for @catalogPickerTitle.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 DB 검색'**
  String get catalogPickerTitle;

  /// No description provided for @catalogNameInput.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 이름 *'**
  String get catalogNameInput;

  /// No description provided for @catalogNameHint.
  ///
  /// In ko, this message translates to:
  /// **'직접 입력하거나 돋보기를 눌러 공개 DB에서 찾아보세요'**
  String get catalogNameHint;

  /// No description provided for @catalogNameRequired.
  ///
  /// In ko, this message translates to:
  /// **'굿즈 이름은 필수입니다.'**
  String get catalogNameRequired;

  /// No description provided for @catalogPickerSearch.
  ///
  /// In ko, this message translates to:
  /// **'이름, 캐릭터, 작품, 판매처로 검색'**
  String get catalogPickerSearch;

  /// No description provided for @catalogPickerPrompt.
  ///
  /// In ko, this message translates to:
  /// **'갖고 있는 굿즈 이름이나 캐릭터를 검색해 보세요.'**
  String get catalogPickerPrompt;

  /// No description provided for @catalogPickerEmpty.
  ///
  /// In ko, this message translates to:
  /// **'검색 결과가 없어요. 직접 입력으로 추가할 수 있어요.'**
  String get catalogPickerEmpty;

  /// No description provided for @catalogPickerCount.
  ///
  /// In ko, this message translates to:
  /// **'검색 결과 {count}개'**
  String catalogPickerCount(int count);

  /// No description provided for @catalogPickerOwned.
  ///
  /// In ko, this message translates to:
  /// **'이미 {count}개 보유 중'**
  String catalogPickerOwned(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja', 'ko', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
