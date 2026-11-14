// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get developmentAccessIsActive => 'Development access is active';

  @override
  String get moreInsightIntoYourEveryday => 'More control · No ads';

  @override
  String get preferences => 'Preferences';

  @override
  String get language => 'Language';

  @override
  String get appearance => 'Appearance';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get system => 'System';

  @override
  String get currency => 'Currency';

  @override
  String get categories => 'Categories';

  @override
  String get personalizeYourTracker => 'Personalize your tracker';

  @override
  String get yourData => 'Your data';

  @override
  String get backupCopyLabel => 'Backup';

  @override
  String get backupRestoreLabel => 'Restore';

  @override
  String get backupStorageWarning =>
      'Before deleting the app, move your backup to another location';

  @override
  String get backupStorageHelpTitle => 'Where is the backup stored?';

  @override
  String get backupStorageIosTitle => 'On iOS';

  @override
  String get backupStorageIphoneLocation => 'Files → On My iPhone → Senfy';

  @override
  String get backupStorageAndroidTitle => 'On Android';

  @override
  String get backupStorageAndroidLocation =>
      'Choose a folder when saving your backup';

  @override
  String get backupStorageRemovalTitle => 'Keep your backup safe';

  @override
  String get backupStorageRemovalHint =>
      'On iPhone, deleting Senfy also deletes backups in the app’s folder\n\nBefore deleting the app, open Files and move your backup to iCloud Drive or another folder outside Senfy';

  @override
  String settingsAppVersion(String version) {
    return 'Version $version';
  }

  @override
  String get saveBackup => 'Save a copy';

  @override
  String get keepACopyOutsideTheDatabase => 'Keep a copy outside the database';

  @override
  String get restoreBackup => 'Restore data';

  @override
  String get replaceDataFromASenfyFile => 'Replace data from a Senfy file';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      'On iPhone, saved backups are in Files → On My iPhone → Senfy. Copy them elsewhere before deleting the app. On Android, choose a destination when saving';

  @override
  String get subscription => 'Subscription';

  @override
  String get demoModeNoCharges => 'Demo mode · No charges';

  @override
  String get restorePurchases => 'Restore purchases';

  @override
  String get availableAfterStoreSetup => 'Available after store setup';

  @override
  String get demoModeRealPurchasesAreNotConnected =>
      'Demo mode: real purchases are not connected';

  @override
  String get manageSubscription => 'Manage subscription';

  @override
  String get noActiveStoreSubscription => 'No active store subscription';

  @override
  String get thereIsNoStoreSubscriptionToManage =>
      'There is no store subscription to manage in demo mode';

  @override
  String get developmentTools => 'Development tools';

  @override
  String get testPremiumAccess => 'Test Premium access';

  @override
  String get developmentAccessNotice =>
      'Only visible in the DEV environment. Does not simulate a real purchase and is not included in backups';

  @override
  String get free => 'Free';

  @override
  String get premiumActive => 'Premium active';

  @override
  String get premiumExpired => 'Premium expired';

  @override
  String get madeForAMoreMindfulEverydayV1 =>
      'Made for a more mindful everyday';

  @override
  String get backupSaved => 'Backup saved';

  @override
  String get savingCancelled => 'Saving cancelled';

  @override
  String get replaceYourData => 'Replace your data?';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      'All transactions, categories, budgets and settings will be replaced';

  @override
  String get backupRestoreSaveHint =>
      'Save a copy of your current data so you can restore it later';

  @override
  String get cancel => 'Cancel';

  @override
  String get replaceWithoutSaving => 'Replace without saving';

  @override
  String get saveAndRestore => 'Save and restore';

  @override
  String get backupRestored => 'Backup restored';

  @override
  String get newCategory => 'New category';

  @override
  String get expenses => 'Expenses';

  @override
  String get income => 'Income';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      'Free includes 3 active custom categories. Archived categories stay in your reports';

  @override
  String get archived => 'Archived';

  @override
  String get builtIn => 'Built-in';

  @override
  String get custom => 'Custom';

  @override
  String get restoreCategory => 'Restore category';

  @override
  String get archiveCategory => 'Archive category';

  @override
  String get editCategory => 'Edit category';

  @override
  String get name => 'Name';

  @override
  String get expense => 'Expense';

  @override
  String get icon => 'ICON';

  @override
  String get color => 'COLOR';

  @override
  String get color2 => 'Color';

  @override
  String get enterACategoryName => 'Enter a category name';

  @override
  String get saveCategory => 'Save category';

  @override
  String get changeCurrency => 'Change currency';

  @override
  String get oneCurrencyAClearPicture => 'One currency. A clear picture';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      'All transactions and budgets will be converted using one rate you provide. This is not a historical-rate conversion';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd =>
      'Choose the currency for your transactions and reports';

  @override
  String get newCurrency => 'New currency';

  @override
  String get exchangeRate => 'Exchange rate';

  @override
  String get previewConversion => 'Preview conversion';

  @override
  String get saveCurrency => 'Save currency';

  @override
  String get beforeAfter => 'Before → After';

  @override
  String transactionsBudgets(String value1, String value2) {
    return 'Transactions: $value1 · Budgets: $value2';
  }

  @override
  String get budget => 'Budget';

  @override
  String get eachAmountIsRoundedToTheNew =>
      'Each amount is rounded to the new currency’s smallest unit. A backup must be saved before conversion';

  @override
  String get saveBackupConvert => 'Save backup & convert';

  @override
  String get convertAllYourData => 'Convert all your data?';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      'Transactions and budgets will change. To undo this later, restore the backup. Saving a backup is required';

  @override
  String get currencyConvertedBackupSaved => 'Currency converted. Backup saved';

  @override
  String get backupCancelledNothingWasChanged =>
      'Backup cancelled. Nothing was changed';

  @override
  String get premiumCategoriesShortTitle => 'Unlimited categories';

  @override
  String get analyticsPremiumTitle => 'More control';

  @override
  String get analyticsPremiumTitleAccent => 'over your finances';

  @override
  String get analyticsPremiumDescription =>
      'Premium unlocks detailed reports and monthly spending plans. Here’s what you’ll get:';

  @override
  String get analyticsComparisonTitle => 'Compare periods';

  @override
  String get analyticsComparisonDescription =>
      'See how income and expenses change by month, year and category';

  @override
  String get analyticsTrendsTitle => 'Yearly trends';

  @override
  String get analyticsTrendsDescription =>
      'Spot your highest-spending months in a single chart';

  @override
  String get savedBudgets => 'Saved budgets';

  @override
  String get savedBudgetsReadOnly =>
      'Your budgets are still here. Creating and editing budgets requires Premium';

  @override
  String get thisPeriodIsStillInProgress => 'This period is still in progress';

  @override
  String get aBiggerPicture => 'A bigger picture';

  @override
  String get compareMonthsAndYearsSpotChangesBy =>
      'Compare months and years, spot changes by category, and explore your yearly trends';

  @override
  String get yearAtAGlance => 'Year at a glance';

  @override
  String get categoryBudgets => 'Category budgets';

  @override
  String get addBudgetShort => 'Add';

  @override
  String get addBudget => 'Add budget';

  @override
  String get previousMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String get spendWithAPlan => 'Spend with a plan';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS =>
      'Set monthly category limits. See what’s left before your next purchase';

  @override
  String get aPlanStartsHere => 'A plan starts here';

  @override
  String get chooseACategoryAndAMonthlySpending =>
      'Choose a category and a monthly spending limit';

  @override
  String get createBudget => 'Create budget';

  @override
  String get previousMonthCopiedExistingLimitsWereKept =>
      'Previous month copied. Existing limits were kept';

  @override
  String get copyPreviousMonth => 'Copy previous month';

  @override
  String get illustrationYourReportsUnlockWithPremium =>
      'Illustration · Your reports unlock with Premium';

  @override
  String get explorePremium => 'Open Premium';

  @override
  String get comparedWithThePreviousPeriod => 'Period comparison';

  @override
  String get byCategory => 'By category';

  @override
  String get analyticsNoPreviousExpenses =>
      'No expenses in the previous period';

  @override
  String get analyticsNoPreviousIncome => 'No income in the previous period';

  @override
  String analyticsAmountIncreased(String amount) {
    return '$amount more';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return '$amount less';
  }

  @override
  String get analyticsAmountUnchanged => 'No change';

  @override
  String get noPreviousAmount => 'No previous amount';

  @override
  String overBudgetBy(String value1) {
    return 'Over budget by $value1';
  }

  @override
  String left(String value1) {
    return '$value1 left';
  }

  @override
  String get monthlyBudget => 'Monthly budget';

  @override
  String get category => 'Category';

  @override
  String get spendingLimit => 'Spending limit';

  @override
  String get saveBudget => 'Save budget';

  @override
  String get budgetActions => 'Budget actions';

  @override
  String get deleteBudget => 'Delete budget';

  @override
  String get overview => 'Overview';

  @override
  String get transactions => 'Transactions';

  @override
  String get insights => 'Insights';

  @override
  String get settings => 'Settings';

  @override
  String get storedOnYourDevice => 'Stored on your device';

  @override
  String get makeRoomForWhatMatters => 'Make room for what matters';

  @override
  String get everyLittleDetailInOnePlace => 'Every little detail, in one place';

  @override
  String get understandYourMoneyALittleBetter =>
      'Understand your money a little better';

  @override
  String get yourMoneyYourPreferences => 'Your money. Your preferences';

  @override
  String get recentTransactions => 'Recent transactions';

  @override
  String get seeAll => 'See all';

  @override
  String get aFreshStart => 'A fresh start';

  @override
  String get addYourFirstExpenseOrIncomeTo =>
      'Add your first expense or income to see your money at a glance';

  @override
  String get addTransaction => 'Add transaction';

  @override
  String get addExpense => 'Add expense';

  @override
  String get history => 'History';

  @override
  String get searchNotes => 'Search notes';

  @override
  String get all => 'All';

  @override
  String get allCategories => 'All categories';

  @override
  String get applyFilters => 'Apply';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories selected',
      one: '$count category selected',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => 'Clear categories';

  @override
  String get nothingHereYet => 'Nothing here yet';

  @override
  String get tryAnotherPeriodOrFilterOrAdd =>
      'Try another period or filter, or add a transaction';

  @override
  String get month => 'Month';

  @override
  String get year => 'Year';

  @override
  String get previousPeriod => 'Previous period';

  @override
  String get chooseAYear => 'Choose a year';

  @override
  String get nextPeriod => 'Next period';

  @override
  String get currentPeriod => 'Current period';

  @override
  String get remainingThisPeriod => 'Remaining this period';

  @override
  String get whereItAllGoes => 'Where it all goes';

  @override
  String get totalSpent => 'TOTAL SPENT';

  @override
  String categories2(String value1) {
    return '$value1 categories';
  }

  @override
  String get yourFirstExpenseWillBringThisChart =>
      'Your first expense will bring this chart to life';

  @override
  String get newTransaction => 'New transaction';

  @override
  String get editTransaction => 'Edit transaction';

  @override
  String get amount => 'Amount';

  @override
  String get category2 => 'CATEGORY';

  @override
  String get date => 'Date';

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String get saveTransaction => 'Save transaction';

  @override
  String get deleteTransaction => 'Delete transaction';

  @override
  String get deleteAction => 'Delete';

  @override
  String get deleteTransactionConfirmation =>
      'The transaction will be removed from your history and the period totals will be recalculated';

  @override
  String get chooseACategory => 'Choose a category';

  @override
  String get transactionDeleted => 'Transaction deleted';

  @override
  String get undo => 'Undo';

  @override
  String get close => 'Close';

  @override
  String get makeSpaceForEveryPartOfYour =>
      'Make space for every part of your life';

  @override
  String get seeHowYourHabitsChangeOverTime =>
      'See how your habits change over time';

  @override
  String get giveEveryCategoryALittleDirection =>
      'Give every category a little direction';

  @override
  String get moreClarityMorePossibilities => 'More clarity. More possibilities';

  @override
  String get unlimitedCustomCategories => 'Unlimited custom categories';

  @override
  String get periodComparisonsYearlyTrends =>
      'Period comparisons & yearly trends';

  @override
  String get monthlyCategoryBudgets => 'Monthly category budgets';

  @override
  String get yearly => 'Yearly';

  @override
  String get monthly => 'Monthly';

  @override
  String get demo => 'Demo';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      'DEMO MODE · No charges\nStore purchases are not connected. Prices will appear after store setup';

  @override
  String get demoOnlyNoPaymentWasMadeAnd =>
      'Demo only. No payment was made and no subscription was activated';

  @override
  String get previewSubscription => 'Preview subscription';

  @override
  String get demoModeStoreRestorationIsNotConnected =>
      'Demo mode: store restoration is not connected';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      'No trial period. Real subscription management will be available when store payments are connected';

  @override
  String get yourCurrency => 'Your currency';

  @override
  String get letSGetStarted => 'Let’s get started';

  @override
  String get noRegistrationRequired => 'No registration required';

  @override
  String get appName => 'Senfy';

  @override
  String get continueFree => 'Continue for free';

  @override
  String get categoryRequired => 'Choose a category';

  @override
  String get errorAmount => 'Enter an amount';

  @override
  String get errorPrecision =>
      'Use the number of decimal places supported by this currency';

  @override
  String get errorRate =>
      'Enter a positive exchange rate (up to 12 decimal places)';

  @override
  String get errorBackup =>
      'This backup is damaged or uses an unsupported format';

  @override
  String get errorStaleConversion =>
      'Your data changed. Please preview the conversion again';

  @override
  String get errorConversion =>
      'Check your data. Converted amounts must stay above zero and within range';

  @override
  String get errorBudgetExists =>
      'A budget for this category already exists in the selected month';

  @override
  String get errorBudgetChanged =>
      'This budget changed — reopen it and try again';

  @override
  String get errorGeneric =>
      'Could not complete this action. Your saved data is safe. Please try again';

  @override
  String get errorUndo =>
      'Cannot undo after changing currency. Restore a backup if needed';

  @override
  String get uiKit => 'UI kit';

  @override
  String get uiKitDescription => 'Shared components and design tokens';

  @override
  String get primaryAction => 'Primary action';

  @override
  String get secondaryAction => 'Secondary action';

  @override
  String get inputExample => 'Example input';

  @override
  String get loadingData => 'Opening your tracker…';

  @override
  String get noActiveCategories =>
      'Restore a category in Settings to add a transaction';

  @override
  String iconColor(int number) {
    return 'Color $number';
  }

  @override
  String get demoPurchaseResult =>
      'Demo only. No payment was made and no subscription was activated';

  @override
  String get demoRestoreResult =>
      'Demo mode: store restoration is not connected';

  @override
  String get backupSavedResult => 'Backup saved';

  @override
  String get backupCancelledResult => 'Saving cancelled';

  @override
  String get backupRestoredResult => 'Backup restored';

  @override
  String get conversionSavedResult => 'Currency converted. Backup saved';

  @override
  String get conversionCancelledResult =>
      'Backup cancelled. Nothing was changed';

  @override
  String get copiedBudgetsTitle => 'Budgets copied';

  @override
  String get copiedBudgetsDescription => 'Existing limits were kept';

  @override
  String get copiedBudgetsResult =>
      'Previous month copied. Existing limits were kept';

  @override
  String get categoryExpenseGroceries => 'Groceries';

  @override
  String get categoryExpenseCafe => 'Cafés & dining';

  @override
  String get categoryExpenseTransport => 'Transport';

  @override
  String get categoryExpenseHome => 'Home & bills';

  @override
  String get categoryExpenseShopping => 'Shopping';

  @override
  String get categoryExpenseHealth => 'Health';

  @override
  String get categoryExpenseFun => 'Entertainment';

  @override
  String get categoryExpenseEducation => 'Education';

  @override
  String get categoryExpenseTravel => 'Travel';

  @override
  String get categoryExpenseOther => 'Other';

  @override
  String get categoryIncomeSalary => 'Salary';

  @override
  String get categoryIncomeFreelance => 'Freelance';

  @override
  String get categoryIncomeGift => 'Gifts';

  @override
  String get categoryIncomeInvestments => 'Investments';

  @override
  String get categoryIncomeOther => 'Other income';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories',
      one: '1 category',
      zero: 'No categories',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => 'Continue';

  @override
  String get senfyPremium => 'Senfy Premium';

  @override
  String get couldNotOpenYourData => 'Could not open your data';

  @override
  String get yourDatabaseHasNotBeenResetRetry =>
      'Your database has not been reset. Retry opening it';

  @override
  String get retry => 'Retry';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return 'Budget · $category';
  }

  @override
  String get searchCategories => 'Search categories';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get noMatchingCategories => 'No matching categories';

  @override
  String get tryAnotherCategoryQuery => 'Try another name or clear the search';

  @override
  String get resetFilters => 'Reset';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '$count transaction',
      zero: 'No transactions',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode => 'Test mode · No real charges';

  @override
  String get subscriptionUnknown => 'Subscription status unavailable';

  @override
  String get subscriptionNetwork =>
      'Could not connect to the subscription service — check your connection and retry';

  @override
  String get subscriptionConfiguration =>
      'Purchases are not configured for this version of the app';

  @override
  String get subscriptionUnavailable =>
      'Subscription plans are unavailable — please try again later';

  @override
  String get subscriptionNotAllowed =>
      'The store could not complete the purchase — check your account and payment settings';

  @override
  String get subscriptionUnsupported =>
      'Subscriptions are available in the iOS and Android apps';

  @override
  String get subscriptionBusy =>
      'A subscription operation is already in progress';

  @override
  String get subscriptionError =>
      'Could not complete the subscription action — please retry';

  @override
  String get subscriptionPurchased => 'Premium access activated';

  @override
  String get subscriptionPurchaseThankYou =>
      'Thank you for subscribing!\nYou can always contact support with feedback about the app or ideas for improvements';

  @override
  String get subscriptionRestored => 'Premium access restored';

  @override
  String get subscriptionNothingToRestore =>
      'No active Premium purchase was found';

  @override
  String get subscriptionPending =>
      'Payment is pending approval — Premium will activate after confirmation';

  @override
  String get subscriptionEntitlementMissing =>
      'The purchase completed, but Premium access is not available — try restoring purchases';

  @override
  String get subscriptionRestoreDescription =>
      'Restore access from previous purchases';

  @override
  String subscriptionRenewsOn(String date) {
    return 'Renews on $date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return 'Access until $date';
  }

  @override
  String get weekly => 'Weekly';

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
  String get historyFiltersTitle => 'Filters';

  @override
  String get currentLanguage => 'Current language';

  @override
  String get searchLanguages => 'Search languages';

  @override
  String get noMatchingLanguages => 'No languages found';

  @override
  String get tryAnotherLanguageQuery => 'Try another name or language code';

  @override
  String get chooseAMonth => 'Choose a month';

  @override
  String get pickerDone => 'Done';

  @override
  String undoSecondsRemaining(int seconds) {
    return 'Undo available for $seconds s';
  }

  @override
  String get currentMonth => 'This month';

  @override
  String get currentYear => 'This year';

  @override
  String get returnToCurrentMonth => 'Back to this month';

  @override
  String get returnToCurrentYear => 'Back to this year';

  @override
  String get searchCurrencies => 'Currency code or symbol';

  @override
  String get noMatchingCurrencies => 'No currencies found';

  @override
  String get tryAnotherCurrencyQuery => 'Try another currency code or symbol';

  @override
  String get premiumAdFreeTitle => 'Ad-free';

  @override
  String get premiumAdFreeDescription =>
      'Premium removes ads throughout the app';

  @override
  String get addTransactionDiscoveryMessage =>
      'An expense or income? Log it in a couple of taps';

  @override
  String get onboardingQuickStartTitle => 'Your first transaction in 3 steps';

  @override
  String onboardingStartStep(String buttonLabel) {
    return 'Tap “$buttonLabel” below';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return 'On the “$overviewLabel” screen, tap + at the bottom center';
  }

  @override
  String get onboardingSaveStep =>
      'Enter an amount, choose a category and save the transaction';

  @override
  String get discoveryOverviewMessage =>
      'See what’s left and where your money goes';

  @override
  String get discoveryHistoryMessage =>
      'Every transaction at your fingertips, with search and filters';

  @override
  String get discoveryAnalyticsMessage =>
      'Track your spending and plan budgets with Premium';

  @override
  String get discoverySettingsMessage =>
      'Make Senfy yours and back up your data';

  @override
  String get discoveryNext => 'Next';

  @override
  String get discoveryBack => 'Back';

  @override
  String get discoverySkip => 'Skip';

  @override
  String get discoveryDone => 'Done';

  @override
  String discoveryStepProgress(int current, int total) {
    return '$current of $total';
  }

  @override
  String categoryFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories',
      one: '$count category',
    );
    return '$_temp0';
  }

  @override
  String get categoryArchiveTitle => 'Category archive';

  @override
  String categoryArchiveCount(int count) {
    return 'Archive ($count)';
  }

  @override
  String get categoryArchiveDescription =>
      'These categories are hidden when adding transactions but remain in history and reports';

  @override
  String get categoryArchiveEmpty => 'No archived categories yet';

  @override
  String get categoryArchiveEmptyDescription =>
      'Categories of this type will appear here after you archive them';

  @override
  String get categoryListEmptyDescription =>
      'Use + to add a category or restore one from the archive';

  @override
  String get categoryArchivedResult => 'Category moved to archive';

  @override
  String get categoryRestoredResult => 'Category restored to the list';

  @override
  String get premiumUnlimitedCategoriesTitle => 'Unlimited custom categories';

  @override
  String get premiumUnlimitedCategoriesDescription =>
      'Create as many expense and income categories as you need';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Up to $limit custom categories',
      one: 'Up to $limit custom category',
    );
    return '$_temp0';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return 'Used: $used of $limit';
  }

  @override
  String get customCategoryLimitDescription =>
      'Basic version: one limit for expenses and income; archived categories do not count';

  @override
  String get expenseAdded => 'Expense added';

  @override
  String get incomeAdded => 'Income added';

  @override
  String get keepTransaction => 'Keep';

  @override
  String get categoryAdded => 'Category added';

  @override
  String get transactionUpdated => 'Transaction updated';

  @override
  String get transactionNoteLabel => 'Note';

  @override
  String get optionalFieldHint => 'Optional';

  @override
  String get deleteAmountDigit => 'Delete last character';

  @override
  String get clearAmount => 'Hold to clear amount';

  @override
  String transactionDateToday(String date) {
    return 'Today, $date';
  }

  @override
  String get noAvailableCategories => 'No categories available';

  @override
  String get manageCategoriesHint =>
      'Add a category or restore one from the archive in Settings';

  @override
  String get saveNote => 'Save note';

  @override
  String get welcomeHeadline => 'Know where\nyour money goes';

  @override
  String get welcomeDescription =>
      'Income, spending and balance, all in one place';

  @override
  String get welcomePrivacy => 'Your records are stored on your device';

  @override
  String get addTransactionNote => 'Add note';

  @override
  String get transactionActions => 'Transaction actions';

  @override
  String get adsPrivacySubtitle => 'Privacy';

  @override
  String get adsPrivacyTitle => 'Ad preferences';

  @override
  String get adsPrivacyUnavailable =>
      'Could not open ad preferences. Please try again later';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsOfUse => 'Terms of Use';

  @override
  String get legalSectionTitle => 'Legal';

  @override
  String get legalDocumentPendingTitle => 'Document in preparation';

  @override
  String get legalDocumentPendingBody =>
      'The public document will be available here before release. This is a placeholder for testing the interface';

  @override
  String get subscriptionBillingDisclosure =>
      'Subscriptions renew automatically until cancelled in the store settings. Deleting the app does not cancel your subscription';

  @override
  String get adsSectionTitle => 'Advertising';

  @override
  String get adsPrivacyNotRequired =>
      'Google does not currently require a privacy options form for this device';

  @override
  String get externalLinkUnavailable =>
      'Could not open the link. Please try again later';

  @override
  String get currentSubscriptionPlan => 'Current plan';

  @override
  String get upgradeToPremium => 'Upgrade to Premium';

  @override
  String get contactSupport => 'Contact support';

  @override
  String get cancelSubscription => 'Cancel subscription';

  @override
  String get aboutApp => 'About the app';

  @override
  String get additionalSettings => 'Additional';

  @override
  String get supportMessageIntro =>
      'Tell us what happened or what we could improve';

  @override
  String get supportMessageHint => 'Your message';

  @override
  String get supportReplyHint =>
      'We’ll use this email to reply to your message';

  @override
  String get supportMessageSend => 'Send message';

  @override
  String get supportMessageSending => 'Sending…';

  @override
  String get supportMessageAccepted => 'Message sent';

  @override
  String get supportMessageInvalid =>
      'Enter a message of up to 2000 characters';

  @override
  String get supportConnectionFailed => 'Couldn’t connect';

  @override
  String get supportConnectionHint => 'Check your internet connection';

  @override
  String get supportConnectionRetry => 'Try again';

  @override
  String get supportConnectionChecking => 'Connecting…';

  @override
  String get supportMessageNetwork =>
      'Could not confirm sending. Your text is still here — please try again';

  @override
  String get supportMessageRateLimited =>
      'Too many requests. Please try again a little later';

  @override
  String get supportMessageUnavailable =>
      'Support is currently unavailable. Your text is still here — please try later';

  @override
  String get supportEmailLabel => 'Email for replies';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => 'Enter a valid email address';

  @override
  String get supportCooldownHint => 'You can send one message every 10 minutes';

  @override
  String supportCooldownUntil(String time) {
    return 'You can send another message at $time';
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
  String get reviewAccessCode => 'Access code';

  @override
  String get reviewAccessActivate => 'Activate';

  @override
  String get reviewAccessCheck => 'Check access';

  @override
  String get reviewAccessDisconnect => 'Disconnect access';

  @override
  String get reviewAccessMissing =>
      'Premium access has not been granted yet — check again later';

  @override
  String get reviewAccessGranted => 'Premium access activated';

  @override
  String get reviewAccessDisconnected => 'Access disconnected';

  @override
  String get reviewAccessInvalidCode => 'Enter a valid access code';

  @override
  String get reviewAccessUnavailable =>
      'Access codes are unavailable right now';

  @override
  String get reviewAccessAlreadyPremium =>
      'Premium is already active — no access code is needed';

  @override
  String get companionHome => 'Home';

  @override
  String get companionIntroTitle => 'A little friend for your finances';

  @override
  String get companionIntroDescription =>
      'Track your money, build gentle habits and make a cozy home for your companion';

  @override
  String get companionProfile => 'Meet your companion';

  @override
  String get companionNameHint => 'Choose a name, 1–24 characters';

  @override
  String get companionPet => 'Pet your companion';

  @override
  String get companionRoom => 'Your room';

  @override
  String get companionDecorate => 'Decorate';

  @override
  String get companionPlan => 'Monthly spending plan';

  @override
  String get companionPlanDescription =>
      'Choose a total spending limit for this month';

  @override
  String get companionRemaining => 'Left in your plan';

  @override
  String get companionBudgetBasis =>
      'Recorded expenses through today · A forecast over 110% of the limit signals a faster pace';

  @override
  String get companionTasks => 'Quests';

  @override
  String get companionDaily => 'Check in today';

  @override
  String get companionDailyDescription =>
      'Check today\'s entries and confirm that everything is recorded';

  @override
  String get companionNoActivity => 'No transactions today';

  @override
  String get companionRecorded => 'Everything is recorded';

  @override
  String get companionWeekly => 'Your weekly review';

  @override
  String get companionWeeklyDescription =>
      'Review last week\'s income, expenses and largest spending category';

  @override
  String get companionFirstPlan => 'Set your first plan';

  @override
  String get companionFirstPlanDescription =>
      'Earn one care mark for your first monthly limit';

  @override
  String get companionRewardDescription =>
      'Track your finances, care for your pet and complete quests to earn hearts and unlock things for your home';

  @override
  String get companionCompleted => 'Completed';

  @override
  String get companionEquip => 'Place in room';

  @override
  String get companionPreview => 'Preview';

  @override
  String get companionRemove => 'Remove from room';

  @override
  String get companionBackup => 'Companion backup';

  @override
  String get companionBackupDescription =>
      'Pet, room, rewards and monthly limit · Financial records are backed up separately';

  @override
  String get companionBackupConfirm =>
      'Replace your companion, room, rewards and monthly limit with this copy? Financial records stay as they are';

  @override
  String get companionWeekCategory => 'Largest spending category';

  @override
  String get companionProgressError =>
      'Your companion could not be loaded · Retry or restore a companion backup';

  @override
  String companionCareMarks(int count) {
    return 'Care marks: $count';
  }

  @override
  String companionUnlockAt(int count) {
    return 'Care marks needed: $count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Cat',
      'dog': 'Dog',
      'other': 'Cat',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': 'Set a plan and we will find your rhythm together',
      'calm': 'Your recorded spending is within the plan',
      'concerned':
          'Spending is moving faster than the plan · Let’s look at it together',
      'joyful': 'A little care, a little joy — well done',
      'other': 'Set a plan and we will find your rhythm together',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': 'Simple bed',
      'simpleRug': 'Simple rug',
      'ball': 'Ball',
      'stripedRug': 'Striped rug',
      'fern': 'Fern',
      'wovenBed': 'Woven bed',
      'garland': 'Garland',
      'plush': 'Plush bunny',
      'starWallpaper': 'Star wallpaper',
      'cloudBed': 'Cloud bed',
      'moonLamp': 'Moon lamp',
      'constellation': 'Constellation',
      'bookStack': 'Book stack',
      'sunPillow': 'Sun cushion',
      'flowerVase': 'Daisy vase',
      'dreamMobile': 'Dream mobile',
      'leafRug': 'Leaf rug',
      'patchworkBed': 'Patchwork bed',
      'other': 'Simple bed',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return 'Level $level';
  }

  @override
  String get companionClaimReward => 'Claim reward';

  @override
  String get companionNextRewards => 'Next rewards';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Purr!',
      'dog': 'Woof! Hello',
      'other': 'Purr!',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription =>
      'Track your finances, care for your pet and complete quests to earn hearts and unlock things for your home';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': 'Expenses recorded: $target',
      'income': 'Income recorded: $target',
      'recordDays': 'Days with new records: $target',
      'dailyReviews': 'Daily finance reviews: $target',
      'weeklyReviews': 'Weekly reviews: $target',
      'petDays': 'Days petting your companion: $target',
      'decorationDays': 'Days decorating your home: $target',
      'backupDays': 'Days saving your progress: $target',
      'planMonths': 'Months with a plan: $target',
      'other': 'Quests: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'Spine prototype';

  @override
  String get companionSpineHint =>
      'Spine demo owl: drag across the scene to make it turn, or tap to see its reaction';

  @override
  String get companionAnimationPause => 'Pause animation';

  @override
  String get companionAnimationResume => 'Resume animation';
}
