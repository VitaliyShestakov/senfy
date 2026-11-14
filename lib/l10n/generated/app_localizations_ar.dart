// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get developmentAccessIsActive => 'وصول التطوير مفعّل';

  @override
  String get moreInsightIntoYourEveryday => 'تحكم أكبر · بلا إعلانات';

  @override
  String get preferences => 'التفضيلات';

  @override
  String get language => 'اللغة';

  @override
  String get appearance => 'المظهر';

  @override
  String get light => 'فاتح';

  @override
  String get dark => 'داكن';

  @override
  String get system => 'النظام';

  @override
  String get currency => 'العملة';

  @override
  String get categories => 'الفئات';

  @override
  String get personalizeYourTracker => 'خصّص سجلّك المالي';

  @override
  String get yourData => 'بياناتك';

  @override
  String get backupCopyLabel => 'نسخة احتياطية';

  @override
  String get backupRestoreLabel => 'استعادة';

  @override
  String get backupStorageWarning =>
      'انقل النسخة الاحتياطية إلى مكان آخر قبل حذف التطبيق';

  @override
  String get backupStorageHelpTitle => 'أين تُحفظ النسخة الاحتياطية؟';

  @override
  String get backupStorageIosTitle => 'على iOS';

  @override
  String get backupStorageIphoneLocation =>
      'الملفات ← على الـ iPhone الخاص بي ← Senfy';

  @override
  String get backupStorageAndroidTitle => 'على Android';

  @override
  String get backupStorageAndroidLocation =>
      'اختر مجلدًا عند حفظ النسخة الاحتياطية';

  @override
  String get backupStorageRemovalTitle => 'احتفظ بنسختك بأمان';

  @override
  String get backupStorageRemovalHint =>
      'حذف Senfy من iPhone يحذف أيضًا النسخ الاحتياطية داخل مجلد التطبيق\n\nافتح «الملفات» أولًا وانقل النسخة إلى iCloud Drive أو مجلد خارج Senfy';

  @override
  String settingsAppVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String get saveBackup => 'حفظ نسخة';

  @override
  String get keepACopyOutsideTheDatabase => 'احتفظ بنسخة خارج قاعدة البيانات';

  @override
  String get restoreBackup => 'استعادة البيانات';

  @override
  String get replaceDataFromASenfyFile => 'استبدال البيانات من ملف Senfy';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      'على iPhone تُحفظ النسخ في الملفات ← على الـ iPhone الخاص بي ← Senfy. انقلها قبل حذف التطبيق. على Android اختر مكان الحفظ';

  @override
  String get subscription => 'الاشتراك';

  @override
  String get demoModeNoCharges => 'الوضع التجريبي · بلا رسوم';

  @override
  String get restorePurchases => 'استعادة المشتريات';

  @override
  String get availableAfterStoreSetup => 'متاح بعد إعداد المتجر';

  @override
  String get demoModeRealPurchasesAreNotConnected =>
      'الوضع التجريبي: المشتريات الفعلية غير متصلة';

  @override
  String get manageSubscription => 'إدارة الاشتراك';

  @override
  String get noActiveStoreSubscription => 'لا يوجد اشتراك نشط من المتجر';

  @override
  String get thereIsNoStoreSubscriptionToManage =>
      'لا يوجد اشتراك من المتجر لإدارته في الوضع التجريبي';

  @override
  String get developmentTools => 'أدوات التطوير';

  @override
  String get testPremiumAccess => 'اختبار وصول Premium';

  @override
  String get developmentAccessNotice =>
      'يظهر في بيئة DEV فقط. لا يحاكي شراءً فعليًا ولا يُضمّن في النسخ الاحتياطية';

  @override
  String get free => 'مجاني';

  @override
  String get premiumActive => 'Premium نشط';

  @override
  String get premiumExpired => 'انتهى Premium';

  @override
  String get madeForAMoreMindfulEverydayV1 => 'ليوميات أكثر وعيًا';

  @override
  String get backupSaved => 'حُفظت النسخة الاحتياطية';

  @override
  String get savingCancelled => 'أُلغي الحفظ';

  @override
  String get replaceYourData => 'استبدال بياناتك؟';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      'سيتم استبدال جميع المعاملات والفئات والميزانيات والإعدادات';

  @override
  String get backupRestoreSaveHint =>
      'احفظ نسخة من بياناتك الحالية لاستعادتها لاحقًا';

  @override
  String get cancel => 'إلغاء';

  @override
  String get replaceWithoutSaving => 'استبدال دون حفظ';

  @override
  String get saveAndRestore => 'حفظ واستعادة';

  @override
  String get backupRestored => 'استُعيدت النسخة الاحتياطية';

  @override
  String get newCategory => 'فئة جديدة';

  @override
  String get expenses => 'المصروفات';

  @override
  String get income => 'الدخل';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      'تشمل النسخة المجانية 3 فئات مخصصة نشطة. تبقى الفئات المؤرشفة في التقارير';

  @override
  String get archived => 'مؤرشف';

  @override
  String get builtIn => 'مدمج';

  @override
  String get custom => 'مخصص';

  @override
  String get restoreCategory => 'استعادة الفئة';

  @override
  String get archiveCategory => 'أرشفة الفئة';

  @override
  String get editCategory => 'تعديل الفئة';

  @override
  String get name => 'الاسم';

  @override
  String get expense => 'مصروف';

  @override
  String get icon => 'الأيقونة';

  @override
  String get color => 'اللون';

  @override
  String get color2 => 'اللون';

  @override
  String get enterACategoryName => 'أدخل اسم الفئة';

  @override
  String get saveCategory => 'حفظ الفئة';

  @override
  String get changeCurrency => 'تغيير العملة';

  @override
  String get oneCurrencyAClearPicture => 'عملة واحدة. صورة واضحة';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      'ستُحوّل جميع المعاملات والميزانيات بسعر صرف واحد تُدخله، وليس بأسعار تاريخية';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd =>
      'اختر عملة المعاملات والتقارير';

  @override
  String get newCurrency => 'العملة الجديدة';

  @override
  String get exchangeRate => 'سعر الصرف';

  @override
  String get previewConversion => 'معاينة التحويل';

  @override
  String get saveCurrency => 'حفظ العملة';

  @override
  String get beforeAfter => 'قبل ← بعد';

  @override
  String transactionsBudgets(String value1, String value2) {
    return 'المعاملات: $value1 · الميزانيات: $value2';
  }

  @override
  String get budget => 'الميزانية';

  @override
  String get eachAmountIsRoundedToTheNew =>
      'تُقرّب المبالغ إلى أصغر وحدة للعملة الجديدة. يجب حفظ نسخة احتياطية قبل التحويل';

  @override
  String get saveBackupConvert => 'حفظ نسخة وتحويل';

  @override
  String get convertAllYourData => 'تحويل جميع بياناتك؟';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      'ستتغير المعاملات والميزانيات. للتراجع لاحقًا استعد النسخة الاحتياطية الإلزامية';

  @override
  String get currencyConvertedBackupSaved =>
      'حُوّلت العملة وحُفظت النسخة الاحتياطية';

  @override
  String get backupCancelledNothingWasChanged =>
      'أُلغي النسخ الاحتياطي. لم يتغير شيء';

  @override
  String get premiumCategoriesShortTitle => 'فئات غير محدودة';

  @override
  String get analyticsPremiumTitle => 'تحكم أكبر';

  @override
  String get analyticsPremiumTitleAccent => 'في أموالك';

  @override
  String get analyticsPremiumDescription =>
      'يتيح Premium تقارير مفصّلة وخطط إنفاق شهرية:';

  @override
  String get analyticsComparisonTitle => 'مقارنة الفترات';

  @override
  String get analyticsComparisonDescription =>
      'تابع تغير الدخل والمصروفات حسب الشهر والسنة والفئة';

  @override
  String get analyticsTrendsTitle => 'الاتجاهات السنوية';

  @override
  String get analyticsTrendsDescription =>
      'اعرف أكثر الشهور إنفاقًا في رسم واحد';

  @override
  String get savedBudgets => 'الميزانيات المحفوظة';

  @override
  String get savedBudgetsReadOnly =>
      'ميزانياتك محفوظة. يتطلب إنشاؤها وتعديلها Premium';

  @override
  String get thisPeriodIsStillInProgress => 'هذه الفترة لم تنتهِ بعد';

  @override
  String get aBiggerPicture => 'صورة أشمل';

  @override
  String get compareMonthsAndYearsSpotChangesBy =>
      'قارن الشهور والسنوات وتغير الفئات واتجاهاتك السنوية';

  @override
  String get yearAtAGlance => 'عامك في لمحة';

  @override
  String get categoryBudgets => 'ميزانيات الفئات';

  @override
  String get addBudgetShort => 'إضافة';

  @override
  String get addBudget => 'إضافة ميزانية';

  @override
  String get previousMonth => 'الشهر السابق';

  @override
  String get nextMonth => 'الشهر التالي';

  @override
  String get spendWithAPlan => 'أنفق وفق خطة';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS =>
      'ضع حدودًا شهرية للفئات واعرف المتبقي قبل الشراء التالي';

  @override
  String get aPlanStartsHere => 'تبدأ الخطة هنا';

  @override
  String get chooseACategoryAndAMonthlySpending =>
      'اختر فئة وحدًا شهريًا للإنفاق';

  @override
  String get createBudget => 'إنشاء ميزانية';

  @override
  String get previousMonthCopiedExistingLimitsWereKept =>
      'نُسخ الشهر السابق مع الاحتفاظ بالحدود الحالية';

  @override
  String get copyPreviousMonth => 'نسخ الشهر السابق';

  @override
  String get illustrationYourReportsUnlockWithPremium =>
      'رسم توضيحي · افتح التقارير مع Premium';

  @override
  String get explorePremium => 'فتح Premium';

  @override
  String get comparedWithThePreviousPeriod => 'مقارنة الفترات';

  @override
  String get byCategory => 'حسب الفئة';

  @override
  String get analyticsNoPreviousExpenses => 'لا مصروفات في الفترة السابقة';

  @override
  String get analyticsNoPreviousIncome => 'لا دخل في الفترة السابقة';

  @override
  String analyticsAmountIncreased(String amount) {
    return 'زيادة بمقدار $amount';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return 'نقص بمقدار $amount';
  }

  @override
  String get analyticsAmountUnchanged => 'بلا تغيير';

  @override
  String get noPreviousAmount => 'لا مبلغ سابق';

  @override
  String overBudgetBy(String value1) {
    return 'تجاوز الميزانية بمقدار $value1';
  }

  @override
  String left(String value1) {
    return 'المتبقي $value1';
  }

  @override
  String get monthlyBudget => 'الميزانية الشهرية';

  @override
  String get category => 'الفئة';

  @override
  String get spendingLimit => 'حد الإنفاق';

  @override
  String get saveBudget => 'حفظ الميزانية';

  @override
  String get budgetActions => 'إجراءات الميزانية';

  @override
  String get deleteBudget => 'حذف الميزانية';

  @override
  String get overview => 'نظرة عامة';

  @override
  String get transactions => 'المعاملات';

  @override
  String get insights => 'التحليلات';

  @override
  String get settings => 'الإعدادات';

  @override
  String get storedOnYourDevice => 'محفوظ على جهازك';

  @override
  String get makeRoomForWhatMatters => 'مساحة لما يهمك';

  @override
  String get everyLittleDetailInOnePlace => 'كل التفاصيل في مكان واحد';

  @override
  String get understandYourMoneyALittleBetter => 'افهم أموالك بشكل أفضل';

  @override
  String get yourMoneyYourPreferences => 'أموالك. تفضيلاتك';

  @override
  String get recentTransactions => 'أحدث المعاملات';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get aFreshStart => 'بداية جديدة';

  @override
  String get addYourFirstExpenseOrIncomeTo =>
      'أضف أول مصروف أو دخل لتشاهد أموالك بلمحة';

  @override
  String get addTransaction => 'إضافة معاملة';

  @override
  String get addExpense => 'إضافة مصروف';

  @override
  String get history => 'السجل';

  @override
  String get searchNotes => 'البحث في الملاحظات';

  @override
  String get all => 'الكل';

  @override
  String get allCategories => 'جميع الفئات';

  @override
  String get applyFilters => 'تطبيق';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حُددت $count فئة',
      many: 'حُددت $count فئة',
      few: 'حُددت $count فئات',
      two: 'حُددت فئتان',
      one: 'حُددت فئة واحدة',
      zero: 'لم تُحدد أي فئة',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => 'مسح الفئات';

  @override
  String get nothingHereYet => 'لا شيء هنا بعد';

  @override
  String get tryAnotherPeriodOrFilterOrAdd =>
      'جرّب فترة أو مرشحًا آخر أو أضف معاملة';

  @override
  String get month => 'شهر';

  @override
  String get year => 'سنة';

  @override
  String get previousPeriod => 'الفترة السابقة';

  @override
  String get chooseAYear => 'اختر سنة';

  @override
  String get nextPeriod => 'الفترة التالية';

  @override
  String get currentPeriod => 'الفترة الحالية';

  @override
  String get remainingThisPeriod => 'المتبقي في هذه الفترة';

  @override
  String get whereItAllGoes => 'أين تذهب أموالك';

  @override
  String get totalSpent => 'إجمالي الإنفاق';

  @override
  String categories2(String value1) {
    return 'عدد الفئات: $value1';
  }

  @override
  String get yourFirstExpenseWillBringThisChart =>
      'سيُظهر أول مصروف بيانات هذا الرسم';

  @override
  String get newTransaction => 'معاملة جديدة';

  @override
  String get editTransaction => 'تعديل المعاملة';

  @override
  String get amount => 'المبلغ';

  @override
  String get category2 => 'الفئة';

  @override
  String get date => 'التاريخ';

  @override
  String get noteOptional => 'ملاحظة (اختياري)';

  @override
  String get saveTransaction => 'حفظ المعاملة';

  @override
  String get deleteTransaction => 'حذف المعاملة';

  @override
  String get deleteAction => 'حذف';

  @override
  String get deleteTransactionConfirmation =>
      'ستُحذف المعاملة من السجل وتُحسب إجماليات الفترة من جديد';

  @override
  String get chooseACategory => 'اختر فئة';

  @override
  String get transactionDeleted => 'حُذفت المعاملة';

  @override
  String get undo => 'تراجع';

  @override
  String get close => 'إغلاق';

  @override
  String get makeSpaceForEveryPartOfYour => 'مساحة لكل جوانب حياتك';

  @override
  String get seeHowYourHabitsChangeOverTime => 'شاهد تغير عاداتك مع الوقت';

  @override
  String get giveEveryCategoryALittleDirection => 'وجّه إنفاقك في كل فئة';

  @override
  String get moreClarityMorePossibilities => 'وضوح أكبر. إمكانات أكثر';

  @override
  String get unlimitedCustomCategories => 'فئات مخصصة غير محدودة';

  @override
  String get periodComparisonsYearlyTrends =>
      'مقارنات الفترات والاتجاهات السنوية';

  @override
  String get monthlyCategoryBudgets => 'ميزانيات شهرية للفئات';

  @override
  String get yearly => 'سنوي';

  @override
  String get monthly => 'شهري';

  @override
  String get demo => 'تجريبي';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      'الوضع التجريبي · بلا رسوم\nمشتريات المتجر غير متصلة. تظهر الأسعار بعد إعداد المتجر';

  @override
  String get demoOnlyNoPaymentWasMadeAnd =>
      'عرض تجريبي فقط. لم يُدفع أي مبلغ ولم يُفعّل اشتراك';

  @override
  String get previewSubscription => 'معاينة الاشتراك';

  @override
  String get demoModeStoreRestorationIsNotConnected =>
      'الوضع التجريبي: استعادة المشتريات غير متصلة';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      'بلا فترة تجريبية. تتاح إدارة الاشتراك الفعلي بعد ربط مدفوعات المتجر';

  @override
  String get yourCurrency => 'عملتك';

  @override
  String get letSGetStarted => 'لنبدأ';

  @override
  String get noRegistrationRequired => 'لا حاجة للتسجيل';

  @override
  String get appName => 'Senfy';

  @override
  String get continueFree => 'المتابعة مجانًا';

  @override
  String get categoryRequired => 'اختر فئة';

  @override
  String get errorAmount => 'أدخل مبلغًا';

  @override
  String get errorPrecision =>
      'استخدم عدد المنازل العشرية التي تدعمها هذه العملة';

  @override
  String get errorRate => 'أدخل سعر صرف موجبًا (حتى 12 منزلة عشرية)';

  @override
  String get errorBackup => 'النسخة الاحتياطية تالفة أو بتنسيق غير مدعوم';

  @override
  String get errorStaleConversion => 'تغيرت البيانات. أعد معاينة التحويل';

  @override
  String get errorConversion =>
      'تحقق من البيانات. يجب أن تبقى المبالغ المحوّلة موجبة وضمن النطاق المسموح';

  @override
  String get errorBudgetExists => 'توجد ميزانية لهذه الفئة في الشهر المحدد';

  @override
  String get errorBudgetChanged =>
      'تغيرت الميزانية — افتحها مجددًا وحاول مرة أخرى';

  @override
  String get errorGeneric =>
      'تعذر إكمال الإجراء. بياناتك المحفوظة آمنة. حاول مجددًا';

  @override
  String get errorUndo =>
      'لا يمكن التراجع بعد تغيير العملة. استعد نسخة احتياطية عند الحاجة';

  @override
  String get uiKit => 'مجموعة الواجهة';

  @override
  String get uiKitDescription => 'مكونات مشتركة ورموز التصميم';

  @override
  String get primaryAction => 'الإجراء الأساسي';

  @override
  String get secondaryAction => 'الإجراء الثانوي';

  @override
  String get inputExample => 'مثال إدخال';

  @override
  String get loadingData => 'جارٍ فتح سجلّك…';

  @override
  String get noActiveCategories => 'استعد فئة من الإعدادات لإضافة معاملة';

  @override
  String iconColor(int number) {
    return 'اللون $number';
  }

  @override
  String get demoPurchaseResult =>
      'عرض تجريبي فقط. لم يُدفع أي مبلغ ولم يُفعّل اشتراك';

  @override
  String get demoRestoreResult => 'الوضع التجريبي: استعادة المشتريات غير متصلة';

  @override
  String get backupSavedResult => 'حُفظت النسخة الاحتياطية';

  @override
  String get backupCancelledResult => 'أُلغي الحفظ';

  @override
  String get backupRestoredResult => 'استُعيدت النسخة الاحتياطية';

  @override
  String get conversionSavedResult => 'حُوّلت العملة وحُفظت النسخة الاحتياطية';

  @override
  String get conversionCancelledResult => 'أُلغي النسخ الاحتياطي. لم يتغير شيء';

  @override
  String get copiedBudgetsTitle => 'نُسخت الميزانيات';

  @override
  String get copiedBudgetsDescription => 'حُفظت الحدود الحالية';

  @override
  String get copiedBudgetsResult =>
      'نُسخ الشهر السابق مع الاحتفاظ بالحدود الحالية';

  @override
  String get categoryExpenseGroceries => 'البقالة';

  @override
  String get categoryExpenseCafe => 'المقاهي والمطاعم';

  @override
  String get categoryExpenseTransport => 'المواصلات';

  @override
  String get categoryExpenseHome => 'المنزل والفواتير';

  @override
  String get categoryExpenseShopping => 'التسوق';

  @override
  String get categoryExpenseHealth => 'الصحة';

  @override
  String get categoryExpenseFun => 'الترفيه';

  @override
  String get categoryExpenseEducation => 'التعليم';

  @override
  String get categoryExpenseTravel => 'السفر';

  @override
  String get categoryExpenseOther => 'أخرى';

  @override
  String get categoryIncomeSalary => 'الراتب';

  @override
  String get categoryIncomeFreelance => 'العمل الحر';

  @override
  String get categoryIncomeGift => 'الهدايا';

  @override
  String get categoryIncomeInvestments => 'الاستثمارات';

  @override
  String get categoryIncomeOther => 'دخل آخر';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فئة',
      many: '$count فئة',
      few: '$count فئات',
      two: 'فئتان',
      one: 'فئة واحدة',
      zero: 'لا فئات',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => 'متابعة';

  @override
  String get senfyPremium => 'Senfy Premium';

  @override
  String get couldNotOpenYourData => 'تعذر فتح بياناتك';

  @override
  String get yourDatabaseHasNotBeenResetRetry =>
      'لم تُعد ضبط قاعدة البيانات. حاول فتحها مجددًا';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return 'الميزانية · $category';
  }

  @override
  String get searchCategories => 'البحث عن فئات';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String get noMatchingCategories => 'لا فئات مطابقة';

  @override
  String get tryAnotherCategoryQuery => 'جرّب اسمًا آخر أو امسح البحث';

  @override
  String get resetFilters => 'إعادة ضبط';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة',
      many: '$count معاملة',
      few: '$count معاملات',
      two: 'معاملتان',
      one: 'معاملة واحدة',
      zero: 'لا معاملات',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode => 'وضع الاختبار · بلا رسوم فعلية';

  @override
  String get subscriptionUnknown => 'حالة الاشتراك غير متاحة';

  @override
  String get subscriptionNetwork =>
      'تعذر الاتصال بخدمة الاشتراك — تحقق من اتصالك وحاول مجددًا';

  @override
  String get subscriptionConfiguration => 'المشتريات غير مهيأة في هذه النسخة';

  @override
  String get subscriptionUnavailable => 'خطط الاشتراك غير متاحة — حاول لاحقًا';

  @override
  String get subscriptionNotAllowed =>
      'تعذر على المتجر إكمال الشراء — تحقق من حسابك وإعدادات الدفع';

  @override
  String get subscriptionUnsupported =>
      'الاشتراكات متاحة في تطبيقي iOS وAndroid';

  @override
  String get subscriptionBusy => 'يوجد إجراء اشتراك قيد التنفيذ';

  @override
  String get subscriptionError => 'تعذر إكمال إجراء الاشتراك — حاول مجددًا';

  @override
  String get subscriptionPurchased => 'فُعّل وصول Premium';

  @override
  String get subscriptionPurchaseThankYou =>
      'شكرًا لاشتراكك!\nيمكنك التواصل مع الدعم دائمًا لإرسال ملاحظاتك عن التطبيق أو أفكار التحسين';

  @override
  String get subscriptionRestored => 'استُعيد وصول Premium';

  @override
  String get subscriptionNothingToRestore => 'لم يُعثر على شراء Premium نشط';

  @override
  String get subscriptionPending =>
      'الدفع بانتظار الموافقة — سيُفعّل Premium بعد التأكيد';

  @override
  String get subscriptionEntitlementMissing =>
      'اكتمل الشراء لكن Premium غير متاح — جرّب استعادة المشتريات';

  @override
  String get subscriptionRestoreDescription =>
      'استعد الوصول من مشترياتك السابقة';

  @override
  String subscriptionRenewsOn(String date) {
    return 'يتجدد في $date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return 'الوصول حتى $date';
  }

  @override
  String get weekly => 'أسبوعي';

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
  String get historyFiltersTitle => 'المرشحات';

  @override
  String get currentLanguage => 'اللغة الحالية';

  @override
  String get searchLanguages => 'البحث عن لغات';

  @override
  String get noMatchingLanguages => 'لم يُعثر على لغات';

  @override
  String get tryAnotherLanguageQuery => 'جرّب اسمًا أو رمز لغة آخر';

  @override
  String get chooseAMonth => 'اختر شهرًا';

  @override
  String get pickerDone => 'تم';

  @override
  String undoSecondsRemaining(int seconds) {
    return 'التراجع متاح لمدة $seconds ث';
  }

  @override
  String get currentMonth => 'هذا الشهر';

  @override
  String get currentYear => 'هذا العام';

  @override
  String get returnToCurrentMonth => 'العودة إلى هذا الشهر';

  @override
  String get returnToCurrentYear => 'العودة إلى هذا العام';

  @override
  String get searchCurrencies => 'رمز العملة أو علامتها';

  @override
  String get noMatchingCurrencies => 'لم يُعثر على عملات';

  @override
  String get tryAnotherCurrencyQuery => 'جرّب رمزًا أو علامة عملة أخرى';

  @override
  String get premiumAdFreeTitle => 'بلا إعلانات';

  @override
  String get premiumAdFreeDescription =>
      'يزيل Premium الإعلانات من التطبيق بالكامل';

  @override
  String get addTransactionDiscoveryMessage => 'مصروف أم دخل؟ سجّله ببضع نقرات';

  @override
  String get onboardingQuickStartTitle => 'أول معاملة في 3 خطوات';

  @override
  String onboardingStartStep(String buttonLabel) {
    return 'اضغط على «$buttonLabel» أدناه';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return 'في شاشة «$overviewLabel» اضغط على + في أسفل المنتصف';
  }

  @override
  String get onboardingSaveStep => 'أدخل المبلغ واختر الفئة واحفظ المعاملة';

  @override
  String get discoveryOverviewMessage => 'اعرف المتبقي وأين تذهب أموالك';

  @override
  String get discoveryHistoryMessage =>
      'كل المعاملات بين يديك، مع البحث والمرشحات';

  @override
  String get discoveryAnalyticsMessage =>
      'تابع الإنفاق وخطّط الميزانيات مع Premium';

  @override
  String get discoverySettingsMessage => 'خصّص Senfy واحتفظ بنسخة من بياناتك';

  @override
  String get discoveryNext => 'التالي';

  @override
  String get discoveryBack => 'السابق';

  @override
  String get discoverySkip => 'تخطي';

  @override
  String get discoveryDone => 'تم';

  @override
  String discoveryStepProgress(int current, int total) {
    return '$current من $total';
  }

  @override
  String categoryFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فئة',
      many: '$count فئة',
      few: '$count فئات',
      two: 'فئتان',
      one: 'فئة واحدة',
      zero: 'لا فئات',
    );
    return '$_temp0';
  }

  @override
  String get categoryArchiveTitle => 'أرشيف الفئات';

  @override
  String categoryArchiveCount(int count) {
    return 'الأرشيف ($count)';
  }

  @override
  String get categoryArchiveDescription =>
      'تُخفى هذه الفئات عند إضافة المعاملات لكنها تبقى في السجل والتقارير';

  @override
  String get categoryArchiveEmpty => 'لا فئات مؤرشفة بعد';

  @override
  String get categoryArchiveEmptyDescription =>
      'ستظهر فئات هذا النوع هنا بعد أرشفتها';

  @override
  String get categoryListEmptyDescription =>
      'استخدم + لإضافة فئة أو استعد فئة من الأرشيف';

  @override
  String get categoryArchivedResult => 'نُقلت الفئة إلى الأرشيف';

  @override
  String get categoryRestoredResult => 'استُعيدت الفئة إلى القائمة';

  @override
  String get premiumUnlimitedCategoriesTitle => 'فئات مخصصة غير محدودة';

  @override
  String get premiumUnlimitedCategoriesDescription =>
      'أنشئ ما تحتاجه من فئات المصروفات والدخل';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'حتى $limit فئة مخصصة',
      many: 'حتى $limit فئة مخصصة',
      few: 'حتى $limit فئات مخصصة',
      two: 'حتى فئتين مخصصتين',
      one: 'حتى فئة مخصصة واحدة',
      zero: 'بلا فئات مخصصة',
    );
    return '$_temp0';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return 'المستخدم: $used من $limit';
  }

  @override
  String get customCategoryLimitDescription =>
      'النسخة الأساسية: حد مشترك للمصروفات والدخل؛ لا تُحسب الفئات المؤرشفة';

  @override
  String get expenseAdded => 'أُضيف المصروف';

  @override
  String get incomeAdded => 'أُضيف الدخل';

  @override
  String get keepTransaction => 'إبقاء';

  @override
  String get categoryAdded => 'أُضيفت الفئة';

  @override
  String get transactionUpdated => 'حُدّثت المعاملة';

  @override
  String get transactionNoteLabel => 'ملاحظة';

  @override
  String get optionalFieldHint => 'اختياري';

  @override
  String get deleteAmountDigit => 'حذف آخر حرف';

  @override
  String get clearAmount => 'اضغط مطولًا لمسح المبلغ';

  @override
  String transactionDateToday(String date) {
    return 'اليوم، $date';
  }

  @override
  String get noAvailableCategories => 'لا فئات متاحة';

  @override
  String get manageCategoriesHint =>
      'أضف فئة أو استعدها من الأرشيف في الإعدادات';

  @override
  String get saveNote => 'حفظ الملاحظة';

  @override
  String get welcomeHeadline => 'اعرف أين\nتذهب أموالك';

  @override
  String get welcomeDescription => 'الدخل والإنفاق والرصيد في مكان واحد';

  @override
  String get welcomePrivacy => 'تُحفظ سجلاتك على جهازك';

  @override
  String get addTransactionNote => 'إضافة ملاحظة';

  @override
  String get transactionActions => 'إجراءات المعاملة';

  @override
  String get adsPrivacySubtitle => 'الخصوصية';

  @override
  String get adsPrivacyTitle => 'تفضيلات الإعلانات';

  @override
  String get adsPrivacyUnavailable => 'تعذر فتح تفضيلات الإعلانات. حاول لاحقًا';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get termsOfUse => 'شروط الاستخدام';

  @override
  String get legalSectionTitle => 'معلومات قانونية';

  @override
  String get legalDocumentPendingTitle => 'المستند قيد الإعداد';

  @override
  String get legalDocumentPendingBody =>
      'سيتاح المستند العام هنا قبل الإصدار. هذا نص مؤقت لاختبار الواجهة';

  @override
  String get subscriptionBillingDisclosure =>
      'يتجدد الاشتراك تلقائيًا حتى إلغائه من إعدادات المتجر. حذف التطبيق لا يلغي الاشتراك';

  @override
  String get adsSectionTitle => 'الإعلانات';

  @override
  String get adsPrivacyNotRequired =>
      'لا يطلب Google حاليًا نموذج خيارات الخصوصية لهذا الجهاز';

  @override
  String get externalLinkUnavailable => 'تعذر فتح الرابط. حاول لاحقًا';

  @override
  String get currentSubscriptionPlan => 'الخطة الحالية';

  @override
  String get upgradeToPremium => 'الترقية إلى Premium';

  @override
  String get contactSupport => 'التواصل مع الدعم';

  @override
  String get cancelSubscription => 'إلغاء الاشتراك';

  @override
  String get aboutApp => 'عن التطبيق';

  @override
  String get additionalSettings => 'إضافي';

  @override
  String get supportMessageIntro => 'أخبرنا بما حدث أو بما يمكننا تحسينه';

  @override
  String get supportMessageHint => 'رسالتك';

  @override
  String get supportReplyHint => 'سنستخدم هذا البريد للرد على رسالتك';

  @override
  String get supportMessageSend => 'إرسال الرسالة';

  @override
  String get supportMessageSending => 'جارٍ الإرسال…';

  @override
  String get supportMessageAccepted => 'أُرسلت الرسالة';

  @override
  String get supportMessageInvalid => 'أدخل رسالة لا تتجاوز 2000 حرف';

  @override
  String get supportConnectionFailed => 'تعذر الاتصال';

  @override
  String get supportConnectionHint => 'تحقق من اتصال الإنترنت';

  @override
  String get supportConnectionRetry => 'حاول مجددًا';

  @override
  String get supportConnectionChecking => 'جارٍ الاتصال…';

  @override
  String get supportMessageNetwork =>
      'تعذر تأكيد الإرسال. النص محفوظ — حاول مجددًا';

  @override
  String get supportMessageRateLimited => 'طلبات كثيرة جدًا. حاول بعد قليل';

  @override
  String get supportMessageUnavailable =>
      'الدعم غير متاح حاليًا. النص محفوظ — حاول لاحقًا';

  @override
  String get supportEmailLabel => 'البريد الإلكتروني للرد';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => 'أدخل عنوان بريد إلكتروني صالحًا';

  @override
  String get supportCooldownHint => 'يمكنك إرسال رسالة واحدة كل 10 دقائق';

  @override
  String supportCooldownUntil(String time) {
    return 'يمكنك إرسال رسالة أخرى عند $time';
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
  String get reviewAccessCode => 'رمز الوصول';

  @override
  String get reviewAccessActivate => 'تفعيل';

  @override
  String get reviewAccessCheck => 'التحقق من الوصول';

  @override
  String get reviewAccessDisconnect => 'إيقاف الوصول';

  @override
  String get reviewAccessMissing =>
      'لم يُمنح الوصول إلى Premium بعد — تحقق مرة أخرى لاحقًا';

  @override
  String get reviewAccessGranted => 'تم تفعيل الوصول إلى Premium';

  @override
  String get reviewAccessDisconnected => 'تم إيقاف الوصول';

  @override
  String get reviewAccessInvalidCode => 'أدخل رمز وصول صالحًا';

  @override
  String get reviewAccessUnavailable => 'رموز الوصول غير متاحة حاليًا';

  @override
  String get reviewAccessAlreadyPremium =>
      'Premium مفعّل بالفعل — لا حاجة إلى رمز وصول';

  @override
  String get companionHome => 'المنزل';

  @override
  String get companionIntroTitle => 'صديق صغير لأموالك';

  @override
  String get companionIntroDescription =>
      'تابع أموالك وابنِ عادات لطيفة وجهّز منزلًا مريحًا لرفيقك';

  @override
  String get companionProfile => 'تعرّف على رفيقك';

  @override
  String get companionNameHint => 'اختر اسمًا من 1 إلى 24 حرفًا';

  @override
  String get companionPet => 'دلّل رفيقك';

  @override
  String get companionRoom => 'غرفتك';

  @override
  String get companionDecorate => 'تزيين';

  @override
  String get companionPlan => 'خطة الإنفاق الشهرية';

  @override
  String get companionPlanDescription =>
      'حدّد سقفًا إجماليًا للإنفاق هذا الشهر';

  @override
  String get companionRemaining => 'المتبقي في الخطة';

  @override
  String get companionBudgetBasis =>
      'المصروفات المسجلة حتى اليوم · توقّع يتجاوز 110% من الحد يشير إلى وتيرة أسرع';

  @override
  String get companionTasks => 'المهام';

  @override
  String get companionDaily => 'مراجعة اليوم';

  @override
  String get companionDailyDescription => 'راجع سجلات اليوم وأكّد تسجيل كل شيء';

  @override
  String get companionNoActivity => 'لا معاملات اليوم';

  @override
  String get companionRecorded => 'تم تسجيل كل شيء';

  @override
  String get companionWeekly => 'المراجعة الأسبوعية';

  @override
  String get companionWeeklyDescription =>
      'راجع دخل الأسبوع الماضي ومصروفاته وأكبر فئة إنفاق';

  @override
  String get companionFirstPlan => 'ضع خطتك الأولى';

  @override
  String get companionFirstPlanDescription =>
      'يمنحك أول حد شهري نقطة رعاية واحدة';

  @override
  String get companionRewardDescription =>
      'سجّل أموالك واعتنِ بحيوانك وأكمل المهام لكسب القلوب وفتح أغراض للمنزل';

  @override
  String get companionCompleted => 'مكتمل';

  @override
  String get companionEquip => 'ضعه في الغرفة';

  @override
  String get companionPreview => 'معاينة';

  @override
  String get companionRemove => 'إزالة من الغرفة';

  @override
  String get companionBackup => 'نسخة الرفيق الاحتياطية';

  @override
  String get companionBackupDescription =>
      'الرفيق والغرفة والمكافآت والحد الشهري · تُحفظ السجلات المالية منفصلة';

  @override
  String get companionBackupConfirm =>
      'استبدال الرفيق والغرفة والمكافآت والحد بهذه النسخة؟ ستبقى السجلات المالية كما هي';

  @override
  String get companionWeekCategory => 'أكبر فئة إنفاق';

  @override
  String get companionProgressError =>
      'تعذّر تحميل الرفيق · أعد المحاولة أو استعد نسخته الاحتياطية';

  @override
  String companionCareMarks(int count) {
    return 'نقاط الرعاية: $count';
  }

  @override
  String companionUnlockAt(int count) {
    return 'نقاط الرعاية المطلوبة: $count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'قط',
      'dog': 'كلب',
      'other': 'قط',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': 'لنضع خطة ونجد إيقاعك معًا',
      'calm': 'مصروفاتك المسجلة ضمن الخطة',
      'concerned': 'الإنفاق أسرع من الخطة · لنراجعه معًا',
      'joyful': 'قليل من الرعاية وكثير من الفرح — أحسنت',
      'other': 'لنضع خطة ونجد إيقاعك معًا',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': 'سرير بسيط',
      'simpleRug': 'بساط بسيط',
      'ball': 'كرة',
      'stripedRug': 'بساط مخطط',
      'fern': 'سرخس',
      'wovenBed': 'سرير منسوج',
      'garland': 'زينة معلّقة',
      'plush': 'أرنب محشو',
      'starWallpaper': 'ورق جدران نجمي',
      'cloudBed': 'سرير سحابي',
      'moonLamp': 'مصباح قمري',
      'constellation': 'كوكبة',
      'bookStack': 'كومة كتب',
      'sunPillow': 'وسادة الشمس',
      'flowerVase': 'مزهرية أقحوان',
      'dreamMobile': 'زينة أحلام معلقة',
      'leafRug': 'سجادة ورقة',
      'patchworkBed': 'سرير مرقّع',
      'other': 'سرير بسيط',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return 'المستوى $level';
  }

  @override
  String get companionClaimReward => 'استلم المكافأة';

  @override
  String get companionNextRewards => 'المكافآت التالية';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'خرخرة!',
      'dog': 'هوهو! أهلًا',
      'other': 'خرخرة!',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription =>
      'سجّل أموالك واعتنِ بحيوانك وأكمل المهام لكسب القلوب وفتح أغراض للمنزل';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': 'مصروفات مسجلة: $target',
      'income': 'إيرادات مسجلة: $target',
      'recordDays': 'أيام بسجلات جديدة: $target',
      'dailyReviews': 'مراجعات مالية يومية: $target',
      'weeklyReviews': 'مراجعات أسبوعية: $target',
      'petDays': 'أيام ملاطفة حيوانك: $target',
      'decorationDays': 'أيام تزيين المنزل: $target',
      'backupDays': 'أيام حفظ التقدم: $target',
      'planMonths': 'أشهر بخطة: $target',
      'other': 'المهام: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'نموذج Spine';

  @override
  String get companionSpineHint =>
      'بومة Spine التجريبية: اسحب على المشهد لتلتفت، أو المسها لرؤية رد فعلها';

  @override
  String get companionAnimationPause => 'إيقاف الحركة مؤقتًا';

  @override
  String get companionAnimationResume => 'استئناف الحركة';
}
