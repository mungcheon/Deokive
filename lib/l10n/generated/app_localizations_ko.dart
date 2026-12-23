// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get goodsDetailTitle => '굿즈 상세';

  @override
  String get goodsNameLabel => '이름';

  @override
  String get goodsSeriesLabel => '시리즈';

  @override
  String get goodsCategoryLabel => '카테고리';

  @override
  String get goodsStatusLabel => '상태';

  @override
  String get goodsQuantityLabel => '개수';

  @override
  String get goodsListPrice => '정가';

  @override
  String get goodsPaidPrice => '구매가';

  @override
  String get goodsPriceCompare => '가격 비교';

  @override
  String get goodsPurchaseDateLabel => '구매 날짜';

  @override
  String get goodsMaker => '제조사';

  @override
  String get goodsMemo => '메모';

  @override
  String get goodsAtListPrice => '정가 구매';

  @override
  String goodsPriceSaved(String amount, String rate) {
    return '$amount 이득 ($rate%)';
  }

  @override
  String goodsPriceOver(String amount, String rate) {
    return '$amount 손해 ($rate%)';
  }

  @override
  String goodsConvertedListPrice(String amount) {
    return ' (정가 환산 $amount)';
  }

  @override
  String get goodsMovedToFolder => '보유 폴더로 이동했어요.';

  @override
  String get goodsImported => 'DB에서 추가';

  @override
  String goodsImportedSource(String source) {
    return '출처: $source';
  }

  @override
  String get settingsTermsBody =>
      'Deokive 이용약관 (요약)\n\n1. 서비스 목적\nDeokive는 굿즈 컬렉션을 기록하고 정리하기 위한 개인 아카이브 서비스입니다.\n\n2. 계정과 책임\n이용자는 닉네임, 기기 정보 등 자신의 연결 정보를 스스로 관리해야 하며, 부주의로 인한 문제에 대한 책임은 이용자 본인에게 있습니다.\n\n3. 콘텐츠\n이용자가 작성하거나 업로드한 글, 댓글, 이미지의 책임은 이용자에게 있습니다. Deokive는 서비스 제공을 위한 범위 안에서만 해당 데이터를 처리합니다.\n\n4. 금지 행위\n타인의 권리를 침해하는 행위, 불법 콘텐츠 게시, 서비스 운영을 방해하는 행위는 금지됩니다.\n\n5. 약관 변경\n약관이 변경되면 공지나 업데이트를 통해 안내합니다.';

  @override
  String get settingsPrivacyBody =>
      'Deokive 개인정보 처리방침 (요약)\n\n1. 수집 항목\n- 기기/프로필: 기기 식별값, 닉네임, 프로필 이미지(선택)\n- 개인 보관 데이터: 사용자가 입력한 굿즈 정보, 폴더 정보, 개인 일정, 메모, 이미지\n- 공유 데이터: 게시판 글, 댓글, 좋아요, 조회 기록, 관리자 공지/정보글, 공유 일정\n- 선택 항목: 구글 계정 연동 시 구글이 제공하는 기본 프로필 정보 일부\n\n2. 이용 목적\n- 웹앱 기능 제공\n- 기기별 로컬 보관함 유지\n- 게시판/공유 일정/공지 데이터 동기화\n- 관리자 운영, 문의 응답, 기본적인 오류 대응\n\n3. 저장 위치\n- 개인 굿즈 보관함, 폴더, 개인 일정 등 대부분의 개인 데이터는 현재 이 기기의 브라우저 로컬 저장소에 저장됩니다.\n- 게시판 글/댓글, 좋아요, 조회 기록, 닉네임, 기기 식별값, 관리자 공지/정보글, 공유 일정처럼 여러 사용자가 함께 봐야 하는 데이터는 서버에 저장될 수 있습니다.\n- 현재 별도의 자동 클라우드 백업 기능은 제공하지 않습니다.\n\n4. 제3자 제공\n법령에 따른 경우를 제외하고 이용자 데이터를 외부에 판매하거나 임의 제공하지 않습니다.\n\n5. 이용자 권리\n- 이용자는 닉네임 변경, 기기 연결 해제, 브라우저 로컬 데이터 삭제 등을 직접 수행할 수 있습니다.\n- 브라우저 데이터 삭제 또는 기기 변경 시, 로컬에만 저장된 개인 보관 데이터는 복구되지 않을 수 있습니다.\n\n6. 오프라인 사용\n- 일부 화면과 개인 보관 데이터는 오프라인 상태에서도 기기 캐시를 통해 열람될 수 있습니다.\n- 오프라인 상태에서 변경한 내용은 서버 연결이 필요한 기능에 즉시 반영되지 않을 수 있습니다.\n\n문의: deokivecs@gmail.com\n\n위시리스트 공유를 선택하면 상품명과 DB 사진 경로, 선택한 경우 직접 추가한 사진의 축소본을 Supabase에 임시 저장합니다. 링크를 가진 사람은 누구나 볼 수 있으며, 중단하거나 설정한 시간(최대 24시간)이 지나면 열람이 차단됩니다.';

  @override
  String get settingsNotice => '안내';

  @override
  String get paletteZeroTwo => '제로투 핑크';

  @override
  String get palettePikachu => '피카츄 옐로우';

  @override
  String get paletteMidoriya => '미도리야 그린';

  @override
  String get paletteMiku => '미쿠 민트';

  @override
  String get paletteHoshino => '호시노 퍼플';

  @override
  String get paletteKillua => '키르아 화이트';

  @override
  String get paletteHachiware => '하치와레 블루';

  @override
  String get paletteKotori => '코토리 베이지';

  @override
  String get collectionManualHint => '항목을 길게 눌러 원하는 위치로 이동하세요.';

  @override
  String get collectionNameRequired => '폴더 이름을 입력해 주세요.';

  @override
  String get collectionReservedName => '위시리스트, 즐겨찾기 같은 시스템 이름은 사용할 수 없어요.';

  @override
  String get collectionEditFolder => '굿즈 폴더 수정';

  @override
  String get collectionEditGroup => '굿즈 묶음 수정';

  @override
  String get collectionCreateFolder => '굿즈 폴더 만들기';

  @override
  String get collectionCreateGroup => '굿즈 묶음 만들기';

  @override
  String get collectionNewFolder => '새 굿즈 폴더';

  @override
  String get collectionNewGroup => '새 굿즈 묶음';

  @override
  String get collectionFolderName => '폴더 이름';

  @override
  String get collectionGroupName => '묶음 이름';

  @override
  String get collectionCreate => '생성';

  @override
  String get collectionIcon => '아이콘';

  @override
  String get collectionColor => '색상';

  @override
  String get collectionFolderPreview => '굿즈 폴더 미리보기';

  @override
  String get collectionGroupPreview => '굿즈 묶음 미리보기';

  @override
  String get catalogSearch => '굿즈명, 작품, 캐릭터, 바코드 검색';

  @override
  String get catalogClearSearch => '검색어 지우기';

  @override
  String get wishShare => '위시리스트 공유';

  @override
  String get wishInfo =>
      '링크나 QR을 받은 누구나 선택한 상품명과 사진을 볼 수 있어요. 공유한 뒤의 변경 사항은 반영되지 않아요.';

  @override
  String get wishDuration => '공유 시간';

  @override
  String wishHours(Object hours) {
    return '$hours시간';
  }

  @override
  String get wishPhotos => '직접 올린 사진도 포함';

  @override
  String get wishPhotoNote => '상품마다 첫 사진 한 장만 축소해서 공유해요.';

  @override
  String wishPreview(Object count) {
    return '공유할 상품 $count개';
  }

  @override
  String get wishPublish => '공유 링크 만들기';

  @override
  String wishUntil(Object time) {
    return '$time까지 열람 가능';
  }

  @override
  String get wishStop => '공유 중단';

  @override
  String get wishCopy => '링크 복사';

  @override
  String get wishCopied => '링크를 복사했어요.';

  @override
  String get wishSend => '링크 공유';

  @override
  String get wishClosed => '공유가 종료되었거나 유효하지 않은 링크예요.';

  @override
  String get wishUnavailable => '임시 공유 서버가 아직 연결되지 않았어요.';

  @override
  String get wishError => '공유 서버에 연결할 수 없어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get wishLimit => '한 번에 500개까지 공유할 수 있어요. 상품 수를 줄이거나 직접 올린 사진을 빼 주세요.';

  @override
  String get wishEmpty => '위시리스트에 상품을 추가해 주세요.';

  @override
  String get wishHint => '링크와 QR 코드로 잠시 보여주기';

  @override
  String get wishSaveWarning => '공유를 중단해도 상대가 저장한 사진이나 화면 캡처는 회수할 수 없어요.';

  @override
  String get catalogAll => '전체';

  @override
  String catalogCategoryIncluded(Object category) {
    return '$category 포함';
  }

  @override
  String catalogCategoryExcluded(Object category) {
    return '$category 제외';
  }

  @override
  String get catalogMultiSelect => '여러 개 선택';

  @override
  String catalogSelected(int count) {
    return '$count개 선택됨';
  }

  @override
  String get catalogCancelSelection => '선택 취소';

  @override
  String catalogAddSelected(int count) {
    return '선택한 $count개 추가';
  }

  @override
  String get catalogAdd => '추가하기';

  @override
  String get catalogAdding => '추가 중';

  @override
  String get catalogAddOwned => '내 굿즈에 추가';

  @override
  String catalogOwnedCount(int count) {
    return '내 굿즈함 $count개';
  }

  @override
  String catalogAlreadyOwned(int count) {
    return '이미 내 굿즈함에 $count개 있어요. 그래도 추가할 수 있어요.';
  }

  @override
  String get catalogPickFolder => '다음 단계에서 저장할 폴더를 고를 수 있어요. 가장 위 폴더가 기본값이에요.';

  @override
  String catalogDefaultFolder(String folder) {
    return '\'$folder\' 폴더가 기본 저장 위치로 먼저 선택돼요.';
  }

  @override
  String get catalogNoResults => '검색 결과가 없어요';

  @override
  String get catalogTryAnother => '검색어를 줄이거나 다른 분류를 선택해 보세요.';

  @override
  String get catalogDestinationHeader => 'DB 굿즈 추가 위치';

  @override
  String catalogBatchDestinationHeader(int count) {
    return '굿즈 $count개 추가 위치';
  }

  @override
  String get catalogDestinationHint =>
      '가지고 있는 굿즈는 폴더에, 사고 싶은 굿즈는 위시리스트에 담을 수 있어요.';

  @override
  String get catalogDestinationFolder => '저장할 폴더';

  @override
  String get catalogChooseFolder => '폴더 선택 필요';

  @override
  String catalogSavedTo(String folder) {
    return '$folder 저장';
  }

  @override
  String get catalogViewFolder => '폴더 보기';

  @override
  String catalogSavedGood(String name, String folder) {
    return '$name을(를) $folder에 추가했어요.';
  }

  @override
  String catalogSavedBatch(int count, String folder) {
    return '굿즈 $count개를 $folder에 추가했어요.';
  }

  @override
  String get catalogImportFailed => 'DB 추가에 실패했어요.';

  @override
  String get catalogNoFolders => '먼저 굿즈를 넣을 폴더를 만들어 주세요.';

  @override
  String get catalogDuplicateTitle => '이미 보유 중인 굿즈예요';

  @override
  String get catalogDuplicateConfirm => '이미 보유한 굿즈가 있어요. 선택한 굿즈를 추가할까요?';

  @override
  String get settingsNickname => '닉네임 설정';

  @override
  String get settingsUnlink => '탈퇴하기';

  @override
  String get settingsUnlinked => '탈퇴했어요. 이 기기의 로컬 데이터는 그대로 유지돼요.';

  @override
  String get settingsPalette => '팔레트';

  @override
  String get settingsTextSize => '글자 크기';

  @override
  String get settingsFont => '글꼴';

  @override
  String get settingsSmall => '작게';

  @override
  String get settingsMedium => '중간';

  @override
  String get settingsLarge => '크게';

  @override
  String get settingsDefaultFont => 'Pretendard (기본)';

  @override
  String get settingsTerms => '이용약관';

  @override
  String get settingsPrivacy => '개인정보 처리방침';

  @override
  String get settingsLicenses => '라이선스 / 저작권';

  @override
  String get settingsVersion => '앱 버전';

  @override
  String get settingsGoogleLink => '구글 계정 연동';

  @override
  String get settingsGoogleHint => '구글 로그인으로도 같은 계정에 접속';

  @override
  String get settingsAdjustPhoto => '프로필 사진 조정';

  @override
  String get settingsPhotoHint => '사진을 드래그해서 중앙을 맞추고, 아래 슬라이더로 확대를 조정해 주세요.';

  @override
  String get settingsZoom => '확대';

  @override
  String get settingsApply => '적용';

  @override
  String get settingsNicknameLimit => '최대 15자';

  @override
  String get settingsAdminNickname => '관리자 닉네임은 변경할 수 없어요.';

  @override
  String get settingsLicenseIntro =>
      'Deokive는 자체 제작 코드와 오픈소스 Flutter 및 여러 서드파티 패키지를 함께 사용하고 있습니다.';

  @override
  String get settingsLicenseTitle => 'Deokive 라이선스 안내';

  @override
  String get settingsCopyright => '저작권';

  @override
  String get settingsOpenSource => '사용 중인 주요 오픈소스';

  @override
  String get settingsLicenseHint => '각 오픈소스 라이선스 전문은 아래 버튼에서 확인할 수 있습니다.';

  @override
  String get settingsLicenseButton => '전체 오픈소스 고지 보기';

  @override
  String get collectionTitle => '컬렉션';

  @override
  String get collectionFavorites => '즐겨찾기';

  @override
  String get collectionFavoriteRemove => '즐겨찾기 해제';

  @override
  String collectionItemCount(int count) {
    return '$count개';
  }

  @override
  String collectionChildCount(int count) {
    return '하위 $count개';
  }

  @override
  String collectionSelectedCount(int count) {
    return '$count개 선택';
  }

  @override
  String collectionItemQuantity(int count) {
    return '수량 $count개';
  }

  @override
  String get collectionSearch => '굿즈 검색';

  @override
  String get collectionSearchAll => '전체 굿즈 검색';

  @override
  String get collectionSearchHint => '굿즈 이름, 시리즈, 바코드 검색';

  @override
  String get collectionSearchEmpty => '연관된 굿즈가 없어요.';

  @override
  String get collectionSearchInstructions =>
      '주소 검색하듯 키워드를 입력하면 연관 굿즈를 바로 찾을 수 있어요.';

  @override
  String get collectionNoFolder => '폴더 없음';

  @override
  String get collectionAddGoods => '굿즈 생성';

  @override
  String get collectionAddFolder => '폴더 생성';

  @override
  String get collectionAddGroup => '그룹폴더 생성';

  @override
  String get collectionSort => '정렬';

  @override
  String get collectionGoodsSort => '굿즈 정렬';

  @override
  String get collectionCustomSort => '커스텀';

  @override
  String get collectionSelect => '선택';

  @override
  String get collectionSelectAll => '전체선택';

  @override
  String get collectionAllSelected => '전체선택됨';

  @override
  String get collectionDeselectAll => '선택해제';

  @override
  String get collectionMove => '이동';

  @override
  String get collectionMoveFolder => '폴더 이동';

  @override
  String get collectionDestination => '이동할 폴더';

  @override
  String get collectionNoDestination => '이동할 폴더가 없습니다.';

  @override
  String get collectionDeleteFolder => '폴더 삭제';

  @override
  String collectionDeleteFolderPrompt(String folder) {
    return '\'$folder\' 폴더를 삭제할까요?';
  }

  @override
  String get collectionFolderNotEmpty => '폴더가 비어 있어야 삭제할 수 있습니다.';

  @override
  String get collectionCannotNestGroup => '그룹폴더는 다른 그룹폴더 안으로 이동할 수 없습니다.';

  @override
  String get collectionLoginRequired =>
      '로그인이 필요합니다. 게스트 계정으로는 폴더나 굿즈를 추가할 수 없습니다.';

  @override
  String get collectionEmpty => '굿즈가 없습니다.';

  @override
  String get collectionGroupEmpty => '아직 굿즈가 없어요. 오른쪽 아래 + 버튼으로 추가해 주세요.';

  @override
  String get collectionExportEmpty => '내보낼 굿즈가 없습니다.';

  @override
  String get collectionMore => '더보기';

  @override
  String get collectionEdit => '수정';

  @override
  String get collectionGroupGoods => '이 그룹의 굿즈';

  @override
  String get collectionListView => '목록형 보기';

  @override
  String get collectionGridView => '격자형 보기';

  @override
  String get collectionNoDetails => '상세 정보 없음';

  @override
  String get badgeCollectionTitle => '배지 컬렉션';

  @override
  String get badgeEquippedTitle => '장착 배지';

  @override
  String badgeEquippedCount(int count, int total) {
    return '장착 $count/$total';
  }

  @override
  String badgeEarnedCount(int count, int total) {
    return '$count/$total 획득';
  }

  @override
  String get badgeCollectionCategory => '수집 개수 배지';

  @override
  String get badgeSpendingCategory => '누적 금액 배지';

  @override
  String get badgeOrganizingCategory => '정리 활동 배지';

  @override
  String badgeEquipLimit(int count) {
    return '장착 배지는 최대 $count개까지 사용할 수 있습니다.';
  }

  @override
  String get badgeEquippedStatus => '장착 중';

  @override
  String get badgeTapToEquip => '탭해서 장착';

  @override
  String get badgeLocked => '아직 잠겨 있어요';

  @override
  String get badgeBackgroundLocked => '선택한 배경은 잠겨있어서 가장 높은 해금 배경으로 표시돼요.';

  @override
  String badgeRegisterGoods(int count) {
    return '굿즈 $count개 이상 등록';
  }

  @override
  String badgeSpendAmount(String amount) {
    return '누적 실구매가 $amount 이상';
  }

  @override
  String get settingsGoogleUnlink => '구글 계정 연동 해제';

  @override
  String get settingsUnlinkAction => '해제';

  @override
  String get settingsGoogleLinked => '연동됨';

  @override
  String get settingsGoogleLinking => '연동 중...';

  @override
  String get settingsGoogleLinkAction => '구글 계정 연동하기';

  @override
  String get settingsGoogleSuccess => '구글 계정을 연동했어요.';

  @override
  String get settingsGoogleUnlinked => '구글 계정 연동을 해제했어요.';

  @override
  String get settingsGoogleUnlinkHint =>
      '연동을 해제하면 구글 로그인으로는 이 계정에 자동 접속할 수 없게 돼요. 일반 닉네임 계정은 계속 사용할 수 있어요.';

  @override
  String get settingsGoogleLinkedHint =>
      '일반 로그인과 구글 로그인 모두 같은 계정으로 연결됩니다. 닉네임과 게시판 기록도 함께 유지돼요.';

  @override
  String get settingsGoogleLinkSetup =>
      '구글 계정을 연동하면 일반 로그인과 구글 로그인 모두 같은 계정으로 이어져서, 다른 기기에서도 같은 데이터를 이어서 사용할 수 있어요.';

  @override
  String get settingsGoogleLinkError => '구글 계정 연동에 실패했어요.';

  @override
  String get settingsGoogleLinkCancelled => '연동을 취소했어요.';

  @override
  String get settingsGoogleLinkTaken => '이 구글 계정은 이미 다른 계정에 연동되어 있어요.';

  @override
  String get settingsGoogleLinkLogin => '일반 계정 로그인 상태에서만 연동할 수 있어요.';

  @override
  String get settingsGoogleLinkMissing => '계정 정보를 찾을 수 없어요. 다시 로그인해 주세요.';

  @override
  String get goodsUnopened => '미개봉';

  @override
  String get goodsOpened => '개봉';

  @override
  String get goodsUsed => '중고';

  @override
  String get goodsPreorder => '예약';

  @override
  String get badgeTitleCount01 => '갓 태어난 덕후';

  @override
  String get badgeTitleCount02 => '한 손이 부족해';

  @override
  String get badgeTitleCount03 => '두 손도 부족해';

  @override
  String get badgeTitleCount04 => '책상 점령군';

  @override
  String get badgeTitleCount05 => '장식장 입주민';

  @override
  String get badgeTitleCount06 => '방 안의 창고';

  @override
  String get badgeTitleCount07 => '전시회 개최자';

  @override
  String get badgeTitleCount08 => '박물관 관장님';

  @override
  String get badgeTitleCount09 => '굿즈의 신';

  @override
  String get badgeTitleSpend01 => '지갑 오픈';

  @override
  String get badgeTitleSpend02 => '소소한 플렉스';

  @override
  String get badgeTitleSpend03 => '비상금 브레이커';

  @override
  String get badgeTitleSpend04 => '지갑 브레이커';

  @override
  String get badgeTitleSpend05 => '명예 VIP';

  @override
  String get badgeTitleSpend06 => '월급 도둑';

  @override
  String get badgeTitleSpend07 => '통장 무소유';

  @override
  String get badgeTitleSpend08 => '굿즈 대주주';

  @override
  String get badgeTitleSpend09 => '내 집 마련 포기자';

  @override
  String get badgeTitleOrg01 => '첫 기록의 시작';

  @override
  String get badgeDescriptionOrg01 => '상세 정보가 입력된 굿즈 1개 이상';

  @override
  String get badgeTitleOrg02 => '폴더 정리 입문';

  @override
  String get badgeDescriptionOrg02 => '사용자 폴더 1개 이상 생성';

  @override
  String get badgeTitleOrg03 => '카테고리 분류가';

  @override
  String get badgeDescriptionOrg03 => '카테고리가 입력된 굿즈 10개 이상';

  @override
  String get badgeTitleOrg04 => '정보 분석가';

  @override
  String get badgeDescriptionOrg04 => '공식 가격이 입력된 굿즈 10개 이상';

  @override
  String get badgeTitleOrg05 => '기본기 완성';

  @override
  String get badgeDescriptionOrg05 => '기본 정보가 완성된 굿즈 20개 이상';

  @override
  String get badgeTitleOrg06 => '수량 보유 전문가';

  @override
  String get badgeDescriptionOrg06 => '수량 3개 이상인 굿즈 1개 이상';

  @override
  String get badgeTitleOrg07 => '정리 백과사전';

  @override
  String get badgeDescriptionOrg07 => '관리 중인 폴더 5개 이상';

  @override
  String get badgeTitleOrg08 => '미개봉 보존가';

  @override
  String get badgeDescriptionOrg08 => '미개봉 굿즈 10개 이상';

  @override
  String get badgeTitleOrg09 => '정리의 마스터';

  @override
  String get badgeDescriptionOrg09 => '정리 활동 배지 5개 이상 획득';

  @override
  String get officialXAccounts => '공식 X 계정';

  @override
  String get officialXPost => '공식 X 게시물';

  @override
  String officialXSource(String account) {
    return '출처: $account';
  }

  @override
  String get officialXLoading => '게시물을 불러오는 중…';

  @override
  String get officialXUnavailable => '이 X 게시물을 불러올 수 없어요.';

  @override
  String get officialXTranslation => '자동 번역';

  @override
  String get badgeEmptySlot => '빈 슬롯';

  @override
  String get badgeChooseOwned => '장착할 배지 선택';

  @override
  String get badgeNoAvailable => '장착할 수 있는 획득 배지가 없어요.';

  @override
  String get badgeRemove => '배지 장착 해제';

  @override
  String get badgeShowcaseBackground => '배지 전시대 배경';

  @override
  String get badgeBackgroundOff => '해제';

  @override
  String get badgeBackgroundLinen => '린넨';

  @override
  String get badgeBackgroundCloud => '구름';

  @override
  String get badgeBackgroundPetal => '꽃잎';

  @override
  String get badgeBackgroundWave => '물결';

  @override
  String get badgeBackgroundStars => '별빛';

  @override
  String get badgeBackgroundHint => '5레벨마다 새 배지 전시대 배경이 열려요.';

  @override
  String get deviceSignIn => '이 기기에서 게스트로 시작하기';

  @override
  String get home => '홈';

  @override
  String get board => '게시판';

  @override
  String get folders => '폴더';

  @override
  String get calendar => '캘린더';

  @override
  String get settings => '설정';

  @override
  String get homeSectionNotice => '공지';

  @override
  String get homeSectionGoodsNews => '굿즈 소식';

  @override
  String get homeSectionEvent => '이벤트';

  @override
  String get boardSectionFreeTalk => '자유 게시판';

  @override
  String get boardSectionTrade => '거래 게시판';

  @override
  String get boardSectionEventSchedule => '행사 일정';

  @override
  String get boardNewPost => '새 글 쓰기';

  @override
  String get boardEmptyState => '아직 등록된 글이 없습니다.';

  @override
  String get boardComingSoon => '게시판 기능은 곧 열립니다.';

  @override
  String get languageLabel => '언어';

  @override
  String get languageHelp => '앱에 표시할 언어를 선택하세요.';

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
  String get guest => '게스트';

  @override
  String get loginRequiredAccountId => '로그인이 필요합니다';

  @override
  String get authGuest => '게스트';

  @override
  String get authLocal => '일반 계정';

  @override
  String get authGoogle => '구글 계정';

  @override
  String get defaultFolderName => '기본 폴더';

  @override
  String get wishlistFolderName => '위시리스트';

  @override
  String get sortByName => '이름순';

  @override
  String get sortByGoodsCount => '굿즈 많은 순';

  @override
  String get sortByPriceLow => '가격 낮은 순';

  @override
  String get sortByPriceHigh => '가격 높은 순';

  @override
  String get sortBySeries => '시리즈순';

  @override
  String get sortByCharacter => '캐릭터순';

  @override
  String get sortByCategory => '카테고리순';

  @override
  String get sortByNewestPurchase => '구매일 최신순';

  @override
  String get sortByOldestPurchase => '구매일 오래된 순';

  @override
  String get sortByNewestRelease => '발매일 최신순';

  @override
  String get sortByOldestRelease => '발매일 오래된 순';

  @override
  String get sortByQuantity => '수량 많은 순';

  @override
  String get sortByFavorites => '즐겨찾기 우선';

  @override
  String get purchaseStateWished => '위시';

  @override
  String get purchaseStateOrdered => '주문함';

  @override
  String get purchaseStateArrived => '도착';

  @override
  String get purchaseStateOwned => '보유 중';

  @override
  String get markAsPurchased => '구매 완료로 표시';

  @override
  String get moveToOwnedFolder => '보유 폴더로 이동';

  @override
  String get addToWishlist => '위시리스트에 추가';

  @override
  String get currencyKrw => '원 (KRW)';

  @override
  String get currencyUsd => '달러 (USD)';

  @override
  String get currencyJpy => '엔 (JPY)';

  @override
  String get currencyEur => '유로 (EUR)';

  @override
  String get currencyCny => '위안 (CNY)';

  @override
  String get tapToChangeCurrency => '탭하여 통화 변경';

  @override
  String get categoryFigure => '피규어';

  @override
  String get categoryPlush => '봉제 인형';

  @override
  String get categoryPoster => '포스터';

  @override
  String get categoryCard => '카드';

  @override
  String get categoryBadge => '뱃지';

  @override
  String get categoryKeyring => '키링';

  @override
  String get categorySticker => '스티커';

  @override
  String get categoryStandee => '스탠디';

  @override
  String get categoryPhotoCard => '포토카드';

  @override
  String get categoryArtBook => '아트북';

  @override
  String get categoryClothing => '의류';

  @override
  String get categoryAccessory => '액세서리';

  @override
  String get categoryOther => '기타';

  @override
  String get totalGoodsCount => '전체 굿즈';

  @override
  String get totalSpending => '구매 비용';

  @override
  String get exportCsv => 'CSV 내보내기';

  @override
  String get csvExportedMessage => '굿즈 목록을 CSV로 저장했습니다.';

  @override
  String get csvExportFailed => 'CSV 내보내기에 실패했습니다.';

  @override
  String get characterChartTitle => '캐릭터별 굿즈 수';

  @override
  String get categoryChartTitle => '카테고리별 굿즈 수';

  @override
  String get noChartData => '아직 표시할 데이터가 없습니다.';

  @override
  String get autocompleteHint => '기존 입력값 검색 또는 새로 입력';

  @override
  String get addNewValue => '새로 추가';

  @override
  String get releaseDateLabel => '발매일';

  @override
  String get characterNameLabel => '캐릭터';

  @override
  String get selectDate => '날짜 선택';

  @override
  String get backupStatusLoggedOut => '로그인 후 백업 상태를 확인할 수 있습니다.';

  @override
  String get backupStatusGoogle => '개인 Google Drive 백업을 사용할 수 있습니다.';

  @override
  String get backupStatusLocal => '일반 계정은 추후 클라우드 백업을 지원할 예정입니다.';

  @override
  String get googleUnsupported => '현재 플랫폼에서는 구글 로그인을 지원하지 않습니다.';

  @override
  String get googleNotConfigured => '구글 로그인 설정이 아직 완료되지 않았습니다.';

  @override
  String get googleConfigError =>
      '구글 로그인 설정이 완료되지 않았거나 인증에 실패했습니다. Android 패키지명과 SHA-1, iOS Client ID와 URL Scheme 설정을 확인하세요.';

  @override
  String get googleInitializing => '구글 로그인을 초기화하는 중입니다.';

  @override
  String get googleBackupEnabled =>
      '구글 계정으로 로그인하면 계정 정보와 프로필 사진을 가져오고 Google Drive 백업을 준비할 수 있습니다.';

  @override
  String get googleAccountIdLocked => '구글 로그인 계정은 아이디를 변경할 수 없습니다.';

  @override
  String get accountIdHelp => '영문과 숫자만 사용할 수 있습니다.';

  @override
  String get tagHelp => '영문과 숫자만 사용할 수 있고 띄어쓰기는 지원하지 않습니다.';

  @override
  String get profileSaveError => '프로필 정보를 저장할 수 없습니다. 태그와 아이디 형식을 확인해주세요.';

  @override
  String get todayRecommendation => '오늘의 추천';

  @override
  String get close => '닫기';

  @override
  String get cameraCapture => '카메라로 촬영';

  @override
  String get chooseFromLibrary => '앨범에서 선택';

  @override
  String get editProfile => '프로필 수정';

  @override
  String get displayName => '닉네임';

  @override
  String get accountId => '아이디';

  @override
  String get tag => '태그';

  @override
  String get cancel => '취소';

  @override
  String get save => '저장';

  @override
  String get login => '로그인';

  @override
  String get loginWithGoogle => '구글로 로그인';

  @override
  String get signOut => '로그아웃';

  @override
  String get theme => '테마';

  @override
  String get darkMode => '다크 모드';

  @override
  String get pushEnabled => '알림 받기';

  @override
  String get support => '문의하기';

  @override
  String get homeSectionBanner => '추천 배너';

  @override
  String get homeSectionNews => '소식';

  @override
  String get homeBadgeShowcase => '배지 전시대';

  @override
  String get noEquippedBadges => '아직 장착한 배지가 없습니다.';

  @override
  String get folderCountLabel => '폴더';

  @override
  String get goodsCountLabel => '굿즈';

  @override
  String get badgeCountLabel => '배지';

  @override
  String get inquiryCategoryGeneral => '일반 문의';

  @override
  String get inquiryCategoryBug => '버그 제보';

  @override
  String get inquiryCategoryAccount => '계정 문의';

  @override
  String get inquiryCategoryPayment => '결제 문의';

  @override
  String get inquiryCategoryFeature => '기능 제안';

  @override
  String get inquiryCategoryLabel => '문의 카테고리';

  @override
  String get inquiryTitleLabel => '제목';

  @override
  String get inquiryTitleRequired => '제목을 입력해 주세요.';

  @override
  String get inquiryContentLabel => '문의 내용';

  @override
  String get inquiryContentRequired => '문의 내용을 입력해 주세요.';

  @override
  String get supportFormHeader => '문의 메일 작성';

  @override
  String get supportFormDescription =>
      '문의 내용을 작성하면 deokivecs@gmail.com으로 메일 작성 화면이 열립니다.';

  @override
  String get openMailComposer => '메일 작성 열기';

  @override
  String get mailLaunchFailed => '메일 앱을 열 수 없습니다. 메일 앱 설정을 확인해 주세요.';

  @override
  String get mailComposeOpened => '메일 작성 화면을 열었습니다. 보내기를 누르면 문의가 접수됩니다.';

  @override
  String get myInquiries => '내 문의';

  @override
  String get noInquiries => '아직 등록한 문의가 없어요.';

  @override
  String get inquiryAnswered => '답변 완료';

  @override
  String get inquiryPending => '답변 대기';

  @override
  String get inquiryDetailTitle => '문의 상세';

  @override
  String get adminAnswer => '관리자 답변';

  @override
  String get noAnswerYet => '아직 답변이 등록되지 않았어요.';

  @override
  String get newsDetailTitle => '소식 상세';

  @override
  String get noNewsPosts => '아직 등록된 글이 없습니다.';

  @override
  String get authLoginTab => '로그인';

  @override
  String get authSignupTab => '회원가입';

  @override
  String get authNicknameLabel => '닉네임';

  @override
  String get authPasswordLabel => '비밀번호';

  @override
  String get authPasswordConfirmLabel => '비밀번호 확인';

  @override
  String get authKeepSignedIn => '로그인 유지';

  @override
  String get authForgotPassword => '비밀번호 찾기';

  @override
  String get authForgotPasswordEnterId => '가입한 아이디';

  @override
  String get authCompleteSignup => '회원가입 완료';

  @override
  String get authMsgIdPasswordRequired => '아이디와 비밀번호를 입력해주세요.';

  @override
  String get authMsgIdInvalidChars => '아이디는 영문과 숫자만 사용할 수 있습니다.';

  @override
  String get authMsgNicknameRequired => '닉네임을 입력해주세요.';

  @override
  String get authMsgPasswordMismatch => '비밀번호 확인이 일치하지 않습니다.';

  @override
  String get authMsgPasswordTooShort => '비밀번호는 6자 이상이어야 합니다.';

  @override
  String get authMsgIdTaken => '이미 사용 중인 아이디입니다.';

  @override
  String get authMsgLoginFailed => '등록된 계정 정보와 일치하지 않습니다.';

  @override
  String get authMsgIdEmptyOnReset => '아이디를 입력해주세요.';

  @override
  String authMsgResetSent(String id) {
    return '$id 계정의 비밀번호 찾기 기능은 추후 연결됩니다.';
  }

  @override
  String authSignupNoticeTagPrefix(String tag) {
    return '첫 태그는 $tag 로 생성됩니다.';
  }

  @override
  String get authSignupNoticeTagBody =>
      '회원가입 순서대로 @deokive 뒤에 번호가 붙고, 이후 설정에서 원하는 태그로 바꿀 수 있습니다. 태그는 영문과 숫자만 사용할 수 있습니다.';

  @override
  String get authSignupNoticeBackup =>
      '일반 회원가입 정보는 로컬 DB에 저장됩니다. 일반 계정은 주기적인 클라우드 백업이 제한될 수 있으며 Google Drive 백업은 구글 로그인 계정에서 사용될 예정입니다.';

  @override
  String get raidTab => '토벌';

  @override
  String get mapTab => '지도';

  @override
  String get editAccountTag => '계정 태그 수정';

  @override
  String get invalidAccountTag =>
      '영문·숫자·밑줄 2~20자를 입력해 주세요. admin과 deokive 숫자 태그는 예약되어 있어요.';

  @override
  String get accountTagTaken => '이미 사용 중인 태그예요.';

  @override
  String get accountTagUnavailable => '계정 태그를 불러올 수 없어요.';

  @override
  String get retry => '다시 시도';

  @override
  String get confirm => '확인';

  @override
  String get continueAction => '계속';

  @override
  String get calendarCreate => '일정 생성';

  @override
  String get calendarEdit => '일정 수정';

  @override
  String get calendarEventName => '일정명';

  @override
  String get calendarStart => '시작';

  @override
  String get calendarEnd => '종료';

  @override
  String get chooseColor => '색상 선택';

  @override
  String get memo => '메모';

  @override
  String get calendarNameRequired => '일정명을 입력해 주세요.';

  @override
  String get calendarEndAfterStart => '종료 시간은 시작 시간보다 늦어야 해요.';

  @override
  String get calendarLoginRequired => '로그인 후에만 일정을 추가할 수 있습니다.';

  @override
  String get calendarEmpty => '등록된 일정이 없습니다.';

  @override
  String get calendarDelete => '일정 삭제';

  @override
  String get calendarDeletePrompt => '이 일정을 삭제할까요? 삭제한 일정은 복구할 수 없어요.';

  @override
  String get deleteAction => '삭제';

  @override
  String get avatarTitle => '아바타 꾸미기';

  @override
  String get avatarBackground => '배경';

  @override
  String get avatarBody => '몸';

  @override
  String get avatarHair => '머리';

  @override
  String get avatarOutfit => '의상';

  @override
  String get avatarAccessory => '소품';

  @override
  String get avatarSkinTone => '피부색';

  @override
  String get avatarHairColor => '머리색';

  @override
  String get avatarUnset => '미설정';

  @override
  String get avatarMasculine => '남자 몸';

  @override
  String get avatarFeminine => '여자 몸';

  @override
  String get avatarBob => '초코송이 단발';

  @override
  String get avatarAntlers => '루돌프 머리띠';

  @override
  String get avatarNose => '루돌프 사슴코';

  @override
  String get avatarBag => '가방';

  @override
  String get avatarRibbon => '빨간 리본';

  @override
  String get colorBasic => '기본';

  @override
  String get colorLight => '밝은 톤';

  @override
  String get colorPeach => '살구 톤';

  @override
  String get colorTan => '태닝';

  @override
  String get colorBrown => '브라운';

  @override
  String get colorBlue => '블루';

  @override
  String get colorPurple => '퍼플';

  @override
  String get colorPink => '핑크';

  @override
  String get colorBlack => '블랙';

  @override
  String get colorCamel => '카멜';

  @override
  String get colorMint => '민트';

  @override
  String get deviceBackupTitle => '백업 및 기기 이동';

  @override
  String get deviceBackupDescription =>
      '로그인 없이 굿즈, 폴더, 사진, 개인 일정, 가계부를 옮길 수 있어요. 받는 기기를 기기 모드로 시작하면 닉네임과 프로필 꾸미기도 복원돼요. 이 화면에서 받은 백업 파일을 불러오고 파일은 안전한 곳에 보관하세요.';

  @override
  String get deviceBackupSave => '백업 파일 저장';

  @override
  String get deviceBackupShare => '다른 기기로 보내기';

  @override
  String get deviceBackupRestore => '백업 파일 불러오기';

  @override
  String get deviceBackupReplace =>
      '이 기기의 현재 기록과, 기기 모드에서 복원 가능한 프로필을 백업 내용으로 교체해요. 지금 데이터를 보관하려면 먼저 백업 파일을 저장하세요.';

  @override
  String get deviceBackupFileSaved => '백업 파일을 저장했어요.';

  @override
  String get deviceBackupInvalidFile => '덕카이브 백업 파일을 확인해 주세요.';

  @override
  String get deviceBackupError =>
      '백업 작업을 완료하지 못했어요. 파일과 기기의 저장 공간을 확인하고, 이전 온라인 백업이라면 인터넷 연결을 확인해 주세요.';

  @override
  String get deviceBackupRecoverLegacy => '이전 온라인 백업 복구';

  @override
  String get cloudBackup => '계정 백업';

  @override
  String get cloudKakao => '카카오로 계속하기';

  @override
  String get cloudGoogle => 'Google로 계속하기';

  @override
  String get cloudCreateProfile => '덕이브 프로필 만들기';

  @override
  String get cloudNickname => '덕이브 닉네임';

  @override
  String get cloudNicknameHelp => '한글, 영문, 숫자, 밑줄로 닉네임을 입력해 주세요.';

  @override
  String get cloudSaveProfile => '프로필 저장';

  @override
  String get cloudUpload => '이 기기의 데이터를 클라우드에 저장';

  @override
  String get cloudDownload => '클라우드에서 이 기기로 불러오기';

  @override
  String get cloudSignOut => '클라우드 계정 로그아웃';

  @override
  String get cloudNeedsHttps => '계정 로그인은 HTTPS로 열린 웹 앱에서 사용할 수 있어요.';

  @override
  String get cloudIntro => '굿즈, 폴더, 사진, 개인 일정과 가계부가 계정에 자동으로 저장돼요.';

  @override
  String get cloudQuotaTitle => '무료 저장 한도를 모두 사용했어요';

  @override
  String get cloudQuotaBody =>
      '계정 프로필을 저장하지 못했어요. 이 기기의 기록과 백업 파일은 계속 사용할 수 있어요.';

  @override
  String get cloudConflictTitle => '다른 기기에서 백업이 바뀌었어요';

  @override
  String get cloudConflictBody => '다른 기기에서 백업이 변경됐어요. 계정 메뉴에서 다시 확인해 주세요.';

  @override
  String get cloudConnectionError => '클라우드에 연결할 수 없어요';

  @override
  String get cloudConnectionHelp => '프로젝트 설정과 인터넷 연결을 확인해 주세요.';

  @override
  String get cloudActionError => '작업을 완료할 수 없어요';

  @override
  String get cloudActionHelp => '로그인 상태와 인터넷 연결을 확인해 주세요.';

  @override
  String get cloudGoogleUnavailable => '지금은 지원이 안됩니다';

  @override
  String get cloudGoogleAlternative => '카카오로 로그인해 주세요.';

  @override
  String get cloudSavePrompt => '클라우드에 저장할까요?';

  @override
  String get cloudFirstSave => '이 기기의 굿즈, 폴더, 개인 일정, 가계부 기록을 로그인한 계정에 저장해요.';

  @override
  String get cloudReplaceBackup =>
      '이 기기의 굿즈, 폴더, 개인 일정, 가계부 기록으로 이 계정의 이전 백업을 교체해요.';

  @override
  String get cloudSaved => '클라우드에 저장했어요.';

  @override
  String get cloudNoBackup => '저장된 백업이 없어요';

  @override
  String get cloudNoBackupHelp => '다른 기기에서 먼저 클라우드에 저장해 주세요.';

  @override
  String get cloudRestorePrompt => '클라우드 백업을 불러올까요?';

  @override
  String get cloudReplaceDevice =>
      '이 기기의 굿즈, 폴더, 개인 일정, 가계부 기록을 선택한 계정의 백업으로 교체해요.';

  @override
  String get cloudRestored => '이 기기에 백업을 불러왔어요.';

  @override
  String get deletePostTitle => '게시글 삭제';

  @override
  String deleteSelectedPosts(int count) {
    return '선택한 게시글 $count개를 삭제할까요? 이 작업은 되돌릴 수 없어요.';
  }

  @override
  String deletePostNamed(String title) {
    return '“$title” 글을 삭제할까요? 삭제한 글은 복구할 수 없어요.';
  }

  @override
  String get deletePostPrompt => '이 게시글을 삭제할까요?';

  @override
  String get deleteTradeTitle => '거래 글 삭제';

  @override
  String get deleteTradePrompt => '이 거래 글을 삭제할까요?';

  @override
  String get catalogAddConfirm => '이 굿즈를 내 굿즈함에 추가하겠습니까?';

  @override
  String get moveToFolderPrompt => '어느 폴더로 옮길까요?';

  @override
  String get deleteGoodsTitle => '굿즈 삭제';

  @override
  String deleteGoodsPrompt(int count) {
    return '굿즈 $count개를 삭제할까요?';
  }

  @override
  String get unlinkDeviceTitle => '탈퇴하기';

  @override
  String get unlinkDevicePrompt => '이 기기의 닉네임 연결을 해제할까요? 기기에 저장된 굿즈 데이터는 유지돼요.';

  @override
  String get newCommentNotice => '새 댓글 알림';

  @override
  String get informationTab => '정보';

  @override
  String get informationBoard => '정보게시판';

  @override
  String get informationArchive => '정보 저장소';

  @override
  String get informationAllGenres => '전체';

  @override
  String get informationChiikawa => '치이카와';

  @override
  String get informationPokemon => '포켓몬';

  @override
  String get informationFigures => '피규어';

  @override
  String get informationLottery => '쿠지';

  @override
  String get informationOther => '기타';

  @override
  String get informationEmpty => '등록된 정보글이 없어요.';

  @override
  String get informationArchiveEmpty => '저장한 정보글이 없어요.';

  @override
  String get informationLike => '하트';

  @override
  String get informationUnlike => '하트 취소';

  @override
  String get informationViews => '조회수';

  @override
  String get informationSave => '글 저장';

  @override
  String get informationUnsave => '저장 해제';

  @override
  String get informationSource => '출처';

  @override
  String get ledgerTab => '가계부';

  @override
  String get ledgerMonthlyTotal => '이달 지출';

  @override
  String get ledgerEmpty => '이달에 기록된 지출이 없어요.';

  @override
  String get ledgerAdd => '지출 추가';

  @override
  String get ledgerEdit => '지출 수정';

  @override
  String get ledgerTitle => '지출 항목';

  @override
  String get ledgerAmount => '금액';

  @override
  String get ledgerCurrency => '통화';

  @override
  String get ledgerDate => '지출 날짜';

  @override
  String get ledgerInvalidAmount => '통화에 맞는 금액을 입력해 주세요.';

  @override
  String get ledgerTitleRequired => '지출 항목을 입력해 주세요.';

  @override
  String get ledgerGoods => '굿즈 구매';

  @override
  String get ledgerManual => '직접 기록';

  @override
  String get ledgerUndated => '구매일 미입력';

  @override
  String get ledgerDeletePrompt => '이 지출 기록을 삭제할까요?';

  @override
  String get homeBrand => '덕카이브';

  @override
  String get homeCollected => '총 수집 굿즈 수';

  @override
  String get homeFolderCount => '총 폴더 수';

  @override
  String get homeBadgeCount => '총 배지 수';

  @override
  String get homeCollectorTitle => '새내기 수집가';

  @override
  String get homeDisplayCase => '나만의 굿즈 전시대';

  @override
  String get homeDecorate => '장식장 꾸미기';

  @override
  String get homeShowcaseDone => '완료';

  @override
  String get homeShowcaseHint => '슬롯을 눌러 교체하고, 길게 눌러 끌면 순서를 바꿀 수 있어요.';

  @override
  String get homeChooseGood => '굿즈 고르기';

  @override
  String get homeGoodSearch => '내 굿즈 검색';

  @override
  String get homeEmptySlot => '빈 슬롯';

  @override
  String get homeUnslot => '전시에서 빼기';

  @override
  String get homeNoGoods => '전시할 굿즈가 없어요.';

  @override
  String get homeCustomizeProfile => '프로필 꾸미기';

  @override
  String get homeProfileSkin => '프로필 배경';

  @override
  String get homeAvatarFrame => '아바타 프레임';

  @override
  String get homeCosmeticDefault => '기본';

  @override
  String get homeCosmeticRipple => '잔물결';

  @override
  String get homeCosmeticAurora => '오로라';

  @override
  String get homeCosmeticHalo => '헤일로';

  @override
  String get homeCosmeticDoubleRing => '더블 링';

  @override
  String get homeCosmeticApplied => '적용 중';

  @override
  String get homeCosmeticOwned => '보유 중';

  @override
  String get homeShareProfile => '프로필 카드 공유';

  @override
  String get homeShareImage => '이미지 공유';

  @override
  String get homeShareError => '프로필 카드 이미지를 만들거나 공유할 수 없어요.';

  @override
  String get homeCatalog => '굿즈 DB';

  @override
  String get homeOpenCatalog => 'DB 보기';

  @override
  String get homeCatalogHint => '검색해서 내 굿즈함이나 위시리스트에 바로 담기';

  @override
  String get homeOpenStats => '수집 통계 보기';

  @override
  String get informationNoticeCategory => '공지';

  @override
  String get informationSearchHint => '게시글 검색';

  @override
  String get informationSort => '정렬';

  @override
  String get informationNewest => '최신순';

  @override
  String get informationOldest => '오래된 순';

  @override
  String get informationWriteNotice => '공지 작성';

  @override
  String get informationEditNotice => '공지 수정';

  @override
  String get informationPublish => '발행';

  @override
  String get informationNoticeTitle => '제목';

  @override
  String get informationNoticeBody => '본문';

  @override
  String get informationAttachPhoto => '사진 첨부';

  @override
  String get informationImageTooLarge => '사진은 2MB 이하로 첨부해 주세요.';

  @override
  String get informationImageError => '사진을 불러올 수 없어요.';

  @override
  String get informationNoticeRequired => '제목과 본문을 입력해 주세요.';

  @override
  String get informationPublishError =>
      '공지를 발행할 수 없어요. 관리자 계정과 서버 연결을 확인해 주세요.';

  @override
  String get folderPurchaseCost => '구매 비용';

  @override
  String get folderPurchaseEmpty => '이 달에 기록한 구매가 없어요.';

  @override
  String get folderPurchaseUndated => '구매일 미입력';

  @override
  String get cloudAccountTitle => '계정';

  @override
  String get cloudSyncSaving => '프로필을 계정에 저장하는 중…';

  @override
  String get cloudSyncReady => '프로필은 계정에 자동 저장되고, 내역은 이 기기에 저장됩니다.';

  @override
  String get cloudSyncPending => '계정 프로필을 동기화하지 못했어요. 이 기기의 기록은 계속 사용할 수 있어요.';

  @override
  String get cloudReload => '서버 기록 다시 불러오기';

  @override
  String get cloudReloadWarning => '이 화면의 저장되지 않은 변경을 버리고 서버의 기록을 불러올까요?';

  @override
  String get catalogCollectionDestination => '내 굿즈함';

  @override
  String get catalogAddToChosenFolder => '선택한 폴더에 추가';

  @override
  String catalogDestinationBatchAction(String label, int count) {
    return '$label ($count개)';
  }

  @override
  String get catalogOriginalName => '원문 (자동 번역)';

  @override
  String get catalogReferenceImage => '공통 참고 이미지';

  @override
  String get catalogProductPhotoPending => '개별 상품 사진 확인 중';

  @override
  String get folderIconStorage => '보관';

  @override
  String get folderIconGoods => '굿즈';

  @override
  String get folderIconMood => '분위기';

  @override
  String get folderIconAlbum => '사진첩';

  @override
  String get folderIconStatus => '상태';

  @override
  String get folderIconSchedule => '일정';

  @override
  String get folderIconPlaces => '장소';

  @override
  String get folderIconInterests => '취향';

  @override
  String get folderIconCharacters => '캐릭터';

  @override
  String get folderColorRose => '로즈 / 레드 / 핑크';

  @override
  String get folderColorPeach => '피치 / 오렌지 / 옐로우';

  @override
  String get folderColorSand => '샌드 / 웜 뉴트럴';

  @override
  String get folderColorOlive => '올리브 / 그린';

  @override
  String get folderColorMint => '민트 / 틸 / 시안';

  @override
  String get folderColorSky => '스카이 / 블루';

  @override
  String get folderColorIndigo => '인디고 / 바이올렛 / 퍼플';

  @override
  String get folderColorNeutral => '뉴트럴';

  @override
  String get catalogPickerTitle => '굿즈 DB 검색';

  @override
  String get catalogNameInput => '굿즈 이름 *';

  @override
  String get catalogNameHint => '직접 입력하거나 돋보기를 눌러 공개 DB에서 찾아보세요';

  @override
  String get catalogNameRequired => '굿즈 이름은 필수입니다.';

  @override
  String get catalogPickerSearch => '이름, 캐릭터, 작품, 판매처로 검색';

  @override
  String get catalogPickerPrompt => '갖고 있는 굿즈 이름이나 캐릭터를 검색해 보세요.';

  @override
  String get catalogPickerEmpty => '검색 결과가 없어요. 직접 입력으로 추가할 수 있어요.';

  @override
  String catalogPickerCount(int count) {
    return '검색 결과 $count개';
  }

  @override
  String catalogPickerOwned(int count) {
    return '이미 $count개 보유 중';
  }
}
