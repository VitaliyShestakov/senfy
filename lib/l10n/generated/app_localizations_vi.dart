// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get developmentAccessIsActive => 'Quyền truy cập phát triển đang bật';

  @override
  String get moreInsightIntoYourEveryday =>
      'Kiểm soát tốt hơn · Không quảng cáo';

  @override
  String get preferences => 'Tùy chọn';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get appearance => 'Giao diện';

  @override
  String get light => 'Sáng';

  @override
  String get dark => 'Tối';

  @override
  String get system => 'Theo hệ thống';

  @override
  String get currency => 'Tiền tệ';

  @override
  String get categories => 'Danh mục';

  @override
  String get personalizeYourTracker => 'Cá nhân hóa sổ thu chi';

  @override
  String get yourData => 'Dữ liệu của bạn';

  @override
  String get backupCopyLabel => 'Sao lưu';

  @override
  String get backupRestoreLabel => 'Khôi phục';

  @override
  String get backupStorageWarning =>
      'Chuyển bản sao lưu sang nơi khác trước khi xóa ứng dụng';

  @override
  String get backupStorageHelpTitle => 'Bản sao lưu nằm ở đâu?';

  @override
  String get backupStorageIosTitle => 'Trên iOS';

  @override
  String get backupStorageIphoneLocation => 'Tệp → Trên iPhone → Senfy';

  @override
  String get backupStorageAndroidTitle => 'Trên Android';

  @override
  String get backupStorageAndroidLocation => 'Chọn thư mục khi lưu bản sao lưu';

  @override
  String get backupStorageRemovalTitle => 'Giữ bản sao lưu an toàn';

  @override
  String get backupStorageRemovalHint =>
      'Trên iPhone, xóa Senfy cũng xóa các bản sao lưu trong thư mục ứng dụng\n\nTrước khi xóa, hãy mở Tệp và chuyển bản sao lưu sang iCloud Drive hoặc thư mục ngoài Senfy';

  @override
  String settingsAppVersion(String version) {
    return 'Phiên bản $version';
  }

  @override
  String get saveBackup => 'Lưu bản sao';

  @override
  String get keepACopyOutsideTheDatabase => 'Giữ bản sao ngoài cơ sở dữ liệu';

  @override
  String get restoreBackup => 'Khôi phục dữ liệu';

  @override
  String get replaceDataFromASenfyFile => 'Thay dữ liệu bằng tệp Senfy';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      'Trên iPhone, bản sao lưu nằm trong Tệp → Trên iPhone → Senfy. Chuyển sang nơi khác trước khi xóa ứng dụng. Trên Android, chọn nơi lưu khi sao lưu';

  @override
  String get subscription => 'Gói đăng ký';

  @override
  String get demoModeNoCharges => 'Chế độ demo · Không thu phí';

  @override
  String get restorePurchases => 'Khôi phục giao dịch mua';

  @override
  String get availableAfterStoreSetup => 'Có sau khi thiết lập cửa hàng';

  @override
  String get demoModeRealPurchasesAreNotConnected =>
      'Chế độ demo: chưa kết nối giao dịch mua thật';

  @override
  String get manageSubscription => 'Quản lý gói đăng ký';

  @override
  String get noActiveStoreSubscription => 'Không có gói đăng ký đang hoạt động';

  @override
  String get thereIsNoStoreSubscriptionToManage =>
      'Không có gói đăng ký qua cửa hàng để quản lý trong chế độ demo';

  @override
  String get developmentTools => 'Công cụ phát triển';

  @override
  String get testPremiumAccess => 'Thử quyền truy cập Premium';

  @override
  String get developmentAccessNotice =>
      'Chỉ hiển thị trong môi trường DEV. Không mô phỏng giao dịch mua thật và không nằm trong bản sao lưu';

  @override
  String get free => 'Miễn phí';

  @override
  String get premiumActive => 'Premium đang hoạt động';

  @override
  String get premiumExpired => 'Premium đã hết hạn';

  @override
  String get madeForAMoreMindfulEverydayV1 =>
      'Để mỗi ngày chi tiêu có ý thức hơn';

  @override
  String get backupSaved => 'Đã lưu bản sao lưu';

  @override
  String get savingCancelled => 'Đã hủy lưu';

  @override
  String get replaceYourData => 'Thay thế dữ liệu của bạn?';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      'Tất cả giao dịch, danh mục, ngân sách và cài đặt sẽ bị thay thế';

  @override
  String get backupRestoreSaveHint =>
      'Lưu bản sao dữ liệu hiện tại để có thể khôi phục sau này';

  @override
  String get cancel => 'Hủy';

  @override
  String get replaceWithoutSaving => 'Thay thế mà không lưu';

  @override
  String get saveAndRestore => 'Lưu và khôi phục';

  @override
  String get backupRestored => 'Đã khôi phục bản sao lưu';

  @override
  String get newCategory => 'Danh mục mới';

  @override
  String get expenses => 'Chi tiêu';

  @override
  String get income => 'Thu nhập';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      'Bản miễn phí có 3 danh mục tùy chỉnh đang hoạt động. Danh mục đã lưu trữ vẫn có trong báo cáo';

  @override
  String get archived => 'Đã lưu trữ';

  @override
  String get builtIn => 'Có sẵn';

  @override
  String get custom => 'Tùy chỉnh';

  @override
  String get restoreCategory => 'Khôi phục danh mục';

  @override
  String get archiveCategory => 'Lưu trữ danh mục';

  @override
  String get editCategory => 'Sửa danh mục';

  @override
  String get name => 'Tên';

  @override
  String get expense => 'Khoản chi';

  @override
  String get icon => 'BIỂU TƯỢNG';

  @override
  String get color => 'MÀU SẮC';

  @override
  String get color2 => 'Màu sắc';

  @override
  String get enterACategoryName => 'Nhập tên danh mục';

  @override
  String get saveCategory => 'Lưu danh mục';

  @override
  String get changeCurrency => 'Đổi tiền tệ';

  @override
  String get oneCurrencyAClearPicture => 'Một loại tiền, bức tranh rõ ràng';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      'Mọi giao dịch và ngân sách được quy đổi theo một tỷ giá bạn nhập, không dùng tỷ giá tại thời điểm phát sinh';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd =>
      'Chọn tiền tệ cho giao dịch và báo cáo';

  @override
  String get newCurrency => 'Tiền tệ mới';

  @override
  String get exchangeRate => 'Tỷ giá';

  @override
  String get previewConversion => 'Xem trước quy đổi';

  @override
  String get saveCurrency => 'Lưu tiền tệ';

  @override
  String get beforeAfter => 'Trước → Sau';

  @override
  String transactionsBudgets(String value1, String value2) {
    return 'Giao dịch: $value1 · Ngân sách: $value2';
  }

  @override
  String get budget => 'Ngân sách';

  @override
  String get eachAmountIsRoundedToTheNew =>
      'Mỗi số tiền được làm tròn đến đơn vị nhỏ nhất của tiền tệ mới. Phải lưu bản sao lưu trước khi quy đổi';

  @override
  String get saveBackupConvert => 'Sao lưu và quy đổi';

  @override
  String get convertAllYourData => 'Quy đổi toàn bộ dữ liệu?';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      'Giao dịch và ngân sách sẽ thay đổi. Muốn hoàn tác sau này, hãy khôi phục bản sao lưu. Bắt buộc lưu bản sao trước';

  @override
  String get currencyConvertedBackupSaved =>
      'Đã quy đổi tiền tệ và lưu bản sao lưu';

  @override
  String get backupCancelledNothingWasChanged =>
      'Đã hủy sao lưu. Không có gì thay đổi';

  @override
  String get premiumCategoriesShortTitle => 'Không giới hạn danh mục';

  @override
  String get analyticsPremiumTitle => 'Kiểm soát';

  @override
  String get analyticsPremiumTitleAccent => 'tài chính của bạn tốt hơn';

  @override
  String get analyticsPremiumDescription =>
      'Premium mở khóa báo cáo chi tiết và kế hoạch chi tiêu hằng tháng:';

  @override
  String get analyticsComparisonTitle => 'So sánh các kỳ';

  @override
  String get analyticsComparisonDescription =>
      'Xem thu nhập và chi tiêu thay đổi theo tháng, năm và danh mục';

  @override
  String get analyticsTrendsTitle => 'Xu hướng cả năm';

  @override
  String get analyticsTrendsDescription =>
      'Xem những tháng chi nhiều nhất trên một biểu đồ';

  @override
  String get savedBudgets => 'Ngân sách đã lưu';

  @override
  String get savedBudgetsReadOnly =>
      'Ngân sách vẫn được giữ. Tạo và sửa ngân sách cần Premium';

  @override
  String get thisPeriodIsStillInProgress => 'Kỳ này vẫn đang diễn ra';

  @override
  String get aBiggerPicture => 'Góc nhìn tổng thể hơn';

  @override
  String get compareMonthsAndYearsSpotChangesBy =>
      'So sánh tháng và năm, xem thay đổi theo danh mục và xu hướng cả năm';

  @override
  String get yearAtAGlance => 'Nhìn lại cả năm';

  @override
  String get categoryBudgets => 'Ngân sách theo danh mục';

  @override
  String get addBudgetShort => 'Thêm';

  @override
  String get addBudget => 'Thêm ngân sách';

  @override
  String get previousMonth => 'Tháng trước';

  @override
  String get nextMonth => 'Tháng sau';

  @override
  String get spendWithAPlan => 'Chi tiêu có kế hoạch';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS =>
      'Đặt hạn mức tháng theo danh mục và xem số còn lại trước lần mua tiếp theo';

  @override
  String get aPlanStartsHere => 'Kế hoạch bắt đầu từ đây';

  @override
  String get chooseACategoryAndAMonthlySpending =>
      'Chọn danh mục và hạn mức chi tiêu hằng tháng';

  @override
  String get createBudget => 'Tạo ngân sách';

  @override
  String get previousMonthCopiedExistingLimitsWereKept =>
      'Đã sao chép tháng trước. Giữ nguyên hạn mức hiện có';

  @override
  String get copyPreviousMonth => 'Sao chép tháng trước';

  @override
  String get illustrationYourReportsUnlockWithPremium =>
      'Minh họa · Mở khóa báo cáo với Premium';

  @override
  String get explorePremium => 'Mở Premium';

  @override
  String get comparedWithThePreviousPeriod => 'So sánh các kỳ';

  @override
  String get byCategory => 'Theo danh mục';

  @override
  String get analyticsNoPreviousExpenses => 'Không có chi tiêu trong kỳ trước';

  @override
  String get analyticsNoPreviousIncome => 'Không có thu nhập trong kỳ trước';

  @override
  String analyticsAmountIncreased(String amount) {
    return 'Tăng $amount';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return 'Giảm $amount';
  }

  @override
  String get analyticsAmountUnchanged => 'Không thay đổi';

  @override
  String get noPreviousAmount => 'Không có số tiền kỳ trước';

  @override
  String overBudgetBy(String value1) {
    return 'Vượt ngân sách $value1';
  }

  @override
  String left(String value1) {
    return 'Còn $value1';
  }

  @override
  String get monthlyBudget => 'Ngân sách tháng';

  @override
  String get category => 'Danh mục';

  @override
  String get spendingLimit => 'Hạn mức chi tiêu';

  @override
  String get saveBudget => 'Lưu ngân sách';

  @override
  String get budgetActions => 'Thao tác ngân sách';

  @override
  String get deleteBudget => 'Xóa ngân sách';

  @override
  String get overview => 'Tổng quan';

  @override
  String get transactions => 'Giao dịch';

  @override
  String get insights => 'Phân tích';

  @override
  String get settings => 'Cài đặt';

  @override
  String get storedOnYourDevice => 'Lưu trên thiết bị của bạn';

  @override
  String get makeRoomForWhatMatters => 'Dành chỗ cho điều quan trọng';

  @override
  String get everyLittleDetailInOnePlace => 'Mọi chi tiết trong một nơi';

  @override
  String get understandYourMoneyALittleBetter => 'Hiểu rõ tiền của mình hơn';

  @override
  String get yourMoneyYourPreferences => 'Tiền của bạn, tùy chọn của bạn';

  @override
  String get recentTransactions => 'Giao dịch gần đây';

  @override
  String get seeAll => 'Xem tất cả';

  @override
  String get aFreshStart => 'Khởi đầu mới';

  @override
  String get addYourFirstExpenseOrIncomeTo =>
      'Thêm khoản chi hoặc thu đầu tiên để xem tổng quan tiền của bạn';

  @override
  String get addTransaction => 'Thêm giao dịch';

  @override
  String get addExpense => 'Thêm khoản chi';

  @override
  String get history => 'Lịch sử';

  @override
  String get searchNotes => 'Tìm ghi chú';

  @override
  String get all => 'Tất cả';

  @override
  String get allCategories => 'Mọi danh mục';

  @override
  String get applyFilters => 'Áp dụng';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã chọn $count danh mục',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => 'Bỏ chọn danh mục';

  @override
  String get nothingHereYet => 'Chưa có gì ở đây';

  @override
  String get tryAnotherPeriodOrFilterOrAdd =>
      'Thử kỳ hoặc bộ lọc khác, hoặc thêm giao dịch';

  @override
  String get month => 'Tháng';

  @override
  String get year => 'Năm';

  @override
  String get previousPeriod => 'Kỳ trước';

  @override
  String get chooseAYear => 'Chọn năm';

  @override
  String get nextPeriod => 'Kỳ sau';

  @override
  String get currentPeriod => 'Kỳ hiện tại';

  @override
  String get remainingThisPeriod => 'Còn lại trong kỳ này';

  @override
  String get whereItAllGoes => 'Tiền đã đi đâu';

  @override
  String get totalSpent => 'TỔNG CHI';

  @override
  String categories2(String value1) {
    return '$value1 danh mục';
  }

  @override
  String get yourFirstExpenseWillBringThisChart =>
      'Khoản chi đầu tiên sẽ làm biểu đồ này sống động';

  @override
  String get newTransaction => 'Giao dịch mới';

  @override
  String get editTransaction => 'Sửa giao dịch';

  @override
  String get amount => 'Số tiền';

  @override
  String get category2 => 'DANH MỤC';

  @override
  String get date => 'Ngày';

  @override
  String get noteOptional => 'Ghi chú (tùy chọn)';

  @override
  String get saveTransaction => 'Lưu giao dịch';

  @override
  String get deleteTransaction => 'Xóa giao dịch';

  @override
  String get deleteAction => 'Xóa';

  @override
  String get deleteTransactionConfirmation =>
      'Giao dịch sẽ bị xóa khỏi lịch sử và tổng số trong kỳ được tính lại';

  @override
  String get chooseACategory => 'Chọn danh mục';

  @override
  String get transactionDeleted => 'Đã xóa giao dịch';

  @override
  String get undo => 'Hoàn tác';

  @override
  String get close => 'Đóng';

  @override
  String get makeSpaceForEveryPartOfYour => 'Dành chỗ cho mọi phần cuộc sống';

  @override
  String get seeHowYourHabitsChangeOverTime =>
      'Xem thói quen thay đổi theo thời gian';

  @override
  String get giveEveryCategoryALittleDirection =>
      'Định hướng cho từng danh mục';

  @override
  String get moreClarityMorePossibilities => 'Rõ ràng hơn, nhiều khả năng hơn';

  @override
  String get unlimitedCustomCategories => 'Danh mục tùy chỉnh không giới hạn';

  @override
  String get periodComparisonsYearlyTrends => 'So sánh các kỳ và xu hướng năm';

  @override
  String get monthlyCategoryBudgets => 'Ngân sách tháng theo danh mục';

  @override
  String get yearly => 'Hằng năm';

  @override
  String get monthly => 'Hằng tháng';

  @override
  String get demo => 'Demo';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      'CHẾ ĐỘ DEMO · Không thu phí\nChưa kết nối giao dịch mua qua cửa hàng. Giá sẽ xuất hiện sau khi thiết lập';

  @override
  String get demoOnlyNoPaymentWasMadeAnd =>
      'Chỉ là demo. Chưa thanh toán và chưa kích hoạt gói đăng ký';

  @override
  String get previewSubscription => 'Xem trước gói đăng ký';

  @override
  String get demoModeStoreRestorationIsNotConnected =>
      'Chế độ demo: chưa kết nối khôi phục giao dịch mua';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      'Không có dùng thử. Có thể quản lý gói đăng ký thật sau khi kết nối thanh toán cửa hàng';

  @override
  String get yourCurrency => 'Tiền tệ của bạn';

  @override
  String get letSGetStarted => 'Bắt đầu nào';

  @override
  String get noRegistrationRequired => 'Không cần đăng ký tài khoản';

  @override
  String get appName => 'Senfy';

  @override
  String get continueFree => 'Tiếp tục miễn phí';

  @override
  String get categoryRequired => 'Chọn danh mục';

  @override
  String get errorAmount => 'Nhập số tiền';

  @override
  String get errorPrecision => 'Dùng số chữ số thập phân mà tiền tệ này hỗ trợ';

  @override
  String get errorRate => 'Nhập tỷ giá dương (tối đa 12 chữ số thập phân)';

  @override
  String get errorBackup =>
      'Bản sao lưu bị hỏng hoặc dùng định dạng không hỗ trợ';

  @override
  String get errorStaleConversion =>
      'Dữ liệu đã thay đổi. Hãy xem trước quy đổi lần nữa';

  @override
  String get errorConversion =>
      'Kiểm tra dữ liệu. Số tiền quy đổi phải lớn hơn 0 và trong phạm vi cho phép';

  @override
  String get errorBudgetExists =>
      'Danh mục này đã có ngân sách trong tháng đã chọn';

  @override
  String get errorBudgetChanged => 'Ngân sách đã thay đổi — mở lại và thử nữa';

  @override
  String get errorGeneric =>
      'Không hoàn tất được thao tác. Dữ liệu đã lưu vẫn an toàn. Hãy thử lại';

  @override
  String get errorUndo =>
      'Không thể hoàn tác sau khi đổi tiền tệ. Khôi phục bản sao lưu nếu cần';

  @override
  String get uiKit => 'Bộ giao diện';

  @override
  String get uiKitDescription => 'Thành phần chung và giá trị thiết kế';

  @override
  String get primaryAction => 'Thao tác chính';

  @override
  String get secondaryAction => 'Thao tác phụ';

  @override
  String get inputExample => 'Ví dụ nhập liệu';

  @override
  String get loadingData => 'Đang mở sổ thu chi…';

  @override
  String get noActiveCategories =>
      'Khôi phục danh mục trong Cài đặt để thêm giao dịch';

  @override
  String iconColor(int number) {
    return 'Màu $number';
  }

  @override
  String get demoPurchaseResult =>
      'Chỉ là demo. Chưa thanh toán và chưa kích hoạt gói đăng ký';

  @override
  String get demoRestoreResult =>
      'Chế độ demo: chưa kết nối khôi phục giao dịch mua';

  @override
  String get backupSavedResult => 'Đã lưu bản sao lưu';

  @override
  String get backupCancelledResult => 'Đã hủy lưu';

  @override
  String get backupRestoredResult => 'Đã khôi phục bản sao lưu';

  @override
  String get conversionSavedResult => 'Đã quy đổi tiền tệ và lưu bản sao lưu';

  @override
  String get conversionCancelledResult =>
      'Đã hủy sao lưu. Không có gì thay đổi';

  @override
  String get copiedBudgetsTitle => 'Đã sao chép ngân sách';

  @override
  String get copiedBudgetsDescription => 'Đã giữ nguyên hạn mức hiện có';

  @override
  String get copiedBudgetsResult =>
      'Đã sao chép tháng trước. Giữ nguyên hạn mức hiện có';

  @override
  String get categoryExpenseGroceries => 'Thực phẩm';

  @override
  String get categoryExpenseCafe => 'Cà phê và ăn uống';

  @override
  String get categoryExpenseTransport => 'Đi lại';

  @override
  String get categoryExpenseHome => 'Nhà ở và hóa đơn';

  @override
  String get categoryExpenseShopping => 'Mua sắm';

  @override
  String get categoryExpenseHealth => 'Sức khỏe';

  @override
  String get categoryExpenseFun => 'Giải trí';

  @override
  String get categoryExpenseEducation => 'Giáo dục';

  @override
  String get categoryExpenseTravel => 'Du lịch';

  @override
  String get categoryExpenseOther => 'Khác';

  @override
  String get categoryIncomeSalary => 'Lương';

  @override
  String get categoryIncomeFreelance => 'Làm tự do';

  @override
  String get categoryIncomeGift => 'Quà tặng';

  @override
  String get categoryIncomeInvestments => 'Đầu tư';

  @override
  String get categoryIncomeOther => 'Thu nhập khác';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count danh mục',
      zero: 'Không có danh mục',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => 'Tiếp tục';

  @override
  String get senfyPremium => 'Senfy Premium';

  @override
  String get couldNotOpenYourData => 'Không mở được dữ liệu';

  @override
  String get yourDatabaseHasNotBeenResetRetry =>
      'Cơ sở dữ liệu chưa bị đặt lại. Hãy thử mở lại';

  @override
  String get retry => 'Thử lại';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return 'Ngân sách · $category';
  }

  @override
  String get searchCategories => 'Tìm danh mục';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => 'Xóa tìm kiếm';

  @override
  String get noMatchingCategories => 'Không có danh mục phù hợp';

  @override
  String get tryAnotherCategoryQuery => 'Thử tên khác hoặc xóa tìm kiếm';

  @override
  String get resetFilters => 'Đặt lại';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giao dịch',
      zero: 'Không có giao dịch',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode => 'Chế độ thử nghiệm · Không thu phí thật';

  @override
  String get subscriptionUnknown => 'Không lấy được trạng thái đăng ký';

  @override
  String get subscriptionNetwork =>
      'Không kết nối được dịch vụ đăng ký — kiểm tra kết nối và thử lại';

  @override
  String get subscriptionConfiguration =>
      'Chưa thiết lập giao dịch mua cho phiên bản này';

  @override
  String get subscriptionUnavailable =>
      'Chưa có gói đăng ký — vui lòng thử lại sau';

  @override
  String get subscriptionNotAllowed =>
      'Cửa hàng không hoàn tất được giao dịch mua — kiểm tra tài khoản và cài đặt thanh toán';

  @override
  String get subscriptionUnsupported =>
      'Gói đăng ký có trong ứng dụng iOS và Android';

  @override
  String get subscriptionBusy => 'Một thao tác đăng ký đang diễn ra';

  @override
  String get subscriptionError =>
      'Không hoàn tất được thao tác đăng ký — hãy thử lại';

  @override
  String get subscriptionPurchased => 'Đã kích hoạt quyền truy cập Premium';

  @override
  String get subscriptionPurchaseThankYou =>
      'Cảm ơn bạn đã đăng ký!\nBạn luôn có thể gửi góp ý về ứng dụng hoặc ý tưởng cải tiến cho bộ phận hỗ trợ';

  @override
  String get subscriptionRestored => 'Đã khôi phục quyền truy cập Premium';

  @override
  String get subscriptionNothingToRestore =>
      'Không tìm thấy giao dịch mua Premium còn hiệu lực';

  @override
  String get subscriptionPending =>
      'Đang chờ duyệt thanh toán — Premium sẽ kích hoạt sau khi xác nhận';

  @override
  String get subscriptionEntitlementMissing =>
      'Đã mua thành công nhưng chưa có Premium — hãy thử khôi phục giao dịch mua';

  @override
  String get subscriptionRestoreDescription =>
      'Khôi phục quyền truy cập từ giao dịch mua trước';

  @override
  String subscriptionRenewsOn(String date) {
    return 'Gia hạn vào $date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return 'Truy cập đến $date';
  }

  @override
  String get weekly => 'Hằng tuần';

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
  String get historyFiltersTitle => 'Bộ lọc';

  @override
  String get currentLanguage => 'Ngôn ngữ hiện tại';

  @override
  String get searchLanguages => 'Tìm ngôn ngữ';

  @override
  String get noMatchingLanguages => 'Không tìm thấy ngôn ngữ';

  @override
  String get tryAnotherLanguageQuery => 'Thử tên hoặc mã ngôn ngữ khác';

  @override
  String get chooseAMonth => 'Chọn tháng';

  @override
  String get pickerDone => 'Xong';

  @override
  String undoSecondsRemaining(int seconds) {
    return 'Có thể hoàn tác trong $seconds giây';
  }

  @override
  String get currentMonth => 'Tháng này';

  @override
  String get currentYear => 'Năm nay';

  @override
  String get returnToCurrentMonth => 'Về tháng này';

  @override
  String get returnToCurrentYear => 'Về năm nay';

  @override
  String get searchCurrencies => 'Mã hoặc ký hiệu tiền tệ';

  @override
  String get noMatchingCurrencies => 'Không tìm thấy tiền tệ';

  @override
  String get tryAnotherCurrencyQuery => 'Thử mã hoặc ký hiệu tiền tệ khác';

  @override
  String get premiumAdFreeTitle => 'Không quảng cáo';

  @override
  String get premiumAdFreeDescription =>
      'Premium loại bỏ quảng cáo trong toàn bộ ứng dụng';

  @override
  String get addTransactionDiscoveryMessage =>
      'Khoản chi hay khoản thu? Ghi lại chỉ với vài lần chạm';

  @override
  String get onboardingQuickStartTitle => 'Giao dịch đầu tiên trong 3 bước';

  @override
  String onboardingStartStep(String buttonLabel) {
    return 'Chạm “$buttonLabel” bên dưới';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return 'Trên màn hình “$overviewLabel”, chạm + ở giữa phía dưới';
  }

  @override
  String get onboardingSaveStep =>
      'Nhập số tiền, chọn danh mục và lưu giao dịch';

  @override
  String get discoveryOverviewMessage =>
      'Xem số còn lại và tiền của bạn đã đi đâu';

  @override
  String get discoveryHistoryMessage =>
      'Mọi giao dịch trong tầm tay, có tìm kiếm và bộ lọc';

  @override
  String get discoveryAnalyticsMessage =>
      'Theo dõi chi tiêu và lập ngân sách với Premium';

  @override
  String get discoverySettingsMessage => 'Cá nhân hóa Senfy và sao lưu dữ liệu';

  @override
  String get discoveryNext => 'Tiếp';

  @override
  String get discoveryBack => 'Quay lại';

  @override
  String get discoverySkip => 'Bỏ qua';

  @override
  String get discoveryDone => 'Xong';

  @override
  String discoveryStepProgress(int current, int total) {
    return '$current trên $total';
  }

  @override
  String categoryFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count danh mục',
    );
    return '$_temp0';
  }

  @override
  String get categoryArchiveTitle => 'Kho danh mục';

  @override
  String categoryArchiveCount(int count) {
    return 'Đã lưu trữ ($count)';
  }

  @override
  String get categoryArchiveDescription =>
      'Các danh mục này ẩn khi thêm giao dịch nhưng vẫn có trong lịch sử và báo cáo';

  @override
  String get categoryArchiveEmpty => 'Chưa có danh mục lưu trữ';

  @override
  String get categoryArchiveEmptyDescription =>
      'Danh mục loại này sẽ xuất hiện ở đây sau khi được lưu trữ';

  @override
  String get categoryListEmptyDescription =>
      'Dùng + để thêm danh mục hoặc khôi phục từ kho lưu trữ';

  @override
  String get categoryArchivedResult => 'Đã chuyển danh mục vào kho lưu trữ';

  @override
  String get categoryRestoredResult => 'Đã khôi phục danh mục vào danh sách';

  @override
  String get premiumUnlimitedCategoriesTitle =>
      'Danh mục tùy chỉnh không giới hạn';

  @override
  String get premiumUnlimitedCategoriesDescription =>
      'Tạo bao nhiêu danh mục thu và chi tùy nhu cầu';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Tối đa $limit danh mục tùy chỉnh',
    );
    return '$_temp0';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return 'Đã dùng: $used trên $limit';
  }

  @override
  String get customCategoryLimitDescription =>
      'Bản cơ bản: dùng chung hạn mức cho thu và chi; không tính danh mục đã lưu trữ';

  @override
  String get expenseAdded => 'Đã thêm khoản chi';

  @override
  String get incomeAdded => 'Đã thêm khoản thu';

  @override
  String get keepTransaction => 'Giữ lại';

  @override
  String get categoryAdded => 'Đã thêm danh mục';

  @override
  String get transactionUpdated => 'Đã cập nhật giao dịch';

  @override
  String get transactionNoteLabel => 'Ghi chú';

  @override
  String get optionalFieldHint => 'Tùy chọn';

  @override
  String get deleteAmountDigit => 'Xóa ký tự cuối';

  @override
  String get clearAmount => 'Nhấn giữ để xóa số tiền';

  @override
  String transactionDateToday(String date) {
    return 'Hôm nay, $date';
  }

  @override
  String get noAvailableCategories => 'Không có danh mục khả dụng';

  @override
  String get manageCategoriesHint =>
      'Thêm danh mục hoặc khôi phục từ kho lưu trữ trong Cài đặt';

  @override
  String get saveNote => 'Lưu ghi chú';

  @override
  String get welcomeHeadline => 'Biết tiền của bạn\nđã đi đâu';

  @override
  String get welcomeDescription => 'Thu nhập, chi tiêu và số dư trong một nơi';

  @override
  String get welcomePrivacy => 'Các bản ghi được lưu trên thiết bị của bạn';

  @override
  String get addTransactionNote => 'Thêm ghi chú';

  @override
  String get transactionActions => 'Thao tác giao dịch';

  @override
  String get adsPrivacySubtitle => 'Quyền riêng tư';

  @override
  String get adsPrivacyTitle => 'Tùy chọn quảng cáo';

  @override
  String get adsPrivacyUnavailable =>
      'Không mở được tùy chọn quảng cáo. Vui lòng thử lại sau';

  @override
  String get privacyPolicy => 'Chính sách quyền riêng tư';

  @override
  String get termsOfUse => 'Điều khoản sử dụng';

  @override
  String get legalSectionTitle => 'Pháp lý';

  @override
  String get legalDocumentPendingTitle => 'Đang chuẩn bị tài liệu';

  @override
  String get legalDocumentPendingBody =>
      'Tài liệu công khai sẽ có ở đây trước khi phát hành. Đây là nội dung tạm để thử giao diện';

  @override
  String get subscriptionBillingDisclosure =>
      'Gói đăng ký tự gia hạn đến khi hủy trong cài đặt cửa hàng. Xóa ứng dụng không hủy gói đăng ký';

  @override
  String get adsSectionTitle => 'Quảng cáo';

  @override
  String get adsPrivacyNotRequired =>
      'Hiện Google không yêu cầu biểu mẫu tùy chọn quyền riêng tư cho thiết bị này';

  @override
  String get externalLinkUnavailable =>
      'Không mở được liên kết. Vui lòng thử lại sau';

  @override
  String get currentSubscriptionPlan => 'Gói hiện tại';

  @override
  String get upgradeToPremium => 'Nâng cấp Premium';

  @override
  String get contactSupport => 'Liên hệ hỗ trợ';

  @override
  String get cancelSubscription => 'Hủy gói đăng ký';

  @override
  String get aboutApp => 'Về ứng dụng';

  @override
  String get additionalSettings => 'Bổ sung';

  @override
  String get supportMessageIntro =>
      'Cho chúng tôi biết sự cố hoặc điều có thể cải thiện';

  @override
  String get supportMessageHint => 'Tin nhắn của bạn';

  @override
  String get supportReplyHint => 'Chúng tôi sẽ trả lời qua email này';

  @override
  String get supportMessageSend => 'Gửi tin nhắn';

  @override
  String get supportMessageSending => 'Đang gửi…';

  @override
  String get supportMessageAccepted => 'Đã gửi tin nhắn';

  @override
  String get supportMessageInvalid => 'Nhập tin nhắn không quá 2000 ký tự';

  @override
  String get supportConnectionFailed => 'Không kết nối được';

  @override
  String get supportConnectionHint => 'Kiểm tra kết nối internet';

  @override
  String get supportConnectionRetry => 'Thử lại';

  @override
  String get supportConnectionChecking => 'Đang kết nối…';

  @override
  String get supportMessageNetwork =>
      'Chưa xác nhận được việc gửi. Nội dung vẫn được giữ — hãy thử lại';

  @override
  String get supportMessageRateLimited =>
      'Quá nhiều yêu cầu. Vui lòng thử lại sau ít phút';

  @override
  String get supportMessageUnavailable =>
      'Bộ phận hỗ trợ hiện không khả dụng. Nội dung vẫn được giữ — vui lòng thử lại sau';

  @override
  String get supportEmailLabel => 'Email nhận phản hồi';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => 'Nhập địa chỉ email hợp lệ';

  @override
  String get supportCooldownHint => 'Bạn có thể gửi một tin nhắn mỗi 10 phút';

  @override
  String supportCooldownUntil(String time) {
    return 'Bạn có thể gửi tin nhắn tiếp theo lúc $time';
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
  String get reviewAccessCode => 'Mã truy cập';

  @override
  String get reviewAccessActivate => 'Kích hoạt';

  @override
  String get reviewAccessCheck => 'Kiểm tra quyền truy cập';

  @override
  String get reviewAccessDisconnect => 'Tắt quyền truy cập';

  @override
  String get reviewAccessMissing =>
      'Quyền truy cập Premium chưa được cấp — hãy kiểm tra lại sau';

  @override
  String get reviewAccessGranted => 'Đã kích hoạt quyền truy cập Premium';

  @override
  String get reviewAccessDisconnected => 'Đã tắt quyền truy cập';

  @override
  String get reviewAccessInvalidCode => 'Nhập mã truy cập hợp lệ';

  @override
  String get reviewAccessUnavailable => 'Hiện không thể sử dụng mã truy cập';

  @override
  String get reviewAccessAlreadyPremium =>
      'Premium đã được kích hoạt — không cần mã truy cập';

  @override
  String get companionHome => 'Nhà';

  @override
  String get companionIntroTitle => 'Người bạn nhỏ cho tài chính của bạn';

  @override
  String get companionIntroDescription =>
      'Ghi chép tiền bạc, tạo thói quen tốt và xây ngôi nhà ấm cúng cho bạn đồng hành';

  @override
  String get companionProfile => 'Làm quen bạn đồng hành';

  @override
  String get companionNameHint => 'Chọn tên dài 1–24 ký tự';

  @override
  String get companionPet => 'Vuốt ve bạn đồng hành';

  @override
  String get companionRoom => 'Phòng của bạn';

  @override
  String get companionDecorate => 'Trang trí';

  @override
  String get companionPlan => 'Kế hoạch chi tiêu tháng';

  @override
  String get companionPlanDescription =>
      'Đặt tổng hạn mức chi tiêu cho tháng này';

  @override
  String get companionRemaining => 'Còn lại trong kế hoạch';

  @override
  String get companionBudgetBasis =>
      'Chi tiêu đã ghi đến hôm nay · Dự báo vượt 110% hạn mức cho thấy nhịp chi nhanh hơn';

  @override
  String get companionTasks => 'Nhiệm vụ';

  @override
  String get companionDaily => 'Nhìn lại hôm nay';

  @override
  String get companionDailyDescription =>
      'Kiểm tra các mục hôm nay và xác nhận đã ghi đầy đủ';

  @override
  String get companionNoActivity => 'Hôm nay không có giao dịch';

  @override
  String get companionRecorded => 'Đã ghi đầy đủ';

  @override
  String get companionWeekly => 'Nhìn lại tuần qua';

  @override
  String get companionWeeklyDescription =>
      'Xem thu nhập, chi tiêu và danh mục lớn nhất của tuần trước';

  @override
  String get companionFirstPlan => 'Lập kế hoạch đầu tiên';

  @override
  String get companionFirstPlanDescription =>
      'Hạn mức tháng đầu tiên tặng một điểm chăm sóc';

  @override
  String get companionRewardDescription =>
      'Ghi chép tài chính, chăm sóc thú cưng và hoàn thành nhiệm vụ để nhận tim cùng đồ dùng mới cho ngôi nhà';

  @override
  String get companionCompleted => 'Hoàn thành';

  @override
  String get companionEquip => 'Đặt trong phòng';

  @override
  String get companionPreview => 'Xem trước';

  @override
  String get companionRemove => 'Cất khỏi phòng';

  @override
  String get companionBackup => 'Sao lưu bạn đồng hành';

  @override
  String get companionBackupDescription =>
      'Bạn đồng hành, phòng, phần thưởng và hạn mức · Dữ liệu tài chính được sao lưu riêng';

  @override
  String get companionBackupConfirm =>
      'Thay bạn đồng hành, phòng, phần thưởng và hạn mức bằng bản này? Dữ liệu tài chính được giữ nguyên';

  @override
  String get companionWeekCategory => 'Danh mục chi tiêu lớn nhất';

  @override
  String get companionProgressError =>
      'Không tải được bạn đồng hành · Thử lại hoặc khôi phục bản sao lưu';

  @override
  String companionCareMarks(int count) {
    return 'Điểm chăm sóc: $count';
  }

  @override
  String companionUnlockAt(int count) {
    return 'Điểm cần có: $count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Mèo',
      'dog': 'Chó',
      'other': 'Mèo',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': 'Lập kế hoạch và cùng tìm nhịp phù hợp nhé',
      'calm': 'Chi tiêu đã ghi nằm trong kế hoạch',
      'concerned': 'Chi tiêu nhanh hơn kế hoạch · Cùng xem lại nhé',
      'joyful': 'Một chút chăm sóc, một chút niềm vui — giỏi lắm',
      'other': 'Lập kế hoạch và cùng tìm nhịp phù hợp nhé',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': 'Giường đơn giản',
      'simpleRug': 'Thảm đơn giản',
      'ball': 'Bóng',
      'stripedRug': 'Thảm sọc',
      'fern': 'Dương xỉ',
      'wovenBed': 'Giường đan',
      'garland': 'Dây cờ',
      'plush': 'Thỏ bông',
      'starWallpaper': 'Giấy dán sao',
      'cloudBed': 'Giường mây',
      'moonLamp': 'Đèn trăng',
      'constellation': 'Chòm sao',
      'bookStack': 'Chồng sách',
      'sunPillow': 'Gối mặt trời',
      'flowerVase': 'Bình hoa cúc',
      'dreamMobile': 'Đồ treo giấc mơ',
      'leafRug': 'Thảm chiếc lá',
      'patchworkBed': 'Giường chắp vá',
      'other': 'Giường đơn giản',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return 'Cấp $level';
  }

  @override
  String get companionClaimReward => 'Nhận thưởng';

  @override
  String get companionNextRewards => 'Phần thưởng tiếp theo';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Rừ rừ!',
      'dog': 'Gâu! Chào bạn',
      'other': 'Rừ rừ!',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription =>
      'Ghi chép tài chính, chăm sóc thú cưng và hoàn thành nhiệm vụ để nhận tim cùng đồ dùng mới cho ngôi nhà';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': 'Khoản chi đã ghi: $target',
      'income': 'Khoản thu đã ghi: $target',
      'recordDays': 'Ngày có bản ghi mới: $target',
      'dailyReviews': 'Lần kiểm tra tài chính hằng ngày: $target',
      'weeklyReviews': 'Lần xem lại tuần: $target',
      'petDays': 'Ngày vuốt ve thú cưng: $target',
      'decorationDays': 'Ngày trang trí nhà: $target',
      'backupDays': 'Ngày lưu tiến trình: $target',
      'planMonths': 'Tháng có kế hoạch: $target',
      'other': 'Nhiệm vụ: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'Nguyên mẫu Spine';

  @override
  String get companionSpineHint =>
      'Cú mèo minh họa Spine: kéo ngón tay trên cảnh để cú quay đầu, hoặc chạm để xem phản ứng';

  @override
  String get companionAnimationPause => 'Tạm dừng hoạt ảnh';

  @override
  String get companionAnimationResume => 'Tiếp tục hoạt ảnh';
}
