// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get developmentAccessIsActive => 'גישת פיתוח פעילה';

  @override
  String get moreInsightIntoYourEveryday => 'יותר שליטה · ללא פרסומות';

  @override
  String get preferences => 'העדפות';

  @override
  String get language => 'שפה';

  @override
  String get appearance => 'מראה';

  @override
  String get light => 'בהיר';

  @override
  String get dark => 'כהה';

  @override
  String get system => 'מערכת';

  @override
  String get currency => 'מטבע';

  @override
  String get categories => 'קטגוריות';

  @override
  String get personalizeYourTracker => 'התאמה אישית של המעקב';

  @override
  String get yourData => 'הנתונים שלך';

  @override
  String get backupCopyLabel => 'גיבוי';

  @override
  String get backupRestoreLabel => 'שחזור';

  @override
  String get backupStorageWarning =>
      'לפני מחיקת האפליקציה יש להעביר את הגיבוי למקום אחר';

  @override
  String get backupStorageHelpTitle => 'איפה נשמר הגיבוי?';

  @override
  String get backupStorageIosTitle => 'ב-iOS';

  @override
  String get backupStorageIphoneLocation => 'קבצים ← ב-iPhone שלי ← Senfy';

  @override
  String get backupStorageAndroidTitle => 'ב-Android';

  @override
  String get backupStorageAndroidLocation => 'יש לבחור תיקייה בעת שמירת הגיבוי';

  @override
  String get backupStorageRemovalTitle => 'שמירה על הגיבוי';

  @override
  String get backupStorageRemovalHint =>
      'מחיקת Senfy מה-iPhone מוחקת גם את הגיבויים שבתיקיית האפליקציה\n\nלפני המחיקה יש לפתוח את ״קבצים״ ולהעביר את הגיבוי ל-iCloud Drive או לתיקייה מחוץ ל-Senfy';

  @override
  String settingsAppVersion(String version) {
    return 'גרסה $version';
  }

  @override
  String get saveBackup => 'שמירת עותק';

  @override
  String get keepACopyOutsideTheDatabase => 'שמירת עותק מחוץ למסד הנתונים';

  @override
  String get restoreBackup => 'שחזור נתונים';

  @override
  String get replaceDataFromASenfyFile => 'החלפת הנתונים מקובץ Senfy';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      'ב-iPhone הגיבויים נמצאים בקבצים ← ב-iPhone שלי ← Senfy. יש להעביר אותם לפני מחיקת האפליקציה. ב-Android בוחרים מקום בעת השמירה';

  @override
  String get subscription => 'מינוי';

  @override
  String get demoModeNoCharges => 'מצב הדגמה · ללא חיוב';

  @override
  String get restorePurchases => 'שחזור רכישות';

  @override
  String get availableAfterStoreSetup => 'זמין לאחר הגדרת החנות';

  @override
  String get demoModeRealPurchasesAreNotConnected =>
      'מצב הדגמה: רכישות אמיתיות אינן מחוברות';

  @override
  String get manageSubscription => 'ניהול מינוי';

  @override
  String get noActiveStoreSubscription => 'אין מינוי פעיל מהחנות';

  @override
  String get thereIsNoStoreSubscriptionToManage =>
      'במצב הדגמה אין מינוי מהחנות לניהול';

  @override
  String get developmentTools => 'כלי פיתוח';

  @override
  String get testPremiumAccess => 'בדיקת גישת Premium';

  @override
  String get developmentAccessNotice =>
      'מוצג רק בסביבת DEV. אינו מדמה רכישה אמיתית ואינו נכלל בגיבויים';

  @override
  String get free => 'חינם';

  @override
  String get premiumActive => 'Premium פעיל';

  @override
  String get premiumExpired => 'Premium הסתיים';

  @override
  String get madeForAMoreMindfulEverydayV1 => 'ליום-יום מודע יותר';

  @override
  String get backupSaved => 'הגיבוי נשמר';

  @override
  String get savingCancelled => 'השמירה בוטלה';

  @override
  String get replaceYourData => 'להחליף את הנתונים?';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      'כל התנועות, הקטגוריות, התקציבים וההגדרות יוחלפו';

  @override
  String get backupRestoreSaveHint =>
      'כדאי לשמור עותק של הנתונים הנוכחיים לשחזור בהמשך';

  @override
  String get cancel => 'ביטול';

  @override
  String get replaceWithoutSaving => 'החלפה ללא שמירה';

  @override
  String get saveAndRestore => 'שמירה ושחזור';

  @override
  String get backupRestored => 'הגיבוי שוחזר';

  @override
  String get newCategory => 'קטגוריה חדשה';

  @override
  String get expenses => 'הוצאות';

  @override
  String get income => 'הכנסות';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      'הגרסה החינמית כוללת 3 קטגוריות אישיות פעילות. קטגוריות בארכיון נשארות בדוחות';

  @override
  String get archived => 'בארכיון';

  @override
  String get builtIn => 'מובנה';

  @override
  String get custom => 'אישי';

  @override
  String get restoreCategory => 'שחזור קטגוריה';

  @override
  String get archiveCategory => 'העברה לארכיון';

  @override
  String get editCategory => 'עריכת קטגוריה';

  @override
  String get name => 'שם';

  @override
  String get expense => 'הוצאה';

  @override
  String get icon => 'סמל';

  @override
  String get color => 'צבע';

  @override
  String get color2 => 'צבע';

  @override
  String get enterACategoryName => 'יש להזין שם לקטגוריה';

  @override
  String get saveCategory => 'שמירת קטגוריה';

  @override
  String get changeCurrency => 'שינוי מטבע';

  @override
  String get oneCurrencyAClearPicture => 'מטבע אחד. תמונה ברורה';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      'כל התנועות והתקציבים יומרו לפי שער אחד שיוזן, ולא לפי שערים היסטוריים';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd =>
      'בחירת מטבע לתנועות ולדוחות';

  @override
  String get newCurrency => 'המטבע החדש';

  @override
  String get exchangeRate => 'שער חליפין';

  @override
  String get previewConversion => 'תצוגה מקדימה של ההמרה';

  @override
  String get saveCurrency => 'שמירת מטבע';

  @override
  String get beforeAfter => 'לפני ← אחרי';

  @override
  String transactionsBudgets(String value1, String value2) {
    return 'תנועות: $value1 · תקציבים: $value2';
  }

  @override
  String get budget => 'תקציב';

  @override
  String get eachAmountIsRoundedToTheNew =>
      'כל סכום יעוגל ליחידה הקטנה ביותר של המטבע החדש. חובה לשמור גיבוי לפני ההמרה';

  @override
  String get saveBackupConvert => 'שמירת גיבוי והמרה';

  @override
  String get convertAllYourData => 'להמיר את כל הנתונים?';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      'התנועות והתקציבים ישתנו. לביטול בהמשך יש לשחזר את גיבוי החובה';

  @override
  String get currencyConvertedBackupSaved => 'המטבע הומר והגיבוי נשמר';

  @override
  String get backupCancelledNothingWasChanged => 'הגיבוי בוטל. לא בוצע שינוי';

  @override
  String get premiumCategoriesShortTitle => 'קטגוריות ללא הגבלה';

  @override
  String get analyticsPremiumTitle => 'יותר שליטה';

  @override
  String get analyticsPremiumTitleAccent => 'בכסף שלך';

  @override
  String get analyticsPremiumDescription =>
      'Premium פותח דוחות מפורטים ותוכניות הוצאות חודשיות:';

  @override
  String get analyticsComparisonTitle => 'השוואת תקופות';

  @override
  String get analyticsComparisonDescription =>
      'מעקב אחר שינויים בהכנסות ובהוצאות לפי חודש, שנה וקטגוריה';

  @override
  String get analyticsTrendsTitle => 'מגמות שנתיות';

  @override
  String get analyticsTrendsDescription =>
      'החודשים עם ההוצאות הגבוהות ביותר בגרף אחד';

  @override
  String get savedBudgets => 'תקציבים שמורים';

  @override
  String get savedBudgetsReadOnly =>
      'התקציבים שלך נשמרו. יצירה ועריכה דורשות Premium';

  @override
  String get thisPeriodIsStillInProgress => 'התקופה הזו עדיין נמשכת';

  @override
  String get aBiggerPicture => 'תמונה רחבה יותר';

  @override
  String get compareMonthsAndYearsSpotChangesBy =>
      'השוואת חודשים ושנים, שינויים לפי קטגוריה ומגמות שנתיות';

  @override
  String get yearAtAGlance => 'השנה במבט אחד';

  @override
  String get categoryBudgets => 'תקציבים לפי קטגוריה';

  @override
  String get addBudgetShort => 'הוספה';

  @override
  String get addBudget => 'הוספת תקציב';

  @override
  String get previousMonth => 'החודש הקודם';

  @override
  String get nextMonth => 'החודש הבא';

  @override
  String get spendWithAPlan => 'הוצאות לפי תוכנית';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS =>
      'הגדרת מגבלות חודשיות לפי קטגוריה ובדיקת היתרה לפני הקנייה הבאה';

  @override
  String get aPlanStartsHere => 'התוכנית מתחילה כאן';

  @override
  String get chooseACategoryAndAMonthlySpending =>
      'בחירת קטגוריה ומגבלת הוצאות חודשית';

  @override
  String get createBudget => 'יצירת תקציב';

  @override
  String get previousMonthCopiedExistingLimitsWereKept =>
      'החודש הקודם הועתק. המגבלות הקיימות נשמרו';

  @override
  String get copyPreviousMonth => 'העתקת החודש הקודם';

  @override
  String get illustrationYourReportsUnlockWithPremium =>
      'איור · פתיחת הדוחות עם Premium';

  @override
  String get explorePremium => 'פתיחת Premium';

  @override
  String get comparedWithThePreviousPeriod => 'השוואת תקופות';

  @override
  String get byCategory => 'לפי קטגוריה';

  @override
  String get analyticsNoPreviousExpenses => 'אין הוצאות בתקופה הקודמת';

  @override
  String get analyticsNoPreviousIncome => 'אין הכנסות בתקופה הקודמת';

  @override
  String analyticsAmountIncreased(String amount) {
    return 'עלייה של $amount';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return 'ירידה של $amount';
  }

  @override
  String get analyticsAmountUnchanged => 'ללא שינוי';

  @override
  String get noPreviousAmount => 'אין סכום קודם';

  @override
  String overBudgetBy(String value1) {
    return 'חריגה מהתקציב של $value1';
  }

  @override
  String left(String value1) {
    return 'נותרו $value1';
  }

  @override
  String get monthlyBudget => 'תקציב חודשי';

  @override
  String get category => 'קטגוריה';

  @override
  String get spendingLimit => 'מגבלת הוצאות';

  @override
  String get saveBudget => 'שמירת תקציב';

  @override
  String get budgetActions => 'פעולות תקציב';

  @override
  String get deleteBudget => 'מחיקת תקציב';

  @override
  String get overview => 'סקירה';

  @override
  String get transactions => 'תנועות';

  @override
  String get insights => 'תובנות';

  @override
  String get settings => 'הגדרות';

  @override
  String get storedOnYourDevice => 'נשמר במכשיר שלך';

  @override
  String get makeRoomForWhatMatters => 'מקום למה שחשוב';

  @override
  String get everyLittleDetailInOnePlace => 'כל הפרטים במקום אחד';

  @override
  String get understandYourMoneyALittleBetter => 'להבין טוב יותר את הכסף שלך';

  @override
  String get yourMoneyYourPreferences => 'הכסף שלך. ההעדפות שלך';

  @override
  String get recentTransactions => 'תנועות אחרונות';

  @override
  String get seeAll => 'הצגת הכול';

  @override
  String get aFreshStart => 'התחלה חדשה';

  @override
  String get addYourFirstExpenseOrIncomeTo =>
      'הוספת הוצאה או הכנסה ראשונה תציג תמונה של הכסף שלך';

  @override
  String get addTransaction => 'הוספת תנועה';

  @override
  String get addExpense => 'הוספת הוצאה';

  @override
  String get history => 'היסטוריה';

  @override
  String get searchNotes => 'חיפוש בהערות';

  @override
  String get all => 'הכול';

  @override
  String get allCategories => 'כל הקטגוריות';

  @override
  String get applyFilters => 'החלה';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נבחרו $count קטגוריות',
      two: 'נבחרו שתי קטגוריות',
      one: 'נבחרה קטגוריה אחת',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => 'ניקוי קטגוריות';

  @override
  String get nothingHereYet => 'עדיין אין כאן נתונים';

  @override
  String get tryAnotherPeriodOrFilterOrAdd =>
      'אפשר לנסות תקופה או מסנן אחר, או להוסיף תנועה';

  @override
  String get month => 'חודש';

  @override
  String get year => 'שנה';

  @override
  String get previousPeriod => 'התקופה הקודמת';

  @override
  String get chooseAYear => 'בחירת שנה';

  @override
  String get nextPeriod => 'התקופה הבאה';

  @override
  String get currentPeriod => 'התקופה הנוכחית';

  @override
  String get remainingThisPeriod => 'נותר בתקופה הזו';

  @override
  String get whereItAllGoes => 'לאן הכסף הולך';

  @override
  String get totalSpent => 'סך ההוצאות';

  @override
  String categories2(String value1) {
    return 'מספר קטגוריות: $value1';
  }

  @override
  String get yourFirstExpenseWillBringThisChart =>
      'ההוצאה הראשונה תמלא את הגרף הזה';

  @override
  String get newTransaction => 'תנועה חדשה';

  @override
  String get editTransaction => 'עריכת תנועה';

  @override
  String get amount => 'סכום';

  @override
  String get category2 => 'קטגוריה';

  @override
  String get date => 'תאריך';

  @override
  String get noteOptional => 'הערה (רשות)';

  @override
  String get saveTransaction => 'שמירת תנועה';

  @override
  String get deleteTransaction => 'מחיקת תנועה';

  @override
  String get deleteAction => 'מחיקה';

  @override
  String get deleteTransactionConfirmation =>
      'התנועה תוסר מההיסטוריה והסכומים לתקופה יחושבו מחדש';

  @override
  String get chooseACategory => 'בחירת קטגוריה';

  @override
  String get transactionDeleted => 'התנועה נמחקה';

  @override
  String get undo => 'ביטול פעולה';

  @override
  String get close => 'סגירה';

  @override
  String get makeSpaceForEveryPartOfYour => 'מקום לכל חלק בחיים שלך';

  @override
  String get seeHowYourHabitsChangeOverTime => 'מעקב אחר השינוי בהרגלים שלך';

  @override
  String get giveEveryCategoryALittleDirection => 'כיוון ברור לכל קטגוריה';

  @override
  String get moreClarityMorePossibilities => 'יותר בהירות. יותר אפשרויות';

  @override
  String get unlimitedCustomCategories => 'קטגוריות אישיות ללא הגבלה';

  @override
  String get periodComparisonsYearlyTrends => 'השוואת תקופות ומגמות שנתיות';

  @override
  String get monthlyCategoryBudgets => 'תקציבים חודשיים לפי קטגוריה';

  @override
  String get yearly => 'שנתי';

  @override
  String get monthly => 'חודשי';

  @override
  String get demo => 'הדגמה';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      'מצב הדגמה · ללא חיוב\nרכישות מהחנות אינן מחוברות. המחירים יוצגו לאחר הגדרת החנות';

  @override
  String get demoOnlyNoPaymentWasMadeAnd =>
      'הדגמה בלבד. לא בוצע תשלום ולא הופעל מינוי';

  @override
  String get previewSubscription => 'תצוגה מקדימה של המינוי';

  @override
  String get demoModeStoreRestorationIsNotConnected =>
      'מצב הדגמה: שחזור רכישות אינו מחובר';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      'ללא תקופת ניסיון. ניהול מינוי אמיתי יתאפשר לאחר חיבור התשלומים';

  @override
  String get yourCurrency => 'המטבע שלך';

  @override
  String get letSGetStarted => 'מתחילים';

  @override
  String get noRegistrationRequired => 'ללא צורך בהרשמה';

  @override
  String get appName => 'Senfy';

  @override
  String get continueFree => 'המשך בחינם';

  @override
  String get categoryRequired => 'בחירת קטגוריה';

  @override
  String get errorAmount => 'יש להזין סכום';

  @override
  String get errorPrecision =>
      'יש להשתמש במספר הספרות העשרוניות שהמטבע תומך בו';

  @override
  String get errorRate => 'יש להזין שער חיובי (עד 12 ספרות עשרוניות)';

  @override
  String get errorBackup => 'הגיבוי פגום או בפורמט לא נתמך';

  @override
  String get errorStaleConversion =>
      'הנתונים השתנו. יש לבדוק שוב את תצוגת ההמרה';

  @override
  String get errorConversion =>
      'יש לבדוק את הנתונים. הסכומים לאחר ההמרה חייבים להיות חיוביים ובטווח המותר';

  @override
  String get errorBudgetExists => 'כבר קיים תקציב לקטגוריה הזו בחודש שנבחר';

  @override
  String get errorBudgetChanged => 'התקציב השתנה — יש לפתוח אותו ולנסות שוב';

  @override
  String get errorGeneric =>
      'לא ניתן להשלים את הפעולה. הנתונים השמורים בטוחים. אפשר לנסות שוב';

  @override
  String get errorUndo =>
      'אי אפשר לבטל לאחר שינוי מטבע. ניתן לשחזר גיבוי לפי הצורך';

  @override
  String get uiKit => 'ערכת ממשק';

  @override
  String get uiKitDescription => 'רכיבים משותפים ומשתני עיצוב';

  @override
  String get primaryAction => 'פעולה ראשית';

  @override
  String get secondaryAction => 'פעולה משנית';

  @override
  String get inputExample => 'דוגמת קלט';

  @override
  String get loadingData => 'פתיחת המעקב…';

  @override
  String get noActiveCategories => 'להוספת תנועה יש לשחזר קטגוריה בהגדרות';

  @override
  String iconColor(int number) {
    return 'צבע $number';
  }

  @override
  String get demoPurchaseResult => 'הדגמה בלבד. לא בוצע תשלום ולא הופעל מינוי';

  @override
  String get demoRestoreResult => 'מצב הדגמה: שחזור רכישות אינו מחובר';

  @override
  String get backupSavedResult => 'הגיבוי נשמר';

  @override
  String get backupCancelledResult => 'השמירה בוטלה';

  @override
  String get backupRestoredResult => 'הגיבוי שוחזר';

  @override
  String get conversionSavedResult => 'המטבע הומר והגיבוי נשמר';

  @override
  String get conversionCancelledResult => 'הגיבוי בוטל. לא בוצע שינוי';

  @override
  String get copiedBudgetsTitle => 'התקציבים הועתקו';

  @override
  String get copiedBudgetsDescription => 'המגבלות הקיימות נשמרו';

  @override
  String get copiedBudgetsResult => 'החודש הקודם הועתק. המגבלות הקיימות נשמרו';

  @override
  String get categoryExpenseGroceries => 'מצרכים';

  @override
  String get categoryExpenseCafe => 'בתי קפה ומסעדות';

  @override
  String get categoryExpenseTransport => 'תחבורה';

  @override
  String get categoryExpenseHome => 'בית וחשבונות';

  @override
  String get categoryExpenseShopping => 'קניות';

  @override
  String get categoryExpenseHealth => 'בריאות';

  @override
  String get categoryExpenseFun => 'בידור';

  @override
  String get categoryExpenseEducation => 'לימודים';

  @override
  String get categoryExpenseTravel => 'נסיעות';

  @override
  String get categoryExpenseOther => 'אחר';

  @override
  String get categoryIncomeSalary => 'משכורת';

  @override
  String get categoryIncomeFreelance => 'עבודה עצמאית';

  @override
  String get categoryIncomeGift => 'מתנות';

  @override
  String get categoryIncomeInvestments => 'השקעות';

  @override
  String get categoryIncomeOther => 'הכנסות אחרות';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קטגוריות',
      two: 'שתי קטגוריות',
      one: 'קטגוריה אחת',
      zero: 'אין קטגוריות',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => 'המשך';

  @override
  String get senfyPremium => 'Senfy Premium';

  @override
  String get couldNotOpenYourData => 'לא ניתן לפתוח את הנתונים';

  @override
  String get yourDatabaseHasNotBeenResetRetry =>
      'מסד הנתונים לא אופס. אפשר לנסות לפתוח אותו שוב';

  @override
  String get retry => 'ניסיון חוזר';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return 'תקציב · $category';
  }

  @override
  String get searchCategories => 'חיפוש קטגוריות';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => 'ניקוי חיפוש';

  @override
  String get noMatchingCategories => 'לא נמצאו קטגוריות מתאימות';

  @override
  String get tryAnotherCategoryQuery => 'אפשר לנסות שם אחר או לנקות את החיפוש';

  @override
  String get resetFilters => 'איפוס';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תנועות',
      two: 'שתי תנועות',
      one: 'תנועה אחת',
      zero: 'אין תנועות',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode => 'מצב בדיקה · ללא חיוב אמיתי';

  @override
  String get subscriptionUnknown => 'מצב המינוי אינו זמין';

  @override
  String get subscriptionNetwork =>
      'לא ניתן להתחבר לשירות המינויים — יש לבדוק את החיבור ולנסות שוב';

  @override
  String get subscriptionConfiguration => 'הרכישות לא הוגדרו לגרסה הזו';

  @override
  String get subscriptionUnavailable =>
      'מסלולי המינוי אינם זמינים — כדאי לנסות מאוחר יותר';

  @override
  String get subscriptionNotAllowed =>
      'החנות לא השלימה את הרכישה — יש לבדוק את החשבון והגדרות התשלום';

  @override
  String get subscriptionUnsupported =>
      'מינויים זמינים באפליקציות iOS ו-Android';

  @override
  String get subscriptionBusy => 'פעולת מינוי כבר מתבצעת';

  @override
  String get subscriptionError =>
      'לא ניתן להשלים את פעולת המינוי — אפשר לנסות שוב';

  @override
  String get subscriptionPurchased => 'גישת Premium הופעלה';

  @override
  String get subscriptionPurchaseThankYou =>
      'תודה על המינוי!\nתמיד אפשר לפנות לתמיכה עם משוב על האפליקציה או רעיונות לשיפור';

  @override
  String get subscriptionRestored => 'גישת Premium שוחזרה';

  @override
  String get subscriptionNothingToRestore => 'לא נמצאה רכישת Premium פעילה';

  @override
  String get subscriptionPending =>
      'התשלום ממתין לאישור — Premium יופעל לאחר האישור';

  @override
  String get subscriptionEntitlementMissing =>
      'הרכישה הושלמה, אך Premium אינו זמין — כדאי לנסות לשחזר רכישות';

  @override
  String get subscriptionRestoreDescription => 'שחזור הגישה מרכישות קודמות';

  @override
  String subscriptionRenewsOn(String date) {
    return 'חידוש בתאריך $date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return 'גישה עד $date';
  }

  @override
  String get weekly => 'שבועי';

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
  String get historyFiltersTitle => 'מסננים';

  @override
  String get currentLanguage => 'השפה הנוכחית';

  @override
  String get searchLanguages => 'חיפוש שפות';

  @override
  String get noMatchingLanguages => 'לא נמצאו שפות';

  @override
  String get tryAnotherLanguageQuery => 'אפשר לנסות שם או קוד שפה אחר';

  @override
  String get chooseAMonth => 'בחירת חודש';

  @override
  String get pickerDone => 'סיום';

  @override
  String undoSecondsRemaining(int seconds) {
    return 'ביטול הפעולה זמין לעוד $seconds שנ׳';
  }

  @override
  String get currentMonth => 'החודש';

  @override
  String get currentYear => 'השנה';

  @override
  String get returnToCurrentMonth => 'חזרה לחודש הנוכחי';

  @override
  String get returnToCurrentYear => 'חזרה לשנה הנוכחית';

  @override
  String get searchCurrencies => 'קוד מטבע או סמל';

  @override
  String get noMatchingCurrencies => 'לא נמצאו מטבעות';

  @override
  String get tryAnotherCurrencyQuery => 'אפשר לנסות קוד מטבע או סמל אחר';

  @override
  String get premiumAdFreeTitle => 'ללא פרסומות';

  @override
  String get premiumAdFreeDescription => 'Premium מסיר פרסומות מכל האפליקציה';

  @override
  String get addTransactionDiscoveryMessage =>
      'הוצאה או הכנסה? רושמים בכמה הקשות';

  @override
  String get onboardingQuickStartTitle => 'התנועה הראשונה שלך ב-3 צעדים';

  @override
  String onboardingStartStep(String buttonLabel) {
    return 'יש להקיש על ״$buttonLabel״ למטה';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return 'במסך ״$overviewLabel״ יש להקיש על + במרכז למטה';
  }

  @override
  String get onboardingSaveStep => 'הזנת סכום, בחירת קטגוריה ושמירת התנועה';

  @override
  String get discoveryOverviewMessage => 'לגלות מה נשאר ולאן הכסף הולך';

  @override
  String get discoveryHistoryMessage => 'כל התנועות בהישג יד, עם חיפוש ומסננים';

  @override
  String get discoveryAnalyticsMessage =>
      'מעקב הוצאות ותכנון תקציבים עם Premium';

  @override
  String get discoverySettingsMessage => 'התאמה אישית של Senfy וגיבוי הנתונים';

  @override
  String get discoveryNext => 'הבא';

  @override
  String get discoveryBack => 'הקודם';

  @override
  String get discoverySkip => 'דילוג';

  @override
  String get discoveryDone => 'סיום';

  @override
  String discoveryStepProgress(int current, int total) {
    return '$current מתוך $total';
  }

  @override
  String categoryFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קטגוריות',
      two: 'שתי קטגוריות',
      one: 'קטגוריה אחת',
    );
    return '$_temp0';
  }

  @override
  String get categoryArchiveTitle => 'ארכיון קטגוריות';

  @override
  String categoryArchiveCount(int count) {
    return 'ארכיון ($count)';
  }

  @override
  String get categoryArchiveDescription =>
      'הקטגוריות מוסתרות בהוספת תנועות, אך נשארות בהיסטוריה ובדוחות';

  @override
  String get categoryArchiveEmpty => 'עדיין אין קטגוריות בארכיון';

  @override
  String get categoryArchiveEmptyDescription =>
      'קטגוריות מהסוג הזה יופיעו כאן לאחר העברה לארכיון';

  @override
  String get categoryListEmptyDescription =>
      'אפשר להוסיף קטגוריה עם + או לשחזר מהארכיון';

  @override
  String get categoryArchivedResult => 'הקטגוריה הועברה לארכיון';

  @override
  String get categoryRestoredResult => 'הקטגוריה הוחזרה לרשימה';

  @override
  String get premiumUnlimitedCategoriesTitle => 'קטגוריות אישיות ללא הגבלה';

  @override
  String get premiumUnlimitedCategoriesDescription =>
      'יצירת קטגוריות הוצאה והכנסה ככל שצריך';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'עד $limit קטגוריות אישיות',
      two: 'עד שתי קטגוריות אישיות',
      one: 'עד קטגוריה אישית אחת',
    );
    return '$_temp0';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return 'בשימוש: $used מתוך $limit';
  }

  @override
  String get customCategoryLimitDescription =>
      'גרסה בסיסית: מגבלה משותפת להוצאות ולהכנסות; קטגוריות בארכיון אינן נספרות';

  @override
  String get expenseAdded => 'ההוצאה נוספה';

  @override
  String get incomeAdded => 'ההכנסה נוספה';

  @override
  String get keepTransaction => 'שמירה';

  @override
  String get categoryAdded => 'הקטגוריה נוספה';

  @override
  String get transactionUpdated => 'התנועה עודכנה';

  @override
  String get transactionNoteLabel => 'הערה';

  @override
  String get optionalFieldHint => 'רשות';

  @override
  String get deleteAmountDigit => 'מחיקת התו האחרון';

  @override
  String get clearAmount => 'לחיצה ארוכה לניקוי הסכום';

  @override
  String transactionDateToday(String date) {
    return 'היום, $date';
  }

  @override
  String get noAvailableCategories => 'אין קטגוריות זמינות';

  @override
  String get manageCategoriesHint =>
      'הוספת קטגוריה או שחזור שלה מהארכיון בהגדרות';

  @override
  String get saveNote => 'שמירת הערה';

  @override
  String get welcomeHeadline => 'לדעת לאן\nהכסף הולך';

  @override
  String get welcomeDescription => 'הכנסות, הוצאות ויתרה במקום אחד';

  @override
  String get welcomePrivacy => 'הרשומות שלך נשמרות במכשיר';

  @override
  String get addTransactionNote => 'הוספת הערה';

  @override
  String get transactionActions => 'פעולות תנועה';

  @override
  String get adsPrivacySubtitle => 'פרטיות';

  @override
  String get adsPrivacyTitle => 'העדפות פרסום';

  @override
  String get adsPrivacyUnavailable =>
      'לא ניתן לפתוח העדפות פרסום. כדאי לנסות מאוחר יותר';

  @override
  String get privacyPolicy => 'מדיניות פרטיות';

  @override
  String get termsOfUse => 'תנאי שימוש';

  @override
  String get legalSectionTitle => 'מידע משפטי';

  @override
  String get legalDocumentPendingTitle => 'המסמך בהכנה';

  @override
  String get legalDocumentPendingBody =>
      'המסמך הציבורי יופיע כאן לפני ההשקה. זהו טקסט זמני לבדיקת הממשק';

  @override
  String get subscriptionBillingDisclosure =>
      'המינוי מתחדש אוטומטית עד לביטול בהגדרות החנות. מחיקת האפליקציה אינה מבטלת את המינוי';

  @override
  String get adsSectionTitle => 'פרסום';

  @override
  String get adsPrivacyNotRequired =>
      'Google אינו דורש כרגע טופס אפשרויות פרטיות למכשיר הזה';

  @override
  String get externalLinkUnavailable =>
      'לא ניתן לפתוח את הקישור. כדאי לנסות מאוחר יותר';

  @override
  String get currentSubscriptionPlan => 'המסלול הנוכחי';

  @override
  String get upgradeToPremium => 'שדרוג ל-Premium';

  @override
  String get contactSupport => 'פנייה לתמיכה';

  @override
  String get cancelSubscription => 'ביטול מינוי';

  @override
  String get aboutApp => 'על האפליקציה';

  @override
  String get additionalSettings => 'נוסף';

  @override
  String get supportMessageIntro => 'ספרו לנו מה קרה או מה אפשר לשפר';

  @override
  String get supportMessageHint => 'ההודעה שלך';

  @override
  String get supportReplyHint => 'נשתמש בכתובת הזו כדי להשיב להודעה';

  @override
  String get supportMessageSend => 'שליחת הודעה';

  @override
  String get supportMessageSending => 'שליחה…';

  @override
  String get supportMessageAccepted => 'ההודעה נשלחה';

  @override
  String get supportMessageInvalid => 'יש להזין הודעה באורך של עד 2000 תווים';

  @override
  String get supportConnectionFailed => 'לא ניתן להתחבר';

  @override
  String get supportConnectionHint => 'יש לבדוק את החיבור לאינטרנט';

  @override
  String get supportConnectionRetry => 'ניסיון חוזר';

  @override
  String get supportConnectionChecking => 'התחברות…';

  @override
  String get supportMessageNetwork =>
      'לא התקבל אישור לשליחה. הטקסט נשמר — אפשר לנסות שוב';

  @override
  String get supportMessageRateLimited =>
      'יותר מדי בקשות. כדאי לנסות בעוד מעט זמן';

  @override
  String get supportMessageUnavailable =>
      'התמיכה אינה זמינה כרגע. הטקסט נשמר — כדאי לנסות מאוחר יותר';

  @override
  String get supportEmailLabel => 'דוא״ל לתשובה';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => 'יש להזין כתובת דוא״ל תקינה';

  @override
  String get supportCooldownHint => 'אפשר לשלוח הודעה אחת בכל 10 דקות';

  @override
  String supportCooldownUntil(String time) {
    return 'אפשר לשלוח הודעה נוספת בשעה $time';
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
  String get reviewAccessCode => 'קוד גישה';

  @override
  String get reviewAccessActivate => 'הפעלה';

  @override
  String get reviewAccessCheck => 'בדיקת גישה';

  @override
  String get reviewAccessDisconnect => 'ביטול גישת ההדגמה';

  @override
  String get reviewAccessMissing =>
      'הגישה ל-Premium עדיין לא הוענקה — נסו לבדוק שוב מאוחר יותר';

  @override
  String get reviewAccessGranted => 'הגישה ל-Premium הופעלה';

  @override
  String get reviewAccessDisconnected => 'הגישה בוטלה';

  @override
  String get reviewAccessInvalidCode => 'יש להזין קוד גישה תקף';

  @override
  String get reviewAccessUnavailable => 'קודי גישה אינם זמינים כרגע';

  @override
  String get reviewAccessAlreadyPremium =>
      'Premium כבר פעיל — אין צורך בקוד גישה';

  @override
  String get companionHome => 'בית';

  @override
  String get companionIntroTitle => 'חבר קטן לכספים שלך';

  @override
  String get companionIntroDescription =>
      'עקבו אחר הכסף, פתחו הרגלים טובים וצרו בית נעים לחבר שלכם';

  @override
  String get companionProfile => 'הכירו את החבר שלכם';

  @override
  String get companionNameHint => 'בחרו שם באורך 1–24 תווים';

  @override
  String get companionPet => 'לטפו את החבר';

  @override
  String get companionRoom => 'החדר שלכם';

  @override
  String get companionDecorate => 'עיצוב';

  @override
  String get companionPlan => 'תוכנית הוצאות חודשית';

  @override
  String get companionPlanDescription => 'הגדירו מגבלת הוצאות כוללת לחודש הזה';

  @override
  String get companionRemaining => 'נותר בתוכנית';

  @override
  String get companionBudgetBasis =>
      'הוצאות שנרשמו עד היום · תחזית מעל 110% מהמגבלה מסמנת קצב מהיר יותר';

  @override
  String get companionTasks => 'משימות';

  @override
  String get companionDaily => 'סיכום היום';

  @override
  String get companionDailyDescription =>
      'בדקו את הרישומים של היום ואשרו שהכול נרשם';

  @override
  String get companionNoActivity => 'אין עסקאות היום';

  @override
  String get companionRecorded => 'הכול נרשם';

  @override
  String get companionWeekly => 'הסיכום השבועי';

  @override
  String get companionWeeklyDescription =>
      'בדקו הכנסות, הוצאות והקטגוריה הגדולה של השבוע שעבר';

  @override
  String get companionFirstPlan => 'צרו תוכנית ראשונה';

  @override
  String get companionFirstPlanDescription =>
      'המגבלה החודשית הראשונה מעניקה נקודת אכפתיות אחת';

  @override
  String get companionRewardDescription =>
      'תעדו את הכספים, טפלו בחיית המחמד והשלימו משימות כדי לקבל לבבות ולפתוח פריטים לבית';

  @override
  String get companionCompleted => 'הושלם';

  @override
  String get companionEquip => 'הצבה בחדר';

  @override
  String get companionPreview => 'תצוגה מקדימה';

  @override
  String get companionRemove => 'הסרה מהחדר';

  @override
  String get companionBackup => 'גיבוי החבר';

  @override
  String get companionBackupDescription =>
      'חבר, חדר, פרסים ומגבלה חודשית · הרשומות הכספיות מגובות בנפרד';

  @override
  String get companionBackupConfirm =>
      'להחליף את החבר, החדר, הפרסים והמגבלה בעותק הזה? הרשומות הכספיות יישמרו';

  @override
  String get companionWeekCategory => 'קטגוריית ההוצאות הגדולה ביותר';

  @override
  String get companionProgressError =>
      'לא ניתן לטעון את החבר · נסו שוב או שחזרו גיבוי שלו';

  @override
  String companionCareMarks(int count) {
    return 'נקודות אכפתיות: $count';
  }

  @override
  String companionUnlockAt(int count) {
    return 'נקודות נדרשות: $count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'חתול',
      'dog': 'כלב',
      'other': 'חתול',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': 'נכין תוכנית ונמצא יחד את הקצב שלך',
      'calm': 'ההוצאות הרשומות שלך במסגרת התוכנית',
      'concerned': 'ההוצאות מתקדמות מהר מהתוכנית · נבדוק יחד',
      'joyful': 'קצת אכפתיות, קצת שמחה — כל הכבוד',
      'other': 'נכין תוכנית ונמצא יחד את הקצב שלך',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': 'מיטה פשוטה',
      'simpleRug': 'שטיח פשוט',
      'ball': 'כדור',
      'stripedRug': 'שטיח פסים',
      'fern': 'שרך',
      'wovenBed': 'מיטה קלועה',
      'garland': 'שרשרת דגלונים',
      'plush': 'ארנב בד',
      'starWallpaper': 'טפט כוכבים',
      'cloudBed': 'מיטת ענן',
      'moonLamp': 'מנורת ירח',
      'constellation': 'קבוצת כוכבים',
      'bookStack': 'ערימת ספרים',
      'sunPillow': 'כרית שמש',
      'flowerVase': 'אגרטל חינניות',
      'dreamMobile': 'מובייל חלומות',
      'leafRug': 'שטיח עלה',
      'patchworkBed': 'מיטת טלאים',
      'other': 'מיטה פשוטה',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return 'רמה $level';
  }

  @override
  String get companionClaimReward => 'קבלת פרס';

  @override
  String get companionNextRewards => 'הפרסים הבאים';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'מיאו!',
      'dog': 'הב! שלום',
      'other': 'מיאו!',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription =>
      'תעדו את הכספים, טפלו בחיית המחמד והשלימו משימות כדי לקבל לבבות ולפתוח פריטים לבית';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': 'הוצאות שנרשמו: $target',
      'income': 'הכנסות שנרשמו: $target',
      'recordDays': 'ימים עם רישומים חדשים: $target',
      'dailyReviews': 'בדיקות כספים יומיות: $target',
      'weeklyReviews': 'סקירות שבועיות: $target',
      'petDays': 'ימי ליטוף: $target',
      'decorationDays': 'ימי עיצוב הבית: $target',
      'backupDays': 'ימי שמירת התקדמות: $target',
      'planMonths': 'חודשים עם תוכנית: $target',
      'other': 'משימות: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'אב טיפוס Spine';

  @override
  String get companionSpineHint =>
      'ינשוף ההדגמה של Spine: גררו על הסצנה כדי שיסתובב, או הקישו כדי לראות את תגובתו';

  @override
  String get companionAnimationPause => 'השהיית הנפשה';

  @override
  String get companionAnimationResume => 'המשך הנפשה';
}
