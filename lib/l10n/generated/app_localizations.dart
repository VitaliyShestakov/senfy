import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_vi.dart';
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
    Locale('ar'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('fi'),
    Locale('fr'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('ms'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sk'),
    Locale('sl'),
    Locale('sv'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// Premium card status when development access is enabled in the dev environment.
  ///
  /// In en, this message translates to:
  /// **'Development access is active'**
  String get developmentAccessIsActive;

  /// Premium settings card summary highlighting detailed analytics and an ad-free application.
  ///
  /// In en, this message translates to:
  /// **'More control · No ads'**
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

  /// Small label above the save-copy action in a settings preference card.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backupCopyLabel;

  /// Small label above the restore-data action in a settings preference card.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get backupRestoreLabel;

  /// Reminder to move exported backups elsewhere before uninstalling the app.
  ///
  /// In en, this message translates to:
  /// **'Before deleting the app, move your backup to another location'**
  String get backupStorageWarning;

  /// Link and sheet title for information about where local backups are saved.
  ///
  /// In en, this message translates to:
  /// **'Where is the backup stored?'**
  String get backupStorageHelpTitle;

  /// Heading for where financial backup files are saved on iOS.
  ///
  /// In en, this message translates to:
  /// **'On iOS'**
  String get backupStorageIosTitle;

  /// Path in the iPhone Files app to the Senfy documents folder.
  ///
  /// In en, this message translates to:
  /// **'Files → On My iPhone → Senfy'**
  String get backupStorageIphoneLocation;

  /// Heading for where financial backup files are saved on Android.
  ///
  /// In en, this message translates to:
  /// **'On Android'**
  String get backupStorageAndroidTitle;

  /// Explains that the user selects a destination folder when exporting on Android.
  ///
  /// In en, this message translates to:
  /// **'Choose a folder when saving your backup'**
  String get backupStorageAndroidLocation;

  /// Prominent heading of the warning about protecting backups before uninstalling Senfy on iPhone.
  ///
  /// In en, this message translates to:
  /// **'Keep your backup safe'**
  String get backupStorageRemovalTitle;

  /// Explains that uninstalling on iPhone removes the Senfy folder and recommends moving backups outside it first.
  ///
  /// In en, this message translates to:
  /// **'On iPhone, deleting Senfy also deletes backups in the app’s folder\n\nBefore deleting the app, open Files and move your backup to iCloud Drive or another folder outside Senfy'**
  String get backupStorageRemovalHint;

  /// App version badge displayed separately from the brand and tagline in the settings footer.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String settingsAppVersion(String version);

  /// Settings label: Save backup.
  ///
  /// In en, this message translates to:
  /// **'Save a copy'**
  String get saveBackup;

  /// Supporting text for the save-backup settings action.
  ///
  /// In en, this message translates to:
  /// **'Keep a copy outside the database'**
  String get keepACopyOutsideTheDatabase;

  /// Settings label: Restore backup.
  ///
  /// In en, this message translates to:
  /// **'Restore data'**
  String get restoreBackup;

  /// Supporting text for the restore-backup settings action.
  ///
  /// In en, this message translates to:
  /// **'Replace data from a Senfy file'**
  String get replaceDataFromASenfyFile;

  /// Explains where platform backup files are saved and that iPhone backups should be copied elsewhere before uninstalling.
  ///
  /// In en, this message translates to:
  /// **'On iPhone, saved backups are in Files → On My iPhone → Senfy. Copy them elsewhere before deleting the app. On Android, choose a destination when saving'**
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

  /// Heading for controls visible only in the dev environment, regardless of Flutter build mode.
  ///
  /// In en, this message translates to:
  /// **'Development tools'**
  String get developmentTools;

  /// Settings label: Test Premium access.
  ///
  /// In en, this message translates to:
  /// **'Test Premium access'**
  String get testPremiumAccess;

  /// Explains that access is available only in the dev environment, is not a purchase and is excluded from backups.
  ///
  /// In en, this message translates to:
  /// **'Only visible in the DEV environment. Does not simulate a real purchase and is not included in backups'**
  String get developmentAccessNotice;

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

  /// Brand tagline displayed below the app name and separate version badge in settings.
  ///
  /// In en, this message translates to:
  /// **'Made for a more mindful everyday'**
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

  /// Emphasized warning listing the data replaced when restoring a financial backup.
  ///
  /// In en, this message translates to:
  /// **'All transactions, categories, budgets and settings will be replaced'**
  String get theBackupWillReplaceAllTransactionsCategories;

  /// Explains that saving the current financial data first allows it to be restored later.
  ///
  /// In en, this message translates to:
  /// **'Save a copy of your current data so you can restore it later'**
  String get backupRestoreSaveHint;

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

  /// Concise Premium benefit label for unlimited user-created categories in the analytics preview.
  ///
  /// In en, this message translates to:
  /// **'Unlimited categories'**
  String get premiumCategoriesShortTitle;

  /// Opening line of the Premium analytics headline, followed by analyticsPremiumTitleAccent on the next line.
  ///
  /// In en, this message translates to:
  /// **'More control'**
  String get analyticsPremiumTitle;

  /// Accented continuation of analyticsPremiumTitle, displayed on the next line in a theme-appropriate gold accent.
  ///
  /// In en, this message translates to:
  /// **'over your finances'**
  String get analyticsPremiumTitleAccent;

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

  /// Compact add action beside the category budgets section heading; opens the budget editor.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addBudgetShort;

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
  /// **'Open Premium'**
  String get explorePremium;

  /// Heading for the summary comparing the selected period with the preceding period.
  ///
  /// In en, this message translates to:
  /// **'Period comparison'**
  String get comparedWithThePreviousPeriod;

  /// Section heading for the previous-period comparison by expense category.
  ///
  /// In en, this message translates to:
  /// **'By category'**
  String get byCategory;

  /// Explains that expense amounts were zero in the previous comparison period; no percentage change is shown
  ///
  /// In en, this message translates to:
  /// **'No expenses in the previous period'**
  String get analyticsNoPreviousExpenses;

  /// Explains that income amounts were zero in the previous comparison period; no percentage change is shown
  ///
  /// In en, this message translates to:
  /// **'No income in the previous period'**
  String get analyticsNoPreviousIncome;

  /// Describes the absolute increase compared with the previous period, followed in the UI by the localized percentage
  ///
  /// In en, this message translates to:
  /// **'{amount} more'**
  String analyticsAmountIncreased(String amount);

  /// Describes the absolute decrease compared with the previous period, followed in the UI by the localized percentage
  ///
  /// In en, this message translates to:
  /// **'{amount} less'**
  String analyticsAmountDecreased(String amount);

  /// Comparison status when current and previous amounts are equal, including two zero amounts
  ///
  /// In en, this message translates to:
  /// **'No change'**
  String get analyticsAmountUnchanged;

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

  /// Tooltip for the budget editor actions menu.
  ///
  /// In en, this message translates to:
  /// **'Budget actions'**
  String get budgetActions;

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

  /// Explains that deleting a transaction removes it from history and recalculates the totals for the period.
  ///
  /// In en, this message translates to:
  /// **'The transaction will be removed from your history and the period totals will be recalculated'**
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

  /// Onboarding label: Your currency.
  ///
  /// In en, this message translates to:
  /// **'Your currency'**
  String get yourCurrency;

  /// Onboarding label: Let’s get started.
  ///
  /// In en, this message translates to:
  /// **'Let’s get started'**
  String get letSGetStarted;

  /// Onboarding footer stating that registration is not required, without promising an ad-free app.
  ///
  /// In en, this message translates to:
  /// **'No registration required'**
  String get noRegistrationRequired;

  /// Application brand name. Keep Senfy unchanged in every locale.
  ///
  /// In en, this message translates to:
  /// **'Senfy'**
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

  /// Moving the budget would overwrite an existing budget in the selected month; neither budget is changed
  ///
  /// In en, this message translates to:
  /// **'A budget for this category already exists in the selected month'**
  String get errorBudgetExists;

  /// The original budget changed or was removed after opening the editor; saving is rejected to preserve current data
  ///
  /// In en, this message translates to:
  /// **'This budget changed — reopen it and try again'**
  String get errorBudgetChanged;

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

  /// Success notification title after copying the previous month’s budgets
  ///
  /// In en, this message translates to:
  /// **'Budgets copied'**
  String get copiedBudgetsTitle;

  /// Success notification detail confirming that existing budget limits were preserved during copying
  ///
  /// In en, this message translates to:
  /// **'Existing limits were kept'**
  String get copiedBudgetsDescription;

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

  /// Name of the paid subscription tier. Keep the Senfy brand unchanged.
  ///
  /// In en, this message translates to:
  /// **'Senfy Premium'**
  String get senfyPremium;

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

  /// Thank-you notice shown only after a completed purchase grants Premium access, inviting app feedback and improvement ideas through support; also used for Test Store purchases without real charges. A line break separates the gratitude sentence from the support invitation.
  ///
  /// In en, this message translates to:
  /// **'Thank you for subscribing!\nYou can always contact support with feedback about the app or ideas for improvements'**
  String get subscriptionPurchaseThankYou;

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

  /// Native name of English in the language selector; keep this autonym in every locale.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// Native name of Croatian in the language selector; keep this autonym in every locale.
  ///
  /// In en, this message translates to:
  /// **'Hrvatski'**
  String get languageCroatian;

  /// Native name of French in the language selector; keep this autonym in every locale.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// Native name of German in the language selector; keep this autonym in every locale.
  ///
  /// In en, this message translates to:
  /// **'Deutsch'**
  String get languageGerman;

  /// Native name of Greek in the language selector; keep this autonym in every locale.
  ///
  /// In en, this message translates to:
  /// **'Ελληνικά'**
  String get languageGreek;

  /// Native name of Italian in the language selector; keep this autonym in every locale.
  ///
  /// In en, this message translates to:
  /// **'Italiano'**
  String get languageItalian;

  /// Native name of Malay in the language selector; keep this autonym in every locale.
  ///
  /// In en, this message translates to:
  /// **'Bahasa Melayu'**
  String get languageMalay;

  /// Native name of NorwegianBokmal in the language selector; keep this autonym in every locale.
  ///
  /// In en, this message translates to:
  /// **'Norsk bokmål'**
  String get languageNorwegianBokmal;

  /// Native name of Polish in the language selector; keep this autonym in every locale.
  ///
  /// In en, this message translates to:
  /// **'Polski'**
  String get languagePolish;

  /// Native name of Portuguese in the language selector; keep this autonym in every locale.
  ///
  /// In en, this message translates to:
  /// **'Português'**
  String get languagePortuguese;

  /// Native name of Russian in the language selector; keep this autonym in every locale.
  ///
  /// In en, this message translates to:
  /// **'Русский'**
  String get languageRussian;

  /// Native name of SimplifiedChinese in the language selector; keep this autonym in every locale.
  ///
  /// In en, this message translates to:
  /// **'简体中文'**
  String get languageSimplifiedChinese;

  /// Native name of Spanish in the language selector; keep this autonym in every locale.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// Native name of Turkish in the language selector; keep this autonym in every locale.
  ///
  /// In en, this message translates to:
  /// **'Türkçe'**
  String get languageTurkish;

  /// Native name of Ukrainian in the language selector; keep this autonym in every locale.
  ///
  /// In en, this message translates to:
  /// **'Українська'**
  String get languageUkrainian;

  /// Heading of the history search and filters card, next to the reset action.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get historyFiltersTitle;

  /// Caption identifying the currently selected application language, including the onboarding draft before it is saved.
  ///
  /// In en, this message translates to:
  /// **'Current language'**
  String get currentLanguage;

  /// Search field hint for filtering languages by native name, English name or language code.
  ///
  /// In en, this message translates to:
  /// **'Search languages'**
  String get searchLanguages;

  /// Empty search result title on the language selection screen.
  ///
  /// In en, this message translates to:
  /// **'No languages found'**
  String get noMatchingLanguages;

  /// Suggestion to search using a different language name or language code.
  ///
  /// In en, this message translates to:
  /// **'Try another name or language code'**
  String get tryAnotherLanguageQuery;

  /// Title of the month-and-year picker, with no day selection.
  ///
  /// In en, this message translates to:
  /// **'Choose a month'**
  String get chooseAMonth;

  /// Action confirming the draft date or period chosen in a picker.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get pickerDone;

  /// Accessibility label for the remaining undo time in the transaction-deletion snackbar.
  ///
  /// In en, this message translates to:
  /// **'Undo available for {seconds} s'**
  String undoSecondsRemaining(int seconds);

  /// Noninteractive status indicating that the displayed monthly period is the current calendar month.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get currentMonth;

  /// Noninteractive status indicating that the displayed yearly period is the current calendar year.
  ///
  /// In en, this message translates to:
  /// **'This year'**
  String get currentYear;

  /// Enabled action returning the selected period to the current calendar month.
  ///
  /// In en, this message translates to:
  /// **'Back to this month'**
  String get returnToCurrentMonth;

  /// Enabled action returning the selected period to the current calendar year.
  ///
  /// In en, this message translates to:
  /// **'Back to this year'**
  String get returnToCurrentYear;

  /// Search field hint for filtering currencies by ISO code or currency symbol.
  ///
  /// In en, this message translates to:
  /// **'Currency code or symbol'**
  String get searchCurrencies;

  /// Empty search result title on the currency selection screen.
  ///
  /// In en, this message translates to:
  /// **'No currencies found'**
  String get noMatchingCurrencies;

  /// Suggestion to search using a different currency ISO code or currency symbol.
  ///
  /// In en, this message translates to:
  /// **'Try another currency code or symbol'**
  String get tryAnotherCurrencyQuery;

  /// Title of the Premium benefit that removes advertising.
  ///
  /// In en, this message translates to:
  /// **'Ad-free'**
  String get premiumAdFreeTitle;

  /// Premium benefit explaining that ads are removed throughout the application while Premium is active.
  ///
  /// In en, this message translates to:
  /// **'Premium removes ads throughout the app'**
  String get premiumAdFreeDescription;

  /// Informational explanation of the central plus button in the navigation tour; advancing the tour never opens the transaction editor.
  ///
  /// In en, this message translates to:
  /// **'An expense or income? Log it in a couple of taps'**
  String get addTransactionDiscoveryMessage;

  /// Heading of the three numbered onboarding instructions for adding the first financial transaction.
  ///
  /// In en, this message translates to:
  /// **'Your first transaction in 3 steps'**
  String get onboardingQuickStartTitle;

  /// First onboarding instruction pointing to the real start button below the instructions card.
  ///
  /// In en, this message translates to:
  /// **'Tap “{buttonLabel}” below'**
  String onboardingStartStep(String buttonLabel);

  /// Second onboarding instruction locating the central plus button on the overview screen that appears after starting the app.
  ///
  /// In en, this message translates to:
  /// **'On the “{overviewLabel}” screen, tap + at the bottom center'**
  String onboardingAddStep(String overviewLabel);

  /// Third onboarding instruction explaining the amount, category and save action in the transaction form.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount, choose a category and save the transaction'**
  String get onboardingSaveStep;

  /// Short explanation of the Overview tab during the one-time navigation tour.
  ///
  /// In en, this message translates to:
  /// **'See what’s left and where your money goes'**
  String get discoveryOverviewMessage;

  /// Short explanation of transaction search and filters in the History tab during the tour.
  ///
  /// In en, this message translates to:
  /// **'Every transaction at your fingertips, with search and filters'**
  String get discoveryHistoryMessage;

  /// Short explanation of the Premium reports and budgets in the Analytics tab during the tour.
  ///
  /// In en, this message translates to:
  /// **'Track your spending and plan budgets with Premium'**
  String get discoveryAnalyticsMessage;

  /// Short explanation of preferences, categories and backups in the Settings tab during the tour.
  ///
  /// In en, this message translates to:
  /// **'Make Senfy yours and back up your data'**
  String get discoverySettingsMessage;

  /// Button advancing to the next informational step without activating the highlighted navigation control.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get discoveryNext;

  /// Button returning to the previous informational step of the navigation tour.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get discoveryBack;

  /// Button dismissing the entire navigation tour and recording its acknowledgement.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get discoverySkip;

  /// Button completing and closing the last step of the navigation tour.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get discoveryDone;

  /// Current position in the one-time navigation tour.
  ///
  /// In en, this message translates to:
  /// **'{current} of {total}'**
  String discoveryStepProgress(int current, int total);

  /// Compact category count in the history filter; omits the word selected to leave room for the clear button.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} category} other{{count} categories}}'**
  String categoryFilterCount(int count);

  /// Title of the separate screen for archived categories.
  ///
  /// In en, this message translates to:
  /// **'Category archive'**
  String get categoryArchiveTitle;

  /// Always-visible action in the category screen app bar opening the archive, with the total count of archived categories of all types.
  ///
  /// In en, this message translates to:
  /// **'Archive ({count})'**
  String categoryArchiveCount(int count);

  /// Explains that archived categories are hidden from new transaction forms while historical entries and reports remain available.
  ///
  /// In en, this message translates to:
  /// **'These categories are hidden when adding transactions but remain in history and reports'**
  String get categoryArchiveDescription;

  /// Empty state title for the currently selected transaction type in the category archive.
  ///
  /// In en, this message translates to:
  /// **'No archived categories yet'**
  String get categoryArchiveEmpty;

  /// Explains where archived categories of the selected transaction type will appear.
  ///
  /// In en, this message translates to:
  /// **'Categories of this type will appear here after you archive them'**
  String get categoryArchiveEmptyDescription;

  /// Suggests adding a category with the plus button or restoring a category from the archive when the active list is empty.
  ///
  /// In en, this message translates to:
  /// **'Use + to add a category or restore one from the archive'**
  String get categoryListEmptyDescription;

  /// Confirmation after a category has successfully been moved to the archive.
  ///
  /// In en, this message translates to:
  /// **'Category moved to archive'**
  String get categoryArchivedResult;

  /// Confirmation after an archived category has successfully been restored to the active list.
  ///
  /// In en, this message translates to:
  /// **'Category restored to the list'**
  String get categoryRestoredResult;

  /// Premium benefit title stating that custom categories are unlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited custom categories'**
  String get premiumUnlimitedCategoriesTitle;

  /// Premium benefit explaining that users can create as many expense and income categories as needed.
  ///
  /// In en, this message translates to:
  /// **'Create as many expense and income categories as you need'**
  String get premiumUnlimitedCategoriesDescription;

  /// Prominent title showing how many personalized categories are available in the basic version; used in category management and creation.
  ///
  /// In en, this message translates to:
  /// **'{limit, plural, one{Up to {limit} custom category} other{Up to {limit} custom categories}}'**
  String freeCustomCategoryLimitTitle(int limit);

  /// Number of currently active custom categories used across both expense and income types, compared with the free limit.
  ///
  /// In en, this message translates to:
  /// **'Used: {used} of {limit}'**
  String customCategoryUsage(int used, int limit);

  /// Explains that the basic version shares the active custom category allowance across expenses and income and excludes archived categories.
  ///
  /// In en, this message translates to:
  /// **'Basic version: one limit for expenses and income; archived categories do not count'**
  String get customCategoryLimitDescription;

  /// Confirmation that a new expense was saved successfully; displayed after the transaction form has fully closed.
  ///
  /// In en, this message translates to:
  /// **'Expense added'**
  String get expenseAdded;

  /// Confirmation that a new income was saved successfully; displayed after the transaction form has fully closed.
  ///
  /// In en, this message translates to:
  /// **'Income added'**
  String get incomeAdded;

  /// Non-destructive action that cancels transaction deletion and keeps the transaction and current editor draft unchanged.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get keepTransaction;

  /// Confirmation shown after a new category has been saved successfully and the category editor has fully closed.
  ///
  /// In en, this message translates to:
  /// **'Category added'**
  String get categoryAdded;

  /// Confirmation shown after successfully saving changes to an existing transaction and fully closing the editor.
  ///
  /// In en, this message translates to:
  /// **'Transaction updated'**
  String get transactionUpdated;

  /// Label for the transaction note row and the separate note editor.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get transactionNoteLabel;

  /// Placeholder for an optional transaction note that has not been entered.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optionalFieldHint;

  /// Accessibility label for the custom amount keypad backspace key, which deletes the final character.
  ///
  /// In en, this message translates to:
  /// **'Delete last character'**
  String get deleteAmountDigit;

  /// Tooltip explaining that holding the custom keypad backspace key clears the entire amount.
  ///
  /// In en, this message translates to:
  /// **'Hold to clear amount'**
  String get clearAmount;

  /// Transaction date display when the selected date is today, followed by a localized month and day.
  ///
  /// In en, this message translates to:
  /// **'Today, {date}'**
  String transactionDateToday(String date);

  /// Empty state title when there are no categories available for the selected transaction type.
  ///
  /// In en, this message translates to:
  /// **'No categories available'**
  String get noAvailableCategories;

  /// Explains how to add or restore a category in Settings when no categories are available for transaction entry.
  ///
  /// In en, this message translates to:
  /// **'Add a category or restore one from the archive in Settings'**
  String get manageCategoriesHint;

  /// Tooltip for saving the edited note back to the transaction draft without saving the transaction itself.
  ///
  /// In en, this message translates to:
  /// **'Save note'**
  String get saveNote;

  /// Main welcome headline expressing that Senfy helps users understand where their money goes. Preserve the intentional line break; allow additional natural wrapping in narrow layouts.
  ///
  /// In en, this message translates to:
  /// **'Know where\nyour money goes'**
  String get welcomeHeadline;

  /// Short welcome description listing income, expenses and remaining balance in one place.
  ///
  /// In en, this message translates to:
  /// **'Income, spending and balance, all in one place'**
  String get welcomeDescription;

  /// Concise reassurance that financial transaction records are stored on the device; this does not claim that analytics or diagnostics stay on the device.
  ///
  /// In en, this message translates to:
  /// **'Your records are stored on your device'**
  String get welcomePrivacy;

  /// Action label in the compact transaction date and note bar when no note has been entered.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get addTransactionNote;

  /// Tooltip and accessibility label for the overflow menu of an existing transaction, containing the delete action.
  ///
  /// In en, this message translates to:
  /// **'Transaction actions'**
  String get transactionActions;

  /// Settings row label for advertising privacy options required by UMP.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get adsPrivacySubtitle;

  /// Action that opens the advertising privacy options form.
  ///
  /// In en, this message translates to:
  /// **'Ad preferences'**
  String get adsPrivacyTitle;

  /// Notice when the advertising privacy options form cannot be presented.
  ///
  /// In en, this message translates to:
  /// **'Could not open ad preferences. Please try again later'**
  String get adsPrivacyUnavailable;

  /// Title of the privacy policy document and its link.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// Title of the terms of use document and its link.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUse;

  /// Settings section heading for legal documents.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get legalSectionTitle;

  /// Title on the explicit placeholder screen used until a public legal document is configured.
  ///
  /// In en, this message translates to:
  /// **'Document in preparation'**
  String get legalDocumentPendingTitle;

  /// Explains that the legal document is a testing placeholder and will be published before release.
  ///
  /// In en, this message translates to:
  /// **'The public document will be available here before release. This is a placeholder for testing the interface'**
  String get legalDocumentPendingBody;

  /// Paywall disclosure explaining automatic renewal, cancellation in the store and that uninstalling does not cancel a subscription.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions renew automatically until cancelled in the store settings. Deleting the app does not cancel your subscription'**
  String get subscriptionBillingDisclosure;

  /// Settings section heading for advertising privacy and developer diagnostics.
  ///
  /// In en, this message translates to:
  /// **'Advertising'**
  String get adsSectionTitle;

  /// Feedback when UMP reports that a privacy options form is not required for the current device.
  ///
  /// In en, this message translates to:
  /// **'Google does not currently require a privacy options form for this device'**
  String get adsPrivacyNotRequired;

  /// Feedback when the operating system cannot open an external legal or subscription management URL.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link. Please try again later'**
  String get externalLinkUnavailable;

  /// Title of the settings row showing the SDK-confirmed access tier and subscription period when known.
  ///
  /// In en, this message translates to:
  /// **'Current plan'**
  String get currentSubscriptionPlan;

  /// Action opening the Premium offer for a user without active Premium access.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium'**
  String get upgradeToPremium;

  /// Action opening the in-app support message form without exposing the recipient address
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get contactSupport;

  /// Inline action in active Premium details that opens store cancellation without Customer Center.
  ///
  /// In en, this message translates to:
  /// **'Cancel subscription'**
  String get cancelSubscription;

  /// Settings navigation item and page title for Senfy app information, its version and legal documents.
  ///
  /// In en, this message translates to:
  /// **'About the app'**
  String get aboutApp;

  /// Settings section heading above subscription, support, app information and required advertising privacy options.
  ///
  /// In en, this message translates to:
  /// **'Additional'**
  String get additionalSettings;

  /// Introduction to the in-app support message form
  ///
  /// In en, this message translates to:
  /// **'Tell us what happened or what we could improve'**
  String get supportMessageIntro;

  /// Placeholder for the multiline support message field
  ///
  /// In en, this message translates to:
  /// **'Your message'**
  String get supportMessageHint;

  /// Explains why the required reply email is collected with a support request
  ///
  /// In en, this message translates to:
  /// **'We’ll use this email to reply to your message'**
  String get supportReplyHint;

  /// Button saving the email and support message directly to Firestore
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get supportMessageSend;

  /// Progress label while Firestore commits a support request
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get supportMessageSending;

  /// Confirmation after Firestore acknowledges the committed support request
  ///
  /// In en, this message translates to:
  /// **'Message sent'**
  String get supportMessageAccepted;

  /// Validation error for an empty support message or one exceeding 2000 characters
  ///
  /// In en, this message translates to:
  /// **'Enter a message of up to 2000 characters'**
  String get supportMessageInvalid;

  /// Short neutral title when the initial support connection check fails
  ///
  /// In en, this message translates to:
  /// **'Couldn’t connect'**
  String get supportConnectionFailed;

  /// Actionable suggestion to check internet access after the support connection check fails
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection'**
  String get supportConnectionHint;

  /// Compact button that retries the support connection check without clearing the form
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get supportConnectionRetry;

  /// Progress label while retrying the support connection check
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get supportConnectionChecking;

  /// Network or timeout failure; the current message remains in the editor
  ///
  /// In en, this message translates to:
  /// **'Could not confirm sending. Your text is still here — please try again'**
  String get supportMessageNetwork;

  /// Error when the ten-minute support request cooldown applies
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please try again a little later'**
  String get supportMessageRateLimited;

  /// Error when Firebase initialization, anonymous authentication or Firestore access is unavailable
  ///
  /// In en, this message translates to:
  /// **'Support is currently unavailable. Your text is still here — please try later'**
  String get supportMessageUnavailable;

  /// Label for the required contact email on the support form
  ///
  /// In en, this message translates to:
  /// **'Email for replies'**
  String get supportEmailLabel;

  /// Example email address in the support email field
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get supportEmailHint;

  /// Validation error for an invalid contact email address
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get supportEmailInvalid;

  /// Explains that one support request is allowed per ten minutes
  ///
  /// In en, this message translates to:
  /// **'You can send one message every 10 minutes'**
  String get supportCooldownHint;

  /// Shows when another support request can be sent after the ten-minute limit
  ///
  /// In en, this message translates to:
  /// **'You can send another message at {time}'**
  String supportCooldownUntil(String time);

  /// Native name of the Japanese interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'日本語'**
  String get languageJapanese;

  /// Native name of the Korean interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'한국어'**
  String get languageKorean;

  /// Native name of the TraditionalChinese interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'繁體中文'**
  String get languageTraditionalChinese;

  /// Native name of the Dutch interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'Nederlands'**
  String get languageDutch;

  /// Native name of the Swedish interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'Svenska'**
  String get languageSwedish;

  /// Native name of the Danish interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'Dansk'**
  String get languageDanish;

  /// Native name of the Czech interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'Čeština'**
  String get languageCzech;

  /// Native name of the Romanian interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'Română'**
  String get languageRomanian;

  /// Native name of the Indonesian interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'Bahasa Indonesia'**
  String get languageIndonesian;

  /// Native name of the Vietnamese interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'Tiếng Việt'**
  String get languageVietnamese;

  /// Native name of the Thai interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'ไทย'**
  String get languageThai;

  /// Native name of the Hindi interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get languageHindi;

  /// Native name of the Arabic interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// Native name of the Hebrew interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'עברית'**
  String get languageHebrew;

  /// Native name of the Hungarian interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'Magyar'**
  String get languageHungarian;

  /// Native name of the Finnish interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'Suomi'**
  String get languageFinnish;

  /// Native name of the Slovak interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'Slovenčina'**
  String get languageSlovak;

  /// Native name of the Slovenian interface language in the language picker.
  ///
  /// In en, this message translates to:
  /// **'Slovenščina'**
  String get languageSlovenian;

  /// Label of the reusable access code field and the subscription row opening its dialog.
  ///
  /// In en, this message translates to:
  /// **'Access code'**
  String get reviewAccessCode;

  /// Button activating access with the entered code.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get reviewAccessActivate;

  /// Button fetching the current access status again.
  ///
  /// In en, this message translates to:
  /// **'Check access'**
  String get reviewAccessCheck;

  /// Button leaving the code-based access session and returning to the previous RevenueCat identity.
  ///
  /// In en, this message translates to:
  /// **'Disconnect access'**
  String get reviewAccessDisconnect;

  /// Message when an access code is accepted but Premium has not been granted.
  ///
  /// In en, this message translates to:
  /// **'Premium access has not been granted yet — check again later'**
  String get reviewAccessMissing;

  /// Confirmation shown only after RevenueCat confirms active Premium access through a code.
  ///
  /// In en, this message translates to:
  /// **'Premium access activated'**
  String get reviewAccessGranted;

  /// Confirmation after disconnecting access granted through a code.
  ///
  /// In en, this message translates to:
  /// **'Access disconnected'**
  String get reviewAccessDisconnected;

  /// Validation error for an empty or incorrect access code.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid access code'**
  String get reviewAccessInvalidCode;

  /// Error when code-based access is unavailable or a store operation is attempted in that session.
  ///
  /// In en, this message translates to:
  /// **'Access codes are unavailable right now'**
  String get reviewAccessUnavailable;

  /// Message preventing an existing Premium user from switching to code-based access.
  ///
  /// In en, this message translates to:
  /// **'Premium is already active — no access code is needed'**
  String get reviewAccessAlreadyPremium;

  /// Companion feature: Home
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get companionHome;

  /// Companion feature: IntroTitle
  ///
  /// In en, this message translates to:
  /// **'A little friend for your finances'**
  String get companionIntroTitle;

  /// Companion feature: IntroDescription
  ///
  /// In en, this message translates to:
  /// **'Track your money, build gentle habits and make a cozy home for your companion'**
  String get companionIntroDescription;

  /// Companion feature: Profile
  ///
  /// In en, this message translates to:
  /// **'Meet your companion'**
  String get companionProfile;

  /// Companion feature: NameHint
  ///
  /// In en, this message translates to:
  /// **'Choose a name, 1–24 characters'**
  String get companionNameHint;

  /// Companion feature: Pet
  ///
  /// In en, this message translates to:
  /// **'Pet your companion'**
  String get companionPet;

  /// Companion feature: Room
  ///
  /// In en, this message translates to:
  /// **'Your room'**
  String get companionRoom;

  /// Companion feature: Decorate
  ///
  /// In en, this message translates to:
  /// **'Decorate'**
  String get companionDecorate;

  /// Companion feature: Plan
  ///
  /// In en, this message translates to:
  /// **'Monthly spending plan'**
  String get companionPlan;

  /// Companion feature: PlanDescription
  ///
  /// In en, this message translates to:
  /// **'Choose a total spending limit for this month'**
  String get companionPlanDescription;

  /// Companion feature: Remaining
  ///
  /// In en, this message translates to:
  /// **'Left in your plan'**
  String get companionRemaining;

  /// Companion feature: BudgetBasis
  ///
  /// In en, this message translates to:
  /// **'Recorded expenses through today · A forecast over 110% of the limit signals a faster pace'**
  String get companionBudgetBasis;

  /// Companion feature: Tasks
  ///
  /// In en, this message translates to:
  /// **'Quests'**
  String get companionTasks;

  /// Companion feature: Daily
  ///
  /// In en, this message translates to:
  /// **'Check in today'**
  String get companionDaily;

  /// Companion feature: DailyDescription
  ///
  /// In en, this message translates to:
  /// **'Check today\'s entries and confirm that everything is recorded'**
  String get companionDailyDescription;

  /// Companion feature: NoActivity
  ///
  /// In en, this message translates to:
  /// **'No transactions today'**
  String get companionNoActivity;

  /// Companion feature: Recorded
  ///
  /// In en, this message translates to:
  /// **'Everything is recorded'**
  String get companionRecorded;

  /// Companion feature: Weekly
  ///
  /// In en, this message translates to:
  /// **'Your weekly review'**
  String get companionWeekly;

  /// Companion feature: WeeklyDescription
  ///
  /// In en, this message translates to:
  /// **'Review last week\'s income, expenses and largest spending category'**
  String get companionWeeklyDescription;

  /// Companion feature: FirstPlan
  ///
  /// In en, this message translates to:
  /// **'Set your first plan'**
  String get companionFirstPlan;

  /// Companion feature: FirstPlanDescription
  ///
  /// In en, this message translates to:
  /// **'Earn one care mark for your first monthly limit'**
  String get companionFirstPlanDescription;

  /// Companion feature: RewardDescription
  ///
  /// In en, this message translates to:
  /// **'Track your finances, care for your pet and complete quests to earn hearts and unlock things for your home'**
  String get companionRewardDescription;

  /// Companion feature: Completed
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get companionCompleted;

  /// Companion feature: Equip
  ///
  /// In en, this message translates to:
  /// **'Place in room'**
  String get companionEquip;

  /// Companion feature: Preview
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get companionPreview;

  /// Companion feature: Remove
  ///
  /// In en, this message translates to:
  /// **'Remove from room'**
  String get companionRemove;

  /// Companion feature: Backup
  ///
  /// In en, this message translates to:
  /// **'Companion backup'**
  String get companionBackup;

  /// Companion feature: BackupDescription
  ///
  /// In en, this message translates to:
  /// **'Pet, room, rewards and monthly limit · Financial records are backed up separately'**
  String get companionBackupDescription;

  /// Companion feature: BackupConfirm
  ///
  /// In en, this message translates to:
  /// **'Replace your companion, room, rewards and monthly limit with this copy? Financial records stay as they are'**
  String get companionBackupConfirm;

  /// Companion feature: WeekCategory
  ///
  /// In en, this message translates to:
  /// **'Largest spending category'**
  String get companionWeekCategory;

  /// Companion feature: ProgressError
  ///
  /// In en, this message translates to:
  /// **'Your companion could not be loaded · Retry or restore a companion backup'**
  String get companionProgressError;

  /// Companion feature: CareMarks
  ///
  /// In en, this message translates to:
  /// **'Care marks: {count}'**
  String companionCareMarks(int count);

  /// Companion feature: UnlockAt
  ///
  /// In en, this message translates to:
  /// **'Care marks needed: {count}'**
  String companionUnlockAt(int count);

  /// Localized companion species label
  ///
  /// In en, this message translates to:
  /// **'{species, select, cat{Cat} dog{Dog} other{Cat}}'**
  String companionSpecies(String species);

  /// Localized companion mood label
  ///
  /// In en, this message translates to:
  /// **'{mood, select, neutral{Set a plan and we will find your rhythm together} calm{Your recorded spending is within the plan} concerned{Spending is moving faster than the plan · Let’s look at it together} joyful{A little care, a little joy — well done} other{Set a plan and we will find your rhythm together}}'**
  String companionMood(String mood);

  /// Localized companion item label
  ///
  /// In en, this message translates to:
  /// **'{item, select, simpleBed{Simple bed} simpleRug{Simple rug} ball{Ball} stripedRug{Striped rug} fern{Fern} wovenBed{Woven bed} garland{Garland} plush{Plush bunny} starWallpaper{Star wallpaper} cloudBed{Cloud bed} moonLamp{Moon lamp} constellation{Constellation} bookStack {Book stack} sunPillow {Sun cushion} flowerVase {Daisy vase} dreamMobile {Dream mobile} leafRug {Leaf rug} patchworkBed {Patchwork bed} other{Simple bed}}'**
  String companionItem(String item);

  /// Current companion level; each ten care hearts raises the level
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String companionLevel(int level);

  /// Button to collect the reward for a completed quest stage
  ///
  /// In en, this message translates to:
  /// **'Claim reward'**
  String get companionClaimReward;

  /// Heading for room items that can be unlocked with more care hearts
  ///
  /// In en, this message translates to:
  /// **'Next rewards'**
  String get companionNextRewards;

  /// Short affectionate speech bubble after touching the pet
  ///
  /// In en, this message translates to:
  /// **'{species, select, cat {Purr!} dog {Woof! Hello} other {Purr!}}'**
  String companionPetReaction(String species);

  /// Explains how financial habits and pet care unlock quest rewards and room items
  ///
  /// In en, this message translates to:
  /// **'Track your finances, care for your pet and complete quests to earn hearts and unlock things for your home'**
  String get companionJourneyDescription;

  /// Current cumulative quest progress relative to the next stage target
  ///
  /// In en, this message translates to:
  /// **'{current} / {target}'**
  String companionQuestProgress(int current, int target);

  /// Quest title and cumulative target; daily habits count once on each distinct calendar date
  ///
  /// In en, this message translates to:
  /// **'{track, select, expenses {Expenses recorded: {target}} income {Income recorded: {target}} recordDays {Days with new records: {target}} dailyReviews {Daily finance reviews: {target}} weeklyReviews {Weekly reviews: {target}} petDays {Days petting your companion: {target}} decorationDays {Days decorating your home: {target}} backupDays {Days saving your progress: {target}} planMonths {Months with a plan: {target}} other {Quests: {target}}}'**
  String companionQuest(String track, int target);

  /// Title and entry button for an isolated Spine animation prototype using the official owl example
  ///
  /// In en, this message translates to:
  /// **'Spine prototype'**
  String get companionSpinePrototype;

  /// Explains the demo owl and the drag-to-turn and tap-to-react interactions
  ///
  /// In en, this message translates to:
  /// **'Spine demo owl: drag across the scene to make it turn, or tap to see its reaction'**
  String get companionSpineHint;

  /// Button to pause the prototype animation
  ///
  /// In en, this message translates to:
  /// **'Pause animation'**
  String get companionAnimationPause;

  /// Button to resume the prototype animation
  ///
  /// In en, this message translates to:
  /// **'Resume animation'**
  String get companionAnimationResume;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'cs',
    'da',
    'de',
    'el',
    'en',
    'es',
    'fi',
    'fr',
    'he',
    'hi',
    'hr',
    'hu',
    'id',
    'it',
    'ja',
    'ko',
    'ms',
    'nb',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sk',
    'sl',
    'sv',
    'th',
    'tr',
    'uk',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ms':
      return AppLocalizationsMs();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sv':
      return AppLocalizationsSv();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
