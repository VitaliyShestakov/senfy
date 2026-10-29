import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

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
    Locale('ru'),
  ];

  /// Premium card status when debug-only Premium access is enabled.
  ///
  /// In en, this message translates to:
  /// **'Development access is active'**
  String get developmentAccessIsActive;

  /// Supporting text on the Premium card in settings.
  ///
  /// In en, this message translates to:
  /// **'More insight into your everyday'**
  String get moreInsightIntoYourEveryday;

  /// Settings section heading for language, appearance, currency and categories.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// Settings row or form label for the interface language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Settings label: Appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// Label of the light appearance preference.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// Label of the dark appearance preference.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// Appearance preference that follows the device theme.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// Settings row label for the single accounting currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// Title of the screen for managing transaction categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// Supporting text for the category management row in settings.
  ///
  /// In en, this message translates to:
  /// **'Personalize your tracker'**
  String get personalizeYourTracker;

  /// Settings section heading for backup and restore actions.
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get yourData;

  /// Settings label: Save backup.
  ///
  /// In en, this message translates to:
  /// **'Save backup'**
  String get saveBackup;

  /// Supporting text for the save-backup settings action.
  ///
  /// In en, this message translates to:
  /// **'Keep a copy outside the database'**
  String get keepACopyOutsideTheDatabase;

  /// Settings label: Restore backup.
  ///
  /// In en, this message translates to:
  /// **'Restore backup'**
  String get restoreBackup;

  /// Supporting text for the restore-backup settings action.
  ///
  /// In en, this message translates to:
  /// **'Replace data from a Cashify file'**
  String get replaceDataFromACashifyFile;

  /// Explains where platform backup files are saved and that iPhone backups should be copied elsewhere before uninstalling.
  ///
  /// In en, this message translates to:
  /// **'On iPhone, saved backups are in Files → On My iPhone → Cashify. Copy them elsewhere before deleting the app. On Android, choose a destination when saving'**
  String get onIphoneSavedBackupsAreInFiles;

  /// Settings section heading for Premium and purchase management.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscription;

  /// Short subscription status emphasizing demo mode and the absence of charges.
  ///
  /// In en, this message translates to:
  /// **'Demo mode · No charges'**
  String get demoModeNoCharges;

  /// Settings label: Restore purchases.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get restorePurchases;

  /// Supporting text explaining that purchase restoration needs store integration.
  ///
  /// In en, this message translates to:
  /// **'Available after store setup'**
  String get availableAfterStoreSetup;

  /// Explains that actual store purchases are not connected in this demo.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: real purchases are not connected'**
  String get demoModeRealPurchasesAreNotConnected;

  /// Settings label: Manage subscription.
  ///
  /// In en, this message translates to:
  /// **'Manage subscription'**
  String get manageSubscription;

  /// Supporting text when no actual store subscription exists.
  ///
  /// In en, this message translates to:
  /// **'No active store subscription'**
  String get noActiveStoreSubscription;

  /// Feedback when subscription management is selected in demo mode.
  ///
  /// In en, this message translates to:
  /// **'There is no store subscription to manage in demo mode'**
  String get thereIsNoStoreSubscriptionToManage;

  /// Heading for controls visible only in debug builds.
  ///
  /// In en, this message translates to:
  /// **'Development tools'**
  String get developmentTools;

  /// Settings label: Test Premium access.
  ///
  /// In en, this message translates to:
  /// **'Test Premium access'**
  String get testPremiumAccess;

  /// Explains that development access is debug-only, is not a purchase and is excluded from backups.
  ///
  /// In en, this message translates to:
  /// **'Only visible in debug builds. Does not simulate a real purchase and is not included in backups'**
  String get onlyVisibleInDebugBuildsDoesNot;

  /// Label for the free access tier in development controls.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// Settings label: Premium active.
  ///
  /// In en, this message translates to:
  /// **'Premium active'**
  String get premiumActive;

  /// Settings label: Premium expired.
  ///
  /// In en, this message translates to:
  /// **'Premium expired'**
  String get premiumExpired;

  /// Brand footer and app version text at the end of settings.
  ///
  /// In en, this message translates to:
  /// **'Made for a more mindful everyday · v1.0.0'**
  String get madeForAMoreMindfulEverydayV1;

  /// Settings label: Backup saved.
  ///
  /// In en, this message translates to:
  /// **'Backup saved'**
  String get backupSaved;

  /// Settings label: Saving cancelled.
  ///
  /// In en, this message translates to:
  /// **'Saving cancelled'**
  String get savingCancelled;

  /// Settings label: Replace your data.
  ///
  /// In en, this message translates to:
  /// **'Replace your data?'**
  String get replaceYourData;

  /// Restore confirmation explaining data replacement and offering to save current data first.
  ///
  /// In en, this message translates to:
  /// **'The backup will replace all transactions, categories, budgets and settings. Save your current data first?'**
  String get theBackupWillReplaceAllTransactionsCategories;

  /// Action to close a dialog without applying changes.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Settings label: Replace without saving.
  ///
  /// In en, this message translates to:
  /// **'Replace without saving'**
  String get replaceWithoutSaving;

  /// Settings label: Save and restore.
  ///
  /// In en, this message translates to:
  /// **'Save and restore'**
  String get saveAndRestore;

  /// Settings label: Backup restored.
  ///
  /// In en, this message translates to:
  /// **'Backup restored'**
  String get backupRestored;

  /// Category editor label: New category.
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get newCategory;

  /// Label for expense totals and the expense-only filter.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expenses;

  /// Label for income totals, transactions and category type.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get income;

  /// Explains the free limit of three active custom categories and retention of archived history.
  ///
  /// In en, this message translates to:
  /// **'Free includes 3 active custom categories. Archived categories stay in your reports'**
  String get freeIncludes3ActiveCustomCategoriesArchived;

  /// Heading or status label for an archived category that remains in history.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archived;

  /// Category status label for a predefined category.
  ///
  /// In en, this message translates to:
  /// **'Built-in'**
  String get builtIn;

  /// Category status label for a user-created category.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// Category editor label: Restore category.
  ///
  /// In en, this message translates to:
  /// **'Restore category'**
  String get restoreCategory;

  /// Category editor label: Archive category.
  ///
  /// In en, this message translates to:
  /// **'Archive category'**
  String get archiveCategory;

  /// Category editor label: Edit category.
  ///
  /// In en, this message translates to:
  /// **'Edit category'**
  String get editCategory;

  /// Input label for a custom category name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// Label for a single expense transaction or category type.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expense;

  /// Section heading above the category icon palette.
  ///
  /// In en, this message translates to:
  /// **'ICON'**
  String get icon;

  /// Section heading above the category color palette.
  ///
  /// In en, this message translates to:
  /// **'COLOR'**
  String get color;

  /// Accessible label for a category color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color2;

  /// Validation error for an empty custom category name.
  ///
  /// In en, this message translates to:
  /// **'Enter a category name'**
  String get enterACategoryName;

  /// Category editor label: Save category.
  ///
  /// In en, this message translates to:
  /// **'Save category'**
  String get saveCategory;

  /// Currency conversion label: Change currency.
  ///
  /// In en, this message translates to:
  /// **'Change currency'**
  String get changeCurrency;

  /// Currency conversion label: One currency. A clear picture.
  ///
  /// In en, this message translates to:
  /// **'One currency. A clear picture'**
  String get oneCurrencyAClearPicture;

  /// Explains that all history and budgets use a single manually supplied conversion rate, not historical rates.
  ///
  /// In en, this message translates to:
  /// **'All transactions and budgets will be converted using one rate you provide. This is not a historical-rate conversion'**
  String get allTransactionsAndBudgetsWillBeConverted;

  /// Explains that one currency applies to all transactions and reports.
  ///
  /// In en, this message translates to:
  /// **'Choose the currency for your transactions and reports'**
  String get chooseTheCurrencyForYourTransactionsAnd;

  /// Currency conversion label: New currency.
  ///
  /// In en, this message translates to:
  /// **'New currency'**
  String get newCurrency;

  /// Currency conversion label: Exchange rate.
  ///
  /// In en, this message translates to:
  /// **'Exchange rate'**
  String get exchangeRate;

  /// Currency conversion label: Preview conversion.
  ///
  /// In en, this message translates to:
  /// **'Preview conversion'**
  String get previewConversion;

  /// Currency conversion label: Save currency.
  ///
  /// In en, this message translates to:
  /// **'Save currency'**
  String get saveCurrency;

  /// Heading for original and converted money values in the currency preview.
  ///
  /// In en, this message translates to:
  /// **'Before → After'**
  String get beforeAfter;

  /// Currency conversion preview summary with transaction and budget counts.
  ///
  /// In en, this message translates to:
  /// **'Transactions: {value1} · Budgets: {value2}'**
  String transactionsBudgets(String value1, String value2);

  /// Label for a monthly category spending limit.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get budget;

  /// Explains conversion rounding and the requirement to save a backup first.
  ///
  /// In en, this message translates to:
  /// **'Each amount is rounded to the new currency’s smallest unit. A backup must be saved before conversion'**
  String get eachAmountIsRoundedToTheNew;

  /// Currency conversion label: Save backup & convert.
  ///
  /// In en, this message translates to:
  /// **'Save backup & convert'**
  String get saveBackupConvert;

  /// Currency conversion label: Convert all your data.
  ///
  /// In en, this message translates to:
  /// **'Convert all your data?'**
  String get convertAllYourData;

  /// Confirmation warning that undoing a currency conversion requires restoring its mandatory backup.
  ///
  /// In en, this message translates to:
  /// **'Transactions and budgets will change. To undo this later, restore the backup. Saving a backup is required'**
  String get transactionsAndBudgetsWillChangeToUndo;

  /// Currency conversion label: Currency converted. Backup saved.
  ///
  /// In en, this message translates to:
  /// **'Currency converted. Backup saved'**
  String get currencyConvertedBackupSaved;

  /// Feedback when cancelling the mandatory backup prevents currency conversion.
  ///
  /// In en, this message translates to:
  /// **'Backup cancelled. Nothing was changed'**
  String get backupCancelledNothingWasChanged;

  /// Heading of the static Premium analytics introduction shown without paid access.
  ///
  /// In en, this message translates to:
  /// **'See more in your money'**
  String get analyticsPremiumTitle;

  /// Explains that the following analytics features require Premium, without interactive locked controls.
  ///
  /// In en, this message translates to:
  /// **'Premium unlocks detailed reports and monthly spending plans. Here’s what you’ll get:'**
  String get analyticsPremiumDescription;

  /// Feature heading for month and year comparisons in the Premium analytics introduction.
  ///
  /// In en, this message translates to:
  /// **'Compare periods'**
  String get analyticsComparisonTitle;

  /// Brief explanation of the paid period comparison feature.
  ///
  /// In en, this message translates to:
  /// **'See how income and expenses change by month, year and category'**
  String get analyticsComparisonDescription;

  /// Feature heading for the annual chart in the Premium analytics introduction.
  ///
  /// In en, this message translates to:
  /// **'Yearly trends'**
  String get analyticsTrendsTitle;

  /// Brief explanation of the paid monthly breakdown chart for a year.
  ///
  /// In en, this message translates to:
  /// **'Spot your highest-spending months in a single chart'**
  String get analyticsTrendsDescription;

  /// Heading for previously created budgets that remain visible without active Premium.
  ///
  /// In en, this message translates to:
  /// **'Saved budgets'**
  String get savedBudgets;

  /// Explains read-only access to all saved budgets after Premium ends.
  ///
  /// In en, this message translates to:
  /// **'Your budgets are still here. Creating and editing budgets requires Premium'**
  String get savedBudgetsReadOnly;

  /// Notice that the selected current calendar period is incomplete.
  ///
  /// In en, this message translates to:
  /// **'This period is still in progress'**
  String get thisPeriodIsStillInProgress;

  /// Analytics label: A bigger picture.
  ///
  /// In en, this message translates to:
  /// **'A bigger picture'**
  String get aBiggerPicture;

  /// Premium comparison description covering periods, categories and yearly trends.
  ///
  /// In en, this message translates to:
  /// **'Compare months and years, spot changes by category, and explore your yearly trends'**
  String get compareMonthsAndYearsSpotChangesBy;

  /// Analytics label: Year at a glance.
  ///
  /// In en, this message translates to:
  /// **'Year at a glance'**
  String get yearAtAGlance;

  /// Analytics label: Category budgets.
  ///
  /// In en, this message translates to:
  /// **'Category budgets'**
  String get categoryBudgets;

  /// Analytics label: Add budget.
  ///
  /// In en, this message translates to:
  /// **'Add budget'**
  String get addBudget;

  /// Analytics label: Previous month.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get previousMonth;

  /// Analytics label: Next month.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get nextMonth;

  /// Analytics label: Spend with a plan.
  ///
  /// In en, this message translates to:
  /// **'Spend with a plan'**
  String get spendWithAPlan;

  /// Premium budget description about category limits and remaining amounts.
  ///
  /// In en, this message translates to:
  /// **'Set monthly category limits. See what’s left before your next purchase'**
  String get setMonthlyCategoryLimitsSeeWhatS;

  /// Analytics label: A plan starts here.
  ///
  /// In en, this message translates to:
  /// **'A plan starts here'**
  String get aPlanStartsHere;

  /// Empty-budget guidance to choose a category and a monthly limit.
  ///
  /// In en, this message translates to:
  /// **'Choose a category and a monthly spending limit'**
  String get chooseACategoryAndAMonthlySpending;

  /// Analytics label: Create budget.
  ///
  /// In en, this message translates to:
  /// **'Create budget'**
  String get createBudget;

  /// Feedback after copying previous-month budgets without replacing existing limits.
  ///
  /// In en, this message translates to:
  /// **'Previous month copied. Existing limits were kept'**
  String get previousMonthCopiedExistingLimitsWereKept;

  /// Analytics label: Copy previous month.
  ///
  /// In en, this message translates to:
  /// **'Copy previous month'**
  String get copyPreviousMonth;

  /// Caption distinguishing an illustrative Premium preview from actual user reports.
  ///
  /// In en, this message translates to:
  /// **'Illustration · Your reports unlock with Premium'**
  String get illustrationYourReportsUnlockWithPremium;

  /// Analytics label: Explore Premium.
  ///
  /// In en, this message translates to:
  /// **'Explore Premium'**
  String get explorePremium;

  /// Analytics label: Compared with the previous period.
  ///
  /// In en, this message translates to:
  /// **'Compared with the previous period'**
  String get comparedWithThePreviousPeriod;

  /// Section heading for the previous-period comparison by expense category.
  ///
  /// In en, this message translates to:
  /// **'BY CATEGORY'**
  String get byCategory;

  /// Explanation shown when a percentage change cannot be calculated because the previous amount is zero.
  ///
  /// In en, this message translates to:
  /// **'No previous amount'**
  String get noPreviousAmount;

  /// Budget status showing the formatted monetary excess above its limit.
  ///
  /// In en, this message translates to:
  /// **'Over budget by {value1}'**
  String overBudgetBy(String value1);

  /// Budget status showing the formatted remaining monetary amount.
  ///
  /// In en, this message translates to:
  /// **'{value1} left'**
  String left(String value1);

  /// Budget editor label: Monthly budget.
  ///
  /// In en, this message translates to:
  /// **'Monthly budget'**
  String get monthlyBudget;

  /// Label or title for choosing a transaction category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// Amount input label for a monthly category budget.
  ///
  /// In en, this message translates to:
  /// **'Spending limit'**
  String get spendingLimit;

  /// Budget editor label: Save budget.
  ///
  /// In en, this message translates to:
  /// **'Save budget'**
  String get saveBudget;

  /// Budget editor label: Delete budget.
  ///
  /// In en, this message translates to:
  /// **'Delete budget'**
  String get deleteBudget;

  /// Bottom navigation label for the financial overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// Heading of the transaction history page.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get transactions;

  /// Bottom navigation label and heading for financial analytics.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get insights;

  /// Bottom navigation label and heading for app settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Tracker navigation and reports label: Stored on your device.
  ///
  /// In en, this message translates to:
  /// **'Stored on your device'**
  String get storedOnYourDevice;

  /// Short introductory subtitle on the overview page.
  ///
  /// In en, this message translates to:
  /// **'Make room for what matters'**
  String get makeRoomForWhatMatters;

  /// Introductory subtitle on the transaction history page.
  ///
  /// In en, this message translates to:
  /// **'Every little detail, in one place'**
  String get everyLittleDetailInOnePlace;

  /// Introductory subtitle on the analytics page.
  ///
  /// In en, this message translates to:
  /// **'Understand your money a little better'**
  String get understandYourMoneyALittleBetter;

  /// Introductory subtitle on the settings page.
  ///
  /// In en, this message translates to:
  /// **'Your money. Your preferences'**
  String get yourMoneyYourPreferences;

  /// Tracker navigation and reports label: Recent transactions.
  ///
  /// In en, this message translates to:
  /// **'Recent transactions'**
  String get recentTransactions;

  /// Tracker navigation and reports label: See all.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// Tracker navigation and reports label: A fresh start.
  ///
  /// In en, this message translates to:
  /// **'A fresh start'**
  String get aFreshStart;

  /// Empty-overview guidance to record the first transaction.
  ///
  /// In en, this message translates to:
  /// **'Add your first expense or income to see your money at a glance'**
  String get addYourFirstExpenseOrIncomeTo;

  /// Tracker navigation and reports label: Add transaction.
  ///
  /// In en, this message translates to:
  /// **'Add transaction'**
  String get addTransaction;

  /// Tracker navigation and reports label: Add expense.
  ///
  /// In en, this message translates to:
  /// **'Add expense'**
  String get addExpense;

  /// Bottom navigation label for transaction history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// Tracker navigation and reports label: Search notes.
  ///
  /// In en, this message translates to:
  /// **'Search notes'**
  String get searchNotes;

  /// History type filter that includes both income and expenses.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// Tracker navigation and reports label: All categories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get allCategories;

  /// Button that applies the draft category multiselection and closes the history filter sheet.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyFilters;

  /// Number of categories selected in the history filter button and category sheet.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} category selected} other{{count} categories selected}}'**
  String selectedCategoriesCount(int count);

  /// Action to clear all selected history categories while keeping the other filters.
  ///
  /// In en, this message translates to:
  /// **'Clear categories'**
  String get clearCategory;

  /// Tracker navigation and reports label: Nothing here yet.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get nothingHereYet;

  /// Empty-history guidance to adjust filters or period, or add a transaction.
  ///
  /// In en, this message translates to:
  /// **'Try another period or filter, or add a transaction'**
  String get tryAnotherPeriodOrFilterOrAdd;

  /// Period selector option for a calendar month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// Period selector option for a calendar year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// Tracker navigation and reports label: Previous period.
  ///
  /// In en, this message translates to:
  /// **'Previous period'**
  String get previousPeriod;

  /// Tracker navigation and reports label: Choose a year.
  ///
  /// In en, this message translates to:
  /// **'Choose a year'**
  String get chooseAYear;

  /// Tracker navigation and reports label: Next period.
  ///
  /// In en, this message translates to:
  /// **'Next period'**
  String get nextPeriod;

  /// Tracker navigation and reports label: Current period.
  ///
  /// In en, this message translates to:
  /// **'Current period'**
  String get currentPeriod;

  /// Income minus expenses for the selected period; this is not a bank balance.
  ///
  /// In en, this message translates to:
  /// **'Remaining this period'**
  String get remainingThisPeriod;

  /// Heading of the chart showing expenses by category.
  ///
  /// In en, this message translates to:
  /// **'Where it all goes'**
  String get whereItAllGoes;

  /// Caption for the total expense amount inside the spending donut chart.
  ///
  /// In en, this message translates to:
  /// **'TOTAL SPENT'**
  String get totalSpent;

  /// Legacy chart caption containing a preformatted category count.
  ///
  /// In en, this message translates to:
  /// **'{value1} categories'**
  String categories2(String value1);

  /// Empty-chart guidance that an expense is required to display category spending.
  ///
  /// In en, this message translates to:
  /// **'Your first expense will bring this chart to life'**
  String get yourFirstExpenseWillBringThisChart;

  /// Transaction editor label: New transaction.
  ///
  /// In en, this message translates to:
  /// **'New transaction'**
  String get newTransaction;

  /// Transaction editor label: Edit transaction.
  ///
  /// In en, this message translates to:
  /// **'Edit transaction'**
  String get editTransaction;

  /// Input label for the transaction amount in the accounting currency.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// Compact section heading above the category picker in the transaction form.
  ///
  /// In en, this message translates to:
  /// **'CATEGORY'**
  String get category2;

  /// Input label for the calendar date of a transaction.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// Label for the optional transaction comment.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get noteOptional;

  /// Transaction editor label: Save transaction.
  ///
  /// In en, this message translates to:
  /// **'Save transaction'**
  String get saveTransaction;

  /// Transaction editor label: Delete transaction.
  ///
  /// In en, this message translates to:
  /// **'Delete transaction'**
  String get deleteTransaction;

  /// Short neutral action label in a transaction deletion confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAction;

  /// Confirmation shown before deleting an existing transaction; cancelling keeps the transaction and editor draft.
  ///
  /// In en, this message translates to:
  /// **'Delete this transaction from your history?'**
  String get deleteTransactionConfirmation;

  /// Validation hint requiring a category selection.
  ///
  /// In en, this message translates to:
  /// **'Choose a category'**
  String get chooseACategory;

  /// Transaction editor label: Transaction deleted.
  ///
  /// In en, this message translates to:
  /// **'Transaction deleted'**
  String get transactionDeleted;

  /// Snackbar action that restores a deleted transaction.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// Tooltip and accessibility label for closing a screen or panel.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Premium offer subtitle when opened for additional custom categories.
  ///
  /// In en, this message translates to:
  /// **'Make space for every part of your life'**
  String get makeSpaceForEveryPartOfYour;

  /// Premium offer subtitle when opened for period comparisons.
  ///
  /// In en, this message translates to:
  /// **'See how your habits change over time'**
  String get seeHowYourHabitsChangeOverTime;

  /// Premium offer subtitle when opened for category budgets.
  ///
  /// In en, this message translates to:
  /// **'Give every category a little direction'**
  String get giveEveryCategoryALittleDirection;

  /// Default Premium offer subtitle when no specific paid feature prompted it.
  ///
  /// In en, this message translates to:
  /// **'More clarity. More possibilities'**
  String get moreClarityMorePossibilities;

  /// Premium offer label: Unlimited custom categories.
  ///
  /// In en, this message translates to:
  /// **'Unlimited custom categories'**
  String get unlimitedCustomCategories;

  /// Premium offer label: Period comparisons & yearly trends.
  ///
  /// In en, this message translates to:
  /// **'Period comparisons & yearly trends'**
  String get periodComparisonsYearlyTrends;

  /// Premium offer label: Monthly category budgets.
  ///
  /// In en, this message translates to:
  /// **'Monthly category budgets'**
  String get monthlyCategoryBudgets;

  /// Label of the annual subscription plan.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get yearly;

  /// Label of the monthly subscription plan.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// Badge identifying a demonstration subscription plan.
  ///
  /// In en, this message translates to:
  /// **'Demo'**
  String get demo;

  /// Prominent paywall notice that billing is a demo and store prices are not configured.
  ///
  /// In en, this message translates to:
  /// **'DEMO MODE · No charges\nStore purchases are not connected. Prices will appear after store setup'**
  String get demoModeNoChargesStorePurchasesAre;

  /// Demo purchase feedback; it must not imply a successful payment or activated subscription.
  ///
  /// In en, this message translates to:
  /// **'Demo only. No payment was made and no subscription was activated'**
  String get demoOnlyNoPaymentWasMadeAnd;

  /// Premium offer label: Preview subscription.
  ///
  /// In en, this message translates to:
  /// **'Preview subscription'**
  String get previewSubscription;

  /// Demo restoration feedback explaining that store restoration is not connected.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: store restoration is not connected'**
  String get demoModeStoreRestorationIsNotConnected;

  /// Paywall footer explaining the absence of a trial and future store subscription management.
  ///
  /// In en, this message translates to:
  /// **'No trial period. Real subscription management will be available when store payments are connected'**
  String get noTrialPeriodRealSubscriptionManagementWill;

  /// Main onboarding headline. Preserve its intentional line break.
  ///
  /// In en, this message translates to:
  /// **'A little clarity\nA lot more peace of mind'**
  String get aLittleClarityALotMorePeace;

  /// Onboarding description of quick transaction entry, reports and local data storage.
  ///
  /// In en, this message translates to:
  /// **'Track a purchase in seconds. See where your money goes. Your data stays on your device'**
  String get trackAPurchaseInSecondsSeeWhere;

  /// Onboarding label: Your currency.
  ///
  /// In en, this message translates to:
  /// **'Your currency'**
  String get yourCurrency;

  /// Onboarding instruction explaining the add button, amount and category.
  ///
  /// In en, this message translates to:
  /// **'Tap +, enter an amount and choose a category. That’s your first step'**
  String get tapEnterAnAmountAndChooseA;

  /// Onboarding label: Let’s get started.
  ///
  /// In en, this message translates to:
  /// **'Let’s get started'**
  String get letSGetStarted;

  /// Onboarding footer highlighting no registration, no ads and private local data.
  ///
  /// In en, this message translates to:
  /// **'No account. No ads. Yours to keep'**
  String get noAccountNoAdsYoursToKeep;

  /// Application brand name. Keep Cashify unchanged in every locale.
  ///
  /// In en, this message translates to:
  /// **'Cashify'**
  String get appName;

  /// Action to dismiss the Premium offer immediately and continue using free features.
  ///
  /// In en, this message translates to:
  /// **'Continue for free'**
  String get continueFree;

  /// Validation error requiring a category selection.
  ///
  /// In en, this message translates to:
  /// **'Choose a category'**
  String get categoryRequired;

  /// Validation error for a non-positive or unsupported transaction amount.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount'**
  String get errorAmount;

  /// Validation error when a value has more fractional digits than the currency supports.
  ///
  /// In en, this message translates to:
  /// **'Use the number of decimal places supported by this currency'**
  String get errorPrecision;

  /// Validation error for a non-positive or excessively precise manual exchange rate.
  ///
  /// In en, this message translates to:
  /// **'Enter a positive exchange rate (up to 12 decimal places)'**
  String get errorRate;

  /// Error shown when a backup is corrupt or uses an unsupported format.
  ///
  /// In en, this message translates to:
  /// **'This backup is damaged or uses an unsupported format'**
  String get errorBackup;

  /// Error when data changed after previewing a currency conversion; the preview must be refreshed.
  ///
  /// In en, this message translates to:
  /// **'Your data changed. Please preview the conversion again'**
  String get errorStaleConversion;

  /// Validation error when conversion yields zero or an out-of-range amount.
  ///
  /// In en, this message translates to:
  /// **'Check your data. Converted amounts must stay above zero and within range'**
  String get errorConversion;

  /// General operation failure message reassuring that saved data remains safe.
  ///
  /// In en, this message translates to:
  /// **'Could not complete this action. Your saved data is safe. Please try again'**
  String get errorGeneric;

  /// Error when a deleted transaction cannot be restored after a currency change.
  ///
  /// In en, this message translates to:
  /// **'Cannot undo after changing currency. Restore a backup if needed'**
  String get errorUndo;

  /// Shared components label: UI kit.
  ///
  /// In en, this message translates to:
  /// **'UI kit'**
  String get uiKit;

  /// Description of the shared component and design-token catalog.
  ///
  /// In en, this message translates to:
  /// **'Shared components and design tokens'**
  String get uiKitDescription;

  /// Shared components label: Primary action.
  ///
  /// In en, this message translates to:
  /// **'Primary action'**
  String get primaryAction;

  /// Shared components label: Secondary action.
  ///
  /// In en, this message translates to:
  /// **'Secondary action'**
  String get secondaryAction;

  /// Shared components label: Example input.
  ///
  /// In en, this message translates to:
  /// **'Example input'**
  String get inputExample;

  /// Accessible loading text while the local tracker is initialized.
  ///
  /// In en, this message translates to:
  /// **'Opening your tracker…'**
  String get loadingData;

  /// Guidance to restore an archived category before recording a transaction.
  ///
  /// In en, this message translates to:
  /// **'Restore a category in Settings to add a transaction'**
  String get noActiveCategories;

  /// Accessibility label identifying a color swatch by its one-based palette number.
  ///
  /// In en, this message translates to:
  /// **'Color {number}'**
  String iconColor(int number);

  /// Demo purchase feedback; no payment is made and Premium is not activated.
  ///
  /// In en, this message translates to:
  /// **'Demo only. No payment was made and no subscription was activated'**
  String get demoPurchaseResult;

  /// Demo restore feedback indicating that real store restoration is unavailable.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: store restoration is not connected'**
  String get demoRestoreResult;

  /// Action feedback label: Backup saved.
  ///
  /// In en, this message translates to:
  /// **'Backup saved'**
  String get backupSavedResult;

  /// Feedback that saving a backup was cancelled.
  ///
  /// In en, this message translates to:
  /// **'Saving cancelled'**
  String get backupCancelledResult;

  /// Action feedback label: Backup restored.
  ///
  /// In en, this message translates to:
  /// **'Backup restored'**
  String get backupRestoredResult;

  /// Action feedback label: Currency converted. Backup saved.
  ///
  /// In en, this message translates to:
  /// **'Currency converted. Backup saved'**
  String get conversionSavedResult;

  /// Feedback that currency conversion did not change data because the mandatory backup was cancelled.
  ///
  /// In en, this message translates to:
  /// **'Backup cancelled. Nothing was changed'**
  String get conversionCancelledResult;

  /// Feedback that previous-month budgets were copied and existing limits retained.
  ///
  /// In en, this message translates to:
  /// **'Previous month copied. Existing limits were kept'**
  String get copiedBudgetsResult;

  /// Localized name of the built-in expense category: Groceries.
  ///
  /// In en, this message translates to:
  /// **'Groceries'**
  String get categoryExpenseGroceries;

  /// Localized name of the built-in expense category: Cafés & dining.
  ///
  /// In en, this message translates to:
  /// **'Cafés & dining'**
  String get categoryExpenseCafe;

  /// Localized name of the built-in expense category: Transport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get categoryExpenseTransport;

  /// Localized name of the built-in expense category: Home & bills.
  ///
  /// In en, this message translates to:
  /// **'Home & bills'**
  String get categoryExpenseHome;

  /// Localized name of the built-in expense category: Shopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get categoryExpenseShopping;

  /// Localized name of the built-in expense category: Health.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get categoryExpenseHealth;

  /// Localized name of the built-in expense category: Entertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get categoryExpenseFun;

  /// Localized name of the built-in expense category: Education.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get categoryExpenseEducation;

  /// Localized name of the built-in expense category: Travel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get categoryExpenseTravel;

  /// Localized name of the built-in expense category: Other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get categoryExpenseOther;

  /// Localized name of the built-in income category: Salary.
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get categoryIncomeSalary;

  /// Localized name of the built-in income category: Freelance.
  ///
  /// In en, this message translates to:
  /// **'Freelance'**
  String get categoryIncomeFreelance;

  /// Localized name of the built-in income category: Gifts.
  ///
  /// In en, this message translates to:
  /// **'Gifts'**
  String get categoryIncomeGift;

  /// Localized name of the built-in income category: Investments.
  ///
  /// In en, this message translates to:
  /// **'Investments'**
  String get categoryIncomeInvestments;

  /// Localized name of the built-in income category: Other income.
  ///
  /// In en, this message translates to:
  /// **'Other income'**
  String get categoryIncomeOther;

  /// Pluralized number of expense categories displayed in the spending chart.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No categories} =1{1 category} other{{count} categories}}'**
  String categoriesCount(int count);

  /// Generic confirmation button used to continue an action.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// Name of the paid subscription tier. Keep the Cashify brand unchanged.
  ///
  /// In en, this message translates to:
  /// **'Cashify Premium'**
  String get cashifyPremium;

  /// Heading on the recoverable database initialization error screen.
  ///
  /// In en, this message translates to:
  /// **'Could not open your data'**
  String get couldNotOpenYourData;

  /// Database-error reassurance that data was not reset and opening can be retried.
  ///
  /// In en, this message translates to:
  /// **'Your database has not been reset. Retry opening it'**
  String get yourDatabaseHasNotBeenResetRetry;

  /// Action to retry opening the local database after initialization failed.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Manual-rate equation showing old and new ISO currency codes.
  ///
  /// In en, this message translates to:
  /// **'1 {from} = X {to}'**
  String exchangeRateEquation(String from, String to);

  /// Conversion preview label for a particular category budget.
  ///
  /// In en, this message translates to:
  /// **'Budget · {category}'**
  String budgetCategory(String category);

  /// Search field hint in the history category selection panel.
  ///
  /// In en, this message translates to:
  /// **'Search categories'**
  String get searchCategories;

  /// Compact header button label for opening the Premium offer when access is inactive.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premiumBadgeLabel;

  /// Compact outlined badge indicating active Premium access, including development access.
  ///
  /// In en, this message translates to:
  /// **'PRO'**
  String get proBadgeLabel;

  /// Tooltip and accessibility label for clearing a search field.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// Empty result message when category search finds no matches.
  ///
  /// In en, this message translates to:
  /// **'No matching categories'**
  String get noMatchingCategories;

  /// Supporting guidance in the category search empty-state card.
  ///
  /// In en, this message translates to:
  /// **'Try another name or clear the search'**
  String get tryAnotherCategoryQuery;

  /// Action to reset history type, category and comment search while retaining the period.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetFilters;

  /// Pluralized number of transactions matching the history filters for the selected period.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No transactions} one{{count} transaction} other{{count} transactions}}'**
  String transactionsFound(int count);

  /// Visible notice identifying RevenueCat Test Store purchases and the absence of real charges.
  ///
  /// In en, this message translates to:
  /// **'Test mode · No real charges'**
  String get subscriptionTestMode;

  /// Status before customer information can be retrieved, without claiming the user is Free.
  ///
  /// In en, this message translates to:
  /// **'Subscription status unavailable'**
  String get subscriptionUnknown;

  /// Subscription network failure with a retry suggestion.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to the subscription service — check your connection and retry'**
  String get subscriptionNetwork;

  /// Billing is unavailable because the API key or environment configuration is missing or invalid.
  ///
  /// In en, this message translates to:
  /// **'Purchases are not configured for this version of the app'**
  String get subscriptionConfiguration;

  /// Current offering or selected product is unavailable.
  ///
  /// In en, this message translates to:
  /// **'Subscription plans are unavailable — please try again later'**
  String get subscriptionUnavailable;

  /// Store or purchase permission error.
  ///
  /// In en, this message translates to:
  /// **'The store could not complete the purchase — check your account and payment settings'**
  String get subscriptionNotAllowed;

  /// Billing operations are unsupported on the current platform.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions are available in the iOS and Android apps'**
  String get subscriptionUnsupported;

  /// Repeated billing operation was blocked.
  ///
  /// In en, this message translates to:
  /// **'A subscription operation is already in progress'**
  String get subscriptionBusy;

  /// Fallback subscription error without exposing technical SDK messages.
  ///
  /// In en, this message translates to:
  /// **'Could not complete the subscription action — please retry'**
  String get subscriptionError;

  /// Purchase completed and the required Premium entitlement is active; does not imply a real charge in Test Store.
  ///
  /// In en, this message translates to:
  /// **'Premium access activated'**
  String get subscriptionPurchased;

  /// Restore completed with an active Premium entitlement.
  ///
  /// In en, this message translates to:
  /// **'Premium access restored'**
  String get subscriptionRestored;

  /// Restore completed but did not grant the Premium entitlement.
  ///
  /// In en, this message translates to:
  /// **'No active Premium purchase was found'**
  String get subscriptionNothingToRestore;

  /// Purchase is pending and access has not been granted.
  ///
  /// In en, this message translates to:
  /// **'Payment is pending approval — Premium will activate after confirmation'**
  String get subscriptionPending;

  /// Store transaction completed without granting the required entitlement.
  ///
  /// In en, this message translates to:
  /// **'The purchase completed, but Premium access is not available — try restoring purchases'**
  String get subscriptionEntitlementMissing;

  /// Settings subtitle for user-initiated restore.
  ///
  /// In en, this message translates to:
  /// **'Restore access from previous purchases'**
  String get subscriptionRestoreDescription;

  /// Settings subtitle opening RevenueCat Customer Center.
  ///
  /// In en, this message translates to:
  /// **'Manage your subscription in Customer Center'**
  String get subscriptionManageDescription;

  /// Subscription renewal date, formatted for the current app locale.
  ///
  /// In en, this message translates to:
  /// **'Renews on {date}'**
  String subscriptionRenewsOn(String date);

  /// Access expiration date when automatic renewal is off, formatted for the current app locale.
  ///
  /// In en, this message translates to:
  /// **'Access until {date}'**
  String subscriptionEndsOn(String date);

  /// Label of the weekly subscription plan.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;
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
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
