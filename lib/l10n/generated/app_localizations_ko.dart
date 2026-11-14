// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get developmentAccessIsActive => '개발용 이용 권한이 활성화되었습니다';

  @override
  String get moreInsightIntoYourEveryday => '더 꼼꼼한 관리 · 광고 없음';

  @override
  String get preferences => '환경 설정';

  @override
  String get language => '언어';

  @override
  String get appearance => '화면 모드';

  @override
  String get light => '라이트';

  @override
  String get dark => '다크';

  @override
  String get system => '시스템';

  @override
  String get currency => '통화';

  @override
  String get categories => '카테고리';

  @override
  String get personalizeYourTracker => '나에게 맞는 가계부';

  @override
  String get yourData => '내 데이터';

  @override
  String get backupCopyLabel => '백업';

  @override
  String get backupRestoreLabel => '복원';

  @override
  String get backupStorageWarning => '앱을 삭제하기 전에 백업을 다른 위치로 옮겨 주세요';

  @override
  String get backupStorageHelpTitle => '백업은 어디에 저장되나요?';

  @override
  String get backupStorageIosTitle => 'iOS';

  @override
  String get backupStorageIphoneLocation => '파일 → 나의 iPhone → Senfy';

  @override
  String get backupStorageAndroidTitle => 'Android';

  @override
  String get backupStorageAndroidLocation => '백업을 저장할 폴더를 선택하세요';

  @override
  String get backupStorageRemovalTitle => '백업을 안전하게 보관하세요';

  @override
  String get backupStorageRemovalHint =>
      'iPhone에서 Senfy를 삭제하면 앱 폴더의 백업도 삭제됩니다\n\n앱을 삭제하기 전에 파일을 열고 백업을 iCloud Drive나 Senfy 외부 폴더로 옮겨 주세요';

  @override
  String settingsAppVersion(String version) {
    return '버전 $version';
  }

  @override
  String get saveBackup => '사본 저장';

  @override
  String get keepACopyOutsideTheDatabase => '데이터베이스 외부에 사본 보관';

  @override
  String get restoreBackup => '데이터 복원';

  @override
  String get replaceDataFromASenfyFile => 'Senfy 파일의 데이터로 교체';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      'iPhone 백업은 파일 → 나의 iPhone → Senfy에 있습니다. 앱 삭제 전에 다른 곳으로 옮겨 주세요. Android에서는 저장 시 위치를 선택합니다';

  @override
  String get subscription => '구독';

  @override
  String get demoModeNoCharges => '데모 모드 · 결제 없음';

  @override
  String get restorePurchases => '구매 복원';

  @override
  String get availableAfterStoreSetup => '스토어 설정 후 이용 가능';

  @override
  String get demoModeRealPurchasesAreNotConnected => '데모 모드: 실제 구매가 연결되지 않았습니다';

  @override
  String get manageSubscription => '구독 관리';

  @override
  String get noActiveStoreSubscription => '활성 스토어 구독 없음';

  @override
  String get thereIsNoStoreSubscriptionToManage => '데모 모드에는 관리할 스토어 구독이 없습니다';

  @override
  String get developmentTools => '개발 도구';

  @override
  String get testPremiumAccess => 'Premium 이용 권한 테스트';

  @override
  String get developmentAccessNotice =>
      'DEV 환경에서만 표시됩니다. 실제 구매를 재현하지 않으며 백업에도 포함되지 않습니다';

  @override
  String get free => '무료';

  @override
  String get premiumActive => 'Premium 활성';

  @override
  String get premiumExpired => 'Premium 만료';

  @override
  String get madeForAMoreMindfulEverydayV1 => '일상의 돈을 더 세심하게';

  @override
  String get backupSaved => '백업을 저장했습니다';

  @override
  String get savingCancelled => '저장을 취소했습니다';

  @override
  String get replaceYourData => '데이터를 교체할까요?';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      '모든 거래, 카테고리, 예산 및 설정이 교체됩니다';

  @override
  String get backupRestoreSaveHint => '나중에 복원할 수 있도록 현재 데이터의 사본을 저장하세요';

  @override
  String get cancel => '취소';

  @override
  String get replaceWithoutSaving => '저장하지 않고 교체';

  @override
  String get saveAndRestore => '저장 후 복원';

  @override
  String get backupRestored => '백업을 복원했습니다';

  @override
  String get newCategory => '새 카테고리';

  @override
  String get expenses => '지출';

  @override
  String get income => '수입';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      '무료 버전은 활성 사용자 카테고리 3개를 제공합니다. 보관한 카테고리도 보고서에 남습니다';

  @override
  String get archived => '보관됨';

  @override
  String get builtIn => '기본 제공';

  @override
  String get custom => '사용자 지정';

  @override
  String get restoreCategory => '카테고리 복원';

  @override
  String get archiveCategory => '카테고리 보관';

  @override
  String get editCategory => '카테고리 수정';

  @override
  String get name => '이름';

  @override
  String get expense => '지출';

  @override
  String get icon => '아이콘';

  @override
  String get color => '색상';

  @override
  String get color2 => '색상';

  @override
  String get enterACategoryName => '카테고리 이름을 입력하세요';

  @override
  String get saveCategory => '카테고리 저장';

  @override
  String get changeCurrency => '통화 변경';

  @override
  String get oneCurrencyAClearPicture => '하나의 통화로 명확하게';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      '입력한 단일 환율로 모든 거래와 예산을 환산합니다. 과거 시점의 환율은 적용하지 않습니다';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd =>
      '거래와 보고서에 사용할 통화를 선택하세요';

  @override
  String get newCurrency => '새 통화';

  @override
  String get exchangeRate => '환율';

  @override
  String get previewConversion => '환산 미리 보기';

  @override
  String get saveCurrency => '통화 저장';

  @override
  String get beforeAfter => '변경 전 → 변경 후';

  @override
  String transactionsBudgets(String value1, String value2) {
    return '거래: $value1 · 예산: $value2';
  }

  @override
  String get budget => '예산';

  @override
  String get eachAmountIsRoundedToTheNew =>
      '각 금액을 새 통화의 최소 단위로 반올림합니다. 환산 전에 백업을 저장해야 합니다';

  @override
  String get saveBackupConvert => '백업 저장 후 환산';

  @override
  String get convertAllYourData => '모든 데이터를 환산할까요?';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      '거래와 예산이 변경됩니다. 되돌리려면 백업을 복원하세요. 백업 저장은 필수입니다';

  @override
  String get currencyConvertedBackupSaved => '통화를 환산하고 백업을 저장했습니다';

  @override
  String get backupCancelledNothingWasChanged => '백업을 취소했습니다. 변경 사항이 없습니다';

  @override
  String get premiumCategoriesShortTitle => '카테고리 무제한';

  @override
  String get analyticsPremiumTitle => '더 꼼꼼하게';

  @override
  String get analyticsPremiumTitleAccent => '내 돈 관리';

  @override
  String get analyticsPremiumDescription =>
      'Premium으로 상세 보고서와 월별 지출 계획을 이용하세요:';

  @override
  String get analyticsComparisonTitle => '기간 비교';

  @override
  String get analyticsComparisonDescription => '월, 연도, 카테고리별 수입과 지출의 변화를 확인하세요';

  @override
  String get analyticsTrendsTitle => '연간 추이';

  @override
  String get analyticsTrendsDescription => '지출이 많았던 달을 한 그래프에서 확인하세요';

  @override
  String get savedBudgets => '저장된 예산';

  @override
  String get savedBudgetsReadOnly => '예산은 보관되어 있습니다. 생성과 수정에는 Premium이 필요합니다';

  @override
  String get thisPeriodIsStillInProgress => '아직 진행 중인 기간입니다';

  @override
  String get aBiggerPicture => '더 넓게 보는 가계';

  @override
  String get compareMonthsAndYearsSpotChangesBy =>
      '월과 연도를 비교하고 카테고리별 변화와 연간 추이를 살펴보세요';

  @override
  String get yearAtAGlance => '한눈에 보는 한 해';

  @override
  String get categoryBudgets => '카테고리별 예산';

  @override
  String get addBudgetShort => '추가';

  @override
  String get addBudget => '예산 추가';

  @override
  String get previousMonth => '이전 달';

  @override
  String get nextMonth => '다음 달';

  @override
  String get spendWithAPlan => '계획적인 소비';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS =>
      '카테고리별 월 한도를 정하고 다음 구매 전에 남은 금액을 확인하세요';

  @override
  String get aPlanStartsHere => '계획의 시작';

  @override
  String get chooseACategoryAndAMonthlySpending => '카테고리와 월 지출 한도를 선택하세요';

  @override
  String get createBudget => '예산 만들기';

  @override
  String get previousMonthCopiedExistingLimitsWereKept =>
      '이전 달을 복사했습니다. 기존 한도는 유지됩니다';

  @override
  String get copyPreviousMonth => '이전 달 복사';

  @override
  String get illustrationYourReportsUnlockWithPremium =>
      '예시 · Premium으로 보고서를 이용하세요';

  @override
  String get explorePremium => 'Premium 열기';

  @override
  String get comparedWithThePreviousPeriod => '기간 비교';

  @override
  String get byCategory => '카테고리별';

  @override
  String get analyticsNoPreviousExpenses => '이전 기간의 지출 없음';

  @override
  String get analyticsNoPreviousIncome => '이전 기간의 수입 없음';

  @override
  String analyticsAmountIncreased(String amount) {
    return '$amount 증가';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return '$amount 감소';
  }

  @override
  String get analyticsAmountUnchanged => '변동 없음';

  @override
  String get noPreviousAmount => '이전 금액 없음';

  @override
  String overBudgetBy(String value1) {
    return '예산보다 $value1 초과';
  }

  @override
  String left(String value1) {
    return '$value1 남음';
  }

  @override
  String get monthlyBudget => '월 예산';

  @override
  String get category => '카테고리';

  @override
  String get spendingLimit => '지출 한도';

  @override
  String get saveBudget => '예산 저장';

  @override
  String get budgetActions => '예산 작업';

  @override
  String get deleteBudget => '예산 삭제';

  @override
  String get overview => '개요';

  @override
  String get transactions => '거래';

  @override
  String get insights => '분석';

  @override
  String get settings => '설정';

  @override
  String get storedOnYourDevice => '기기에 저장됨';

  @override
  String get makeRoomForWhatMatters => '중요한 것을 위한 여유';

  @override
  String get everyLittleDetailInOnePlace => '작은 기록도 한곳에';

  @override
  String get understandYourMoneyALittleBetter => '내 돈의 흐름을 더 쉽게';

  @override
  String get yourMoneyYourPreferences => '내 돈, 내 설정';

  @override
  String get recentTransactions => '최근 거래';

  @override
  String get seeAll => '모두 보기';

  @override
  String get aFreshStart => '새로운 시작';

  @override
  String get addYourFirstExpenseOrIncomeTo => '첫 지출이나 수입을 추가하여 가계를 한눈에 확인하세요';

  @override
  String get addTransaction => '거래 추가';

  @override
  String get addExpense => '지출 추가';

  @override
  String get history => '내역';

  @override
  String get searchNotes => '메모 검색';

  @override
  String get all => '전체';

  @override
  String get allCategories => '모든 카테고리';

  @override
  String get applyFilters => '적용';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '카테고리 $count개 선택됨',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => '카테고리 선택 해제';

  @override
  String get nothingHereYet => '아직 기록이 없습니다';

  @override
  String get tryAnotherPeriodOrFilterOrAdd => '다른 기간이나 필터를 선택하거나 거래를 추가하세요';

  @override
  String get month => '월';

  @override
  String get year => '연도';

  @override
  String get previousPeriod => '이전 기간';

  @override
  String get chooseAYear => '연도 선택';

  @override
  String get nextPeriod => '다음 기간';

  @override
  String get currentPeriod => '현재 기간';

  @override
  String get remainingThisPeriod => '이번 기간의 남은 금액';

  @override
  String get whereItAllGoes => '돈을 쓴 곳';

  @override
  String get totalSpent => '총 지출';

  @override
  String categories2(String value1) {
    return '카테고리 $value1개';
  }

  @override
  String get yourFirstExpenseWillBringThisChart => '첫 지출을 추가하면 그래프가 표시됩니다';

  @override
  String get newTransaction => '새 거래';

  @override
  String get editTransaction => '거래 수정';

  @override
  String get amount => '금액';

  @override
  String get category2 => '카테고리';

  @override
  String get date => '날짜';

  @override
  String get noteOptional => '메모 (선택)';

  @override
  String get saveTransaction => '거래 저장';

  @override
  String get deleteTransaction => '거래 삭제';

  @override
  String get deleteAction => '삭제';

  @override
  String get deleteTransactionConfirmation =>
      '내역에서 거래를 삭제하고 해당 기간의 합계를 다시 계산합니다';

  @override
  String get chooseACategory => '카테고리를 선택하세요';

  @override
  String get transactionDeleted => '거래를 삭제했습니다';

  @override
  String get undo => '실행 취소';

  @override
  String get close => '닫기';

  @override
  String get makeSpaceForEveryPartOfYour => '삶의 모든 부분을 위한 여유';

  @override
  String get seeHowYourHabitsChangeOverTime => '시간에 따른 소비 습관 확인';

  @override
  String get giveEveryCategoryALittleDirection => '카테고리마다 계획을';

  @override
  String get moreClarityMorePossibilities => '더 명확하게, 더 다양하게';

  @override
  String get unlimitedCustomCategories => '사용자 카테고리 무제한';

  @override
  String get periodComparisonsYearlyTrends => '기간 비교 및 연간 추이';

  @override
  String get monthlyCategoryBudgets => '카테고리별 월 예산';

  @override
  String get yearly => '연간';

  @override
  String get monthly => '월간';

  @override
  String get demo => '데모';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      '데모 모드 · 결제 없음\n스토어 구매가 연결되지 않았습니다. 설정 후 가격이 표시됩니다';

  @override
  String get demoOnlyNoPaymentWasMadeAnd =>
      '데모입니다. 결제가 이루어지지 않았으며 구독도 활성화되지 않았습니다';

  @override
  String get previewSubscription => '구독 미리 보기';

  @override
  String get demoModeStoreRestorationIsNotConnected =>
      '데모 모드: 스토어 구매 복원이 연결되지 않았습니다';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      '무료 체험이 없습니다. 스토어 결제가 연결되면 실제 구독을 관리할 수 있습니다';

  @override
  String get yourCurrency => '사용 통화';

  @override
  String get letSGetStarted => '시작하기';

  @override
  String get noRegistrationRequired => '회원가입 불필요';

  @override
  String get appName => 'Senfy';

  @override
  String get continueFree => '무료로 계속';

  @override
  String get categoryRequired => '카테고리를 선택하세요';

  @override
  String get errorAmount => '금액을 입력하세요';

  @override
  String get errorPrecision => '이 통화에서 지원하는 소수 자릿수를 사용하세요';

  @override
  String get errorRate => '양수 환율을 입력하세요 (소수점 이하 최대 12자리)';

  @override
  String get errorBackup => '손상되었거나 지원하지 않는 형식의 백업입니다';

  @override
  String get errorStaleConversion => '데이터가 변경되었습니다. 환산 결과를 다시 미리 확인하세요';

  @override
  String get errorConversion => '데이터를 확인하세요. 환산 금액은 0보다 크고 허용 범위 이내여야 합니다';

  @override
  String get errorBudgetExists => '선택한 달에 이 카테고리의 예산이 이미 있습니다';

  @override
  String get errorBudgetChanged => '예산이 변경되었습니다. 다시 열고 시도하세요';

  @override
  String get errorGeneric => '작업을 완료하지 못했습니다. 저장된 데이터는 안전합니다. 다시 시도하세요';

  @override
  String get errorUndo => '통화를 변경한 후에는 실행을 취소할 수 없습니다. 필요하면 백업을 복원하세요';

  @override
  String get uiKit => 'UI 키트';

  @override
  String get uiKitDescription => '공통 구성 요소와 디자인 토큰';

  @override
  String get primaryAction => '기본 작업';

  @override
  String get secondaryAction => '보조 작업';

  @override
  String get inputExample => '입력 예시';

  @override
  String get loadingData => '가계부를 여는 중…';

  @override
  String get noActiveCategories => '거래를 추가하려면 설정에서 카테고리를 복원하세요';

  @override
  String iconColor(int number) {
    return '색상 $number';
  }

  @override
  String get demoPurchaseResult => '데모입니다. 결제가 이루어지지 않았으며 구독도 활성화되지 않았습니다';

  @override
  String get demoRestoreResult => '데모 모드: 스토어 구매 복원이 연결되지 않았습니다';

  @override
  String get backupSavedResult => '백업을 저장했습니다';

  @override
  String get backupCancelledResult => '저장을 취소했습니다';

  @override
  String get backupRestoredResult => '백업을 복원했습니다';

  @override
  String get conversionSavedResult => '통화를 환산하고 백업을 저장했습니다';

  @override
  String get conversionCancelledResult => '백업을 취소했습니다. 변경 사항이 없습니다';

  @override
  String get copiedBudgetsTitle => '예산을 복사했습니다';

  @override
  String get copiedBudgetsDescription => '기존 한도를 유지했습니다';

  @override
  String get copiedBudgetsResult => '이전 달을 복사했습니다. 기존 한도는 유지됩니다';

  @override
  String get categoryExpenseGroceries => '식료품';

  @override
  String get categoryExpenseCafe => '카페·외식';

  @override
  String get categoryExpenseTransport => '교통';

  @override
  String get categoryExpenseHome => '주거·공과금';

  @override
  String get categoryExpenseShopping => '쇼핑';

  @override
  String get categoryExpenseHealth => '건강';

  @override
  String get categoryExpenseFun => '여가';

  @override
  String get categoryExpenseEducation => '교육';

  @override
  String get categoryExpenseTravel => '여행';

  @override
  String get categoryExpenseOther => '기타';

  @override
  String get categoryIncomeSalary => '급여';

  @override
  String get categoryIncomeFreelance => '프리랜스';

  @override
  String get categoryIncomeGift => '선물';

  @override
  String get categoryIncomeInvestments => '투자';

  @override
  String get categoryIncomeOther => '기타 수입';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '카테고리 $count개',
      zero: '카테고리 없음',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => '계속';

  @override
  String get senfyPremium => 'Senfy Premium';

  @override
  String get couldNotOpenYourData => '데이터를 열지 못했습니다';

  @override
  String get yourDatabaseHasNotBeenResetRetry =>
      '데이터베이스는 초기화되지 않았습니다. 다시 열어 보세요';

  @override
  String get retry => '다시 시도';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return '예산 · $category';
  }

  @override
  String get searchCategories => '카테고리 검색';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => '검색 지우기';

  @override
  String get noMatchingCategories => '일치하는 카테고리 없음';

  @override
  String get tryAnotherCategoryQuery => '다른 이름을 입력하거나 검색을 지우세요';

  @override
  String get resetFilters => '초기화';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '거래 $count건',
      zero: '거래 없음',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode => '테스트 모드 · 실제 결제 없음';

  @override
  String get subscriptionUnknown => '구독 상태를 확인할 수 없습니다';

  @override
  String get subscriptionNetwork => '구독 서비스에 연결하지 못했습니다. 인터넷 연결을 확인하고 다시 시도하세요';

  @override
  String get subscriptionConfiguration => '이 버전에는 구매가 설정되지 않았습니다';

  @override
  String get subscriptionUnavailable => '구독 요금제를 불러올 수 없습니다. 나중에 다시 시도하세요';

  @override
  String get subscriptionNotAllowed => '구매를 완료하지 못했습니다. 계정과 결제 설정을 확인하세요';

  @override
  String get subscriptionUnsupported => '구독은 iOS 및 Android 앱에서 이용할 수 있습니다';

  @override
  String get subscriptionBusy => '구독 작업이 이미 진행 중입니다';

  @override
  String get subscriptionError => '구독 작업을 완료하지 못했습니다. 다시 시도하세요';

  @override
  String get subscriptionPurchased => 'Premium 이용 권한이 활성화되었습니다';

  @override
  String get subscriptionPurchaseThankYou =>
      '구독해 주셔서 감사합니다!\n앱에 대한 의견이나 개선 아이디어가 있으면 언제든지 고객지원에 알려 주세요';

  @override
  String get subscriptionRestored => 'Premium 이용 권한을 복원했습니다';

  @override
  String get subscriptionNothingToRestore => '활성 Premium 구매를 찾지 못했습니다';

  @override
  String get subscriptionPending => '결제 승인 대기 중입니다. 확인 후 Premium이 활성화됩니다';

  @override
  String get subscriptionEntitlementMissing =>
      '구매는 완료되었지만 Premium을 이용할 수 없습니다. 구매 복원을 시도하세요';

  @override
  String get subscriptionRestoreDescription => '이전 구매로 이용 권한 복원';

  @override
  String subscriptionRenewsOn(String date) {
    return '갱신일: $date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return '이용 기한: $date';
  }

  @override
  String get weekly => '주간';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageCroatian => 'Hrvatski';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageGerman => 'Deutsch';

  @override
  String get languageGreek => 'Ελληνικά';

  @override
  String get languageItalian => 'Italiano';

  @override
  String get languageMalay => 'Bahasa Melayu';

  @override
  String get languageNorwegianBokmal => 'Norsk bokmål';

  @override
  String get languagePolish => 'Polski';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get languageRussian => 'Русский';

  @override
  String get languageSimplifiedChinese => '简体中文';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get languageUkrainian => 'Українська';

  @override
  String get historyFiltersTitle => '필터';

  @override
  String get currentLanguage => '현재 언어';

  @override
  String get searchLanguages => '언어 검색';

  @override
  String get noMatchingLanguages => '언어를 찾지 못했습니다';

  @override
  String get tryAnotherLanguageQuery => '다른 이름이나 언어 코드를 입력하세요';

  @override
  String get chooseAMonth => '월 선택';

  @override
  String get pickerDone => '완료';

  @override
  String undoSecondsRemaining(int seconds) {
    return '$seconds초 동안 실행 취소 가능';
  }

  @override
  String get currentMonth => '이번 달';

  @override
  String get currentYear => '올해';

  @override
  String get returnToCurrentMonth => '이번 달로 돌아가기';

  @override
  String get returnToCurrentYear => '올해로 돌아가기';

  @override
  String get searchCurrencies => '통화 코드 또는 기호';

  @override
  String get noMatchingCurrencies => '통화를 찾지 못했습니다';

  @override
  String get tryAnotherCurrencyQuery => '다른 통화 코드나 기호를 입력하세요';

  @override
  String get premiumAdFreeTitle => '광고 없음';

  @override
  String get premiumAdFreeDescription => 'Premium은 앱 전체에서 광고를 제거합니다';

  @override
  String get addTransactionDiscoveryMessage => '지출도 수입도 몇 번의 터치로 기록하세요';

  @override
  String get onboardingQuickStartTitle => '3단계로 첫 거래 기록';

  @override
  String onboardingStartStep(String buttonLabel) {
    return '아래 “$buttonLabel” 버튼을 누르세요';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return '“$overviewLabel” 화면 하단 중앙의 +를 누르세요';
  }

  @override
  String get onboardingSaveStep => '금액을 입력하고 카테고리를 선택한 뒤 거래를 저장하세요';

  @override
  String get discoveryOverviewMessage => '남은 금액과 돈의 사용처를 확인하세요';

  @override
  String get discoveryHistoryMessage => '검색과 필터로 모든 거래를 손쉽게 확인하세요';

  @override
  String get discoveryAnalyticsMessage => 'Premium으로 지출을 확인하고 예산을 계획하세요';

  @override
  String get discoverySettingsMessage => 'Senfy를 나에게 맞추고 데이터를 백업하세요';

  @override
  String get discoveryNext => '다음';

  @override
  String get discoveryBack => '이전';

  @override
  String get discoverySkip => '건너뛰기';

  @override
  String get discoveryDone => '완료';

  @override
  String discoveryStepProgress(int current, int total) {
    return '$total개 중 $current번째';
  }

  @override
  String categoryFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '카테고리 $count개',
    );
    return '$_temp0';
  }

  @override
  String get categoryArchiveTitle => '카테고리 보관함';

  @override
  String categoryArchiveCount(int count) {
    return '보관함 ($count)';
  }

  @override
  String get categoryArchiveDescription => '거래 추가 시 숨겨지지만 내역과 보고서에는 남습니다';

  @override
  String get categoryArchiveEmpty => '보관된 카테고리가 없습니다';

  @override
  String get categoryArchiveEmptyDescription => '이 유형의 카테고리를 보관하면 여기에 표시됩니다';

  @override
  String get categoryListEmptyDescription => '+로 카테고리를 추가하거나 보관함에서 복원하세요';

  @override
  String get categoryArchivedResult => '카테고리를 보관했습니다';

  @override
  String get categoryRestoredResult => '카테고리를 목록으로 복원했습니다';

  @override
  String get premiumUnlimitedCategoriesTitle => '사용자 카테고리 무제한';

  @override
  String get premiumUnlimitedCategoriesDescription =>
      '필요한 만큼 지출과 수입 카테고리를 만드세요';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '사용자 카테고리 최대 $limit개',
    );
    return '$_temp0';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return '사용 중: $used / $limit';
  }

  @override
  String get customCategoryLimitDescription =>
      '기본 버전: 지출과 수입에 하나의 공통 한도가 적용되며 보관된 카테고리는 제외됩니다';

  @override
  String get expenseAdded => '지출을 추가했습니다';

  @override
  String get incomeAdded => '수입을 추가했습니다';

  @override
  String get keepTransaction => '유지';

  @override
  String get categoryAdded => '카테고리를 추가했습니다';

  @override
  String get transactionUpdated => '거래를 수정했습니다';

  @override
  String get transactionNoteLabel => '메모';

  @override
  String get optionalFieldHint => '선택 사항';

  @override
  String get deleteAmountDigit => '마지막 문자 삭제';

  @override
  String get clearAmount => '길게 눌러 금액 지우기';

  @override
  String transactionDateToday(String date) {
    return '오늘, $date';
  }

  @override
  String get noAvailableCategories => '사용 가능한 카테고리 없음';

  @override
  String get manageCategoriesHint => '설정에서 카테고리를 추가하거나 보관함에서 복원하세요';

  @override
  String get saveNote => '메모 저장';

  @override
  String get welcomeHeadline => '내 돈이 어디로\n가는지 알아보세요';

  @override
  String get welcomeDescription => '수입, 지출, 잔액을 한곳에서';

  @override
  String get welcomePrivacy => '기록은 기기에 저장됩니다';

  @override
  String get addTransactionNote => '메모 추가';

  @override
  String get transactionActions => '거래 작업';

  @override
  String get adsPrivacySubtitle => '개인정보';

  @override
  String get adsPrivacyTitle => '광고 설정';

  @override
  String get adsPrivacyUnavailable => '광고 설정을 열지 못했습니다. 나중에 다시 시도하세요';

  @override
  String get privacyPolicy => '개인정보 처리방침';

  @override
  String get termsOfUse => '이용약관';

  @override
  String get legalSectionTitle => '법적 정보';

  @override
  String get legalDocumentPendingTitle => '문서 준비 중';

  @override
  String get legalDocumentPendingBody =>
      '정식 출시 전에 공개 문서가 여기에 표시됩니다. 현재는 화면 테스트용 임시 표시입니다';

  @override
  String get subscriptionBillingDisclosure =>
      '스토어 설정에서 취소할 때까지 자동 갱신됩니다. 앱을 삭제해도 구독은 취소되지 않습니다';

  @override
  String get adsSectionTitle => '광고';

  @override
  String get adsPrivacyNotRequired => '현재 이 기기에는 Google 개인정보 옵션 양식이 필요하지 않습니다';

  @override
  String get externalLinkUnavailable => '링크를 열지 못했습니다. 나중에 다시 시도하세요';

  @override
  String get currentSubscriptionPlan => '현재 요금제';

  @override
  String get upgradeToPremium => 'Premium으로 업그레이드';

  @override
  String get contactSupport => '고객지원 문의';

  @override
  String get cancelSubscription => '구독 취소';

  @override
  String get aboutApp => '앱 정보';

  @override
  String get additionalSettings => '추가 설정';

  @override
  String get supportMessageIntro => '문제나 개선이 필요한 내용을 알려 주세요';

  @override
  String get supportMessageHint => '메시지';

  @override
  String get supportReplyHint => '이 이메일로 답변을 보내드립니다';

  @override
  String get supportMessageSend => '메시지 보내기';

  @override
  String get supportMessageSending => '보내는 중…';

  @override
  String get supportMessageAccepted => '메시지를 보냈습니다';

  @override
  String get supportMessageInvalid => '2000자 이내로 메시지를 입력하세요';

  @override
  String get supportConnectionFailed => '연결하지 못했습니다';

  @override
  String get supportConnectionHint => '인터넷 연결을 확인하세요';

  @override
  String get supportConnectionRetry => '다시 시도하기';

  @override
  String get supportConnectionChecking => '연결 중…';

  @override
  String get supportMessageNetwork =>
      '전송을 확인하지 못했습니다. 입력 내용은 남아 있습니다. 다시 시도하세요';

  @override
  String get supportMessageRateLimited => '요청이 너무 많습니다. 잠시 후 다시 시도하세요';

  @override
  String get supportMessageUnavailable =>
      '현재 고객지원을 이용할 수 없습니다. 입력 내용은 남아 있습니다. 나중에 다시 시도하세요';

  @override
  String get supportEmailLabel => '답변받을 이메일';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => '올바른 이메일 주소를 입력하세요';

  @override
  String get supportCooldownHint => '메시지는 10분에 한 번 보낼 수 있습니다';

  @override
  String supportCooldownUntil(String time) {
    return '다음 메시지는 $time에 보낼 수 있습니다';
  }

  @override
  String get languageJapanese => '日本語';

  @override
  String get languageKorean => '한국어';

  @override
  String get languageTraditionalChinese => '繁體中文';

  @override
  String get languageDutch => 'Nederlands';

  @override
  String get languageSwedish => 'Svenska';

  @override
  String get languageDanish => 'Dansk';

  @override
  String get languageCzech => 'Čeština';

  @override
  String get languageRomanian => 'Română';

  @override
  String get languageIndonesian => 'Bahasa Indonesia';

  @override
  String get languageVietnamese => 'Tiếng Việt';

  @override
  String get languageThai => 'ไทย';

  @override
  String get languageHindi => 'हिन्दी';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageHebrew => 'עברית';

  @override
  String get languageHungarian => 'Magyar';

  @override
  String get languageFinnish => 'Suomi';

  @override
  String get languageSlovak => 'Slovenčina';

  @override
  String get languageSlovenian => 'Slovenščina';

  @override
  String get reviewAccessCode => '접근 코드';

  @override
  String get reviewAccessActivate => '활성화';

  @override
  String get reviewAccessCheck => '이용 권한 확인';

  @override
  String get reviewAccessDisconnect => '데모 이용 해제';

  @override
  String get reviewAccessMissing =>
      'Premium 이용 권한이 아직 부여되지 않았습니다. 나중에 다시 확인하세요';

  @override
  String get reviewAccessGranted => 'Premium 이용 권한이 활성화되었습니다';

  @override
  String get reviewAccessDisconnected => '이용 권한이 해제되었습니다';

  @override
  String get reviewAccessInvalidCode => '유효한 접근 코드를 입력하세요';

  @override
  String get reviewAccessUnavailable => '현재 접근 코드를 사용할 수 없습니다';

  @override
  String get reviewAccessAlreadyPremium =>
      'Premium이 이미 활성화되어 있어 접근 코드가 필요하지 않습니다';

  @override
  String get companionHome => '홈';

  @override
  String get companionIntroTitle => '돈 관리를 함께하는 작은 친구';

  @override
  String get companionIntroDescription =>
      '수입과 지출을 기록하고 좋은 습관을 만들며 친구의 아늑한 집을 꾸며 보세요';

  @override
  String get companionProfile => '친구 만나기';

  @override
  String get companionNameHint => '1~24자의 이름을 입력하세요';

  @override
  String get companionPet => '친구 쓰다듬기';

  @override
  String get companionRoom => '나의 방';

  @override
  String get companionDecorate => '방 꾸미기';

  @override
  String get companionPlan => '월간 지출 계획';

  @override
  String get companionPlanDescription => '이번 달 전체 지출 한도를 정하세요';

  @override
  String get companionRemaining => '계획에서 남은 금액';

  @override
  String get companionBudgetBasis =>
      '오늘까지 기록된 지출 기준 · 월말 예상액이 한도의 110%를 넘으면 빠른 지출로 표시';

  @override
  String get companionTasks => '미션';

  @override
  String get companionDaily => '오늘 돌아보기';

  @override
  String get companionDailyDescription => '오늘의 기록을 확인하고 모두 기록했는지 확인하세요';

  @override
  String get companionNoActivity => '오늘 거래 없음';

  @override
  String get companionRecorded => '모두 기록했어요';

  @override
  String get companionWeekly => '주간 돌아보기';

  @override
  String get companionWeeklyDescription => '지난주의 수입, 지출, 가장 큰 지출 항목을 살펴보세요';

  @override
  String get companionFirstPlan => '첫 계획 세우기';

  @override
  String get companionFirstPlanDescription => '첫 월간 한도를 설정하면 돌봄 점수 1점을 받아요';

  @override
  String get companionRewardDescription =>
      '가계를 기록하고 반려동물을 돌보며 미션을 완료해 하트를 모으고 집을 꾸밀 아이템을 열어 보세요';

  @override
  String get companionCompleted => '완료';

  @override
  String get companionEquip => '방에 놓기';

  @override
  String get companionPreview => '미리 보기';

  @override
  String get companionRemove => '방에서 치우기';

  @override
  String get companionBackup => '친구 백업';

  @override
  String get companionBackupDescription => '친구, 방, 보상, 월간 한도 · 재무 기록은 별도로 백업해요';

  @override
  String get companionBackupConfirm =>
      '친구, 방, 보상, 월간 한도를 이 사본으로 바꿀까요? 재무 기록은 그대로 유지돼요';

  @override
  String get companionWeekCategory => '가장 큰 지출 항목';

  @override
  String get companionProgressError => '친구를 불러오지 못했어요 · 다시 시도하거나 친구 백업을 복원하세요';

  @override
  String companionCareMarks(int count) {
    return '돌봄 점수: $count';
  }

  @override
  String companionUnlockAt(int count) {
    return '필요한 점수: $count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': '고양이',
      'dog': '강아지',
      'other': '고양이',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': '계획을 세우고 함께 알맞은 속도를 찾아봐요',
      'calm': '기록한 지출이 계획 안에 있어요',
      'concerned': '계획보다 지출이 빨라요 · 함께 살펴봐요',
      'joyful': '작은 돌봄이 기쁨이 돼요 — 잘했어요',
      'other': '계획을 세우고 함께 알맞은 속도를 찾아봐요',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': '기본 침대',
      'simpleRug': '기본 러그',
      'ball': '공',
      'stripedRug': '줄무늬 러그',
      'fern': '고사리',
      'wovenBed': '바구니 침대',
      'garland': '가랜드',
      'plush': '토끼 인형',
      'starWallpaper': '별 벽지',
      'cloudBed': '구름 침대',
      'moonLamp': '달 조명',
      'constellation': '별자리 장식',
      'bookStack': '책 더미',
      'sunPillow': '해님 쿠션',
      'flowerVase': '데이지 꽃병',
      'dreamMobile': '꿈의 모빌',
      'leafRug': '나뭇잎 러그',
      'patchworkBed': '패치워크 침대',
      'other': '기본 침대',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return '레벨 $level';
  }

  @override
  String get companionClaimReward => '보상 받기';

  @override
  String get companionNextRewards => '다음 보상';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': '골골!',
      'dog': '멍! 안녕',
      'other': '골골!',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription =>
      '가계를 기록하고 반려동물을 돌보며 미션을 완료해 하트를 모으고 집을 꾸밀 아이템을 열어 보세요';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': '기록한 지출: $target',
      'income': '기록한 수입: $target',
      'recordDays': '새 내역을 기록한 날: $target',
      'dailyReviews': '일일 가계 확인: $target',
      'weeklyReviews': '주간 돌아보기: $target',
      'petDays': '반려동물을 쓰다듬은 날: $target',
      'decorationDays': '집을 꾸민 날: $target',
      'backupDays': '진행 상황을 저장한 날: $target',
      'planMonths': '계획을 세운 달: $target',
      'other': '미션: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'Spine 프로토타입';

  @override
  String get companionSpineHint =>
      'Spine 데모 부엉이예요: 장면 위로 손가락을 움직이면 고개를 돌리고, 탭하면 반응해요';

  @override
  String get companionAnimationPause => '애니메이션 일시 정지';

  @override
  String get companionAnimationResume => '애니메이션 재개';
}
