// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get developmentAccessIsActive => 'Udvikleradgang er aktiv';

  @override
  String get moreInsightIntoYourEveryday => 'Mere kontrol · Ingen reklamer';

  @override
  String get preferences => 'Præferencer';

  @override
  String get language => 'Sprog';

  @override
  String get appearance => 'Udseende';

  @override
  String get light => 'Lyst';

  @override
  String get dark => 'Mørkt';

  @override
  String get system => 'System';

  @override
  String get currency => 'Valuta';

  @override
  String get categories => 'Kategorier';

  @override
  String get personalizeYourTracker => 'Tilpas din økonomidagbog';

  @override
  String get yourData => 'Dine data';

  @override
  String get backupCopyLabel => 'Sikkerhedskopi';

  @override
  String get backupRestoreLabel => 'Gendan';

  @override
  String get backupStorageWarning =>
      'Flyt din sikkerhedskopi, før du sletter appen';

  @override
  String get backupStorageHelpTitle => 'Hvor gemmes sikkerhedskopien?';

  @override
  String get backupStorageIosTitle => 'På iOS';

  @override
  String get backupStorageIphoneLocation => 'Arkiver → På min iPhone → Senfy';

  @override
  String get backupStorageAndroidTitle => 'På Android';

  @override
  String get backupStorageAndroidLocation =>
      'Vælg en mappe, når du gemmer din sikkerhedskopi';

  @override
  String get backupStorageRemovalTitle => 'Opbevar sikkerhedskopien sikkert';

  @override
  String get backupStorageRemovalHint =>
      'Når du sletter Senfy på iPhone, slettes også sikkerhedskopier i appens mappe\n\nÅbn først Arkiver, og flyt kopien til iCloud Drive eller en mappe uden for Senfy';

  @override
  String settingsAppVersion(String version) {
    return 'Version $version';
  }

  @override
  String get saveBackup => 'Gem en kopi';

  @override
  String get keepACopyOutsideTheDatabase => 'Gem en kopi uden for databasen';

  @override
  String get restoreBackup => 'Gendan data';

  @override
  String get replaceDataFromASenfyFile => 'Erstat data med en Senfy-fil';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      'På iPhone ligger kopier i Arkiver → På min iPhone → Senfy. Flyt dem, før du sletter appen. På Android vælger du placering, når du gemmer';

  @override
  String get subscription => 'Abonnement';

  @override
  String get demoModeNoCharges => 'Demotilstand · Ingen betaling';

  @override
  String get restorePurchases => 'Gendan køb';

  @override
  String get availableAfterStoreSetup => 'Tilgængelig efter opsætning af butik';

  @override
  String get demoModeRealPurchasesAreNotConnected =>
      'Demotilstand: rigtige køb er ikke tilsluttet';

  @override
  String get manageSubscription => 'Administrer abonnement';

  @override
  String get noActiveStoreSubscription => 'Intet aktivt butiksabonnement';

  @override
  String get thereIsNoStoreSubscriptionToManage =>
      'Der er intet butiksabonnement at administrere i demotilstand';

  @override
  String get developmentTools => 'Udviklerværktøjer';

  @override
  String get testPremiumAccess => 'Test Premium-adgang';

  @override
  String get developmentAccessNotice =>
      'Vises kun i DEV-miljøet. Simulerer ikke et rigtigt køb og indgår ikke i sikkerhedskopier';

  @override
  String get free => 'Gratis';

  @override
  String get premiumActive => 'Premium er aktivt';

  @override
  String get premiumExpired => 'Premium er udløbet';

  @override
  String get madeForAMoreMindfulEverydayV1 => 'Til en mere bevidst hverdag';

  @override
  String get backupSaved => 'Sikkerhedskopi gemt';

  @override
  String get savingCancelled => 'Lagring annulleret';

  @override
  String get replaceYourData => 'Erstat dine data?';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      'Alle transaktioner, kategorier, budgetter og indstillinger erstattes';

  @override
  String get backupRestoreSaveHint =>
      'Gem en kopi af dine nuværende data, så du kan gendanne dem senere';

  @override
  String get cancel => 'Annuller';

  @override
  String get replaceWithoutSaving => 'Erstat uden at gemme';

  @override
  String get saveAndRestore => 'Gem og gendan';

  @override
  String get backupRestored => 'Sikkerhedskopi gendannet';

  @override
  String get newCategory => 'Ny kategori';

  @override
  String get expenses => 'Udgifter';

  @override
  String get income => 'Indtægter';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      'Gratisversionen har 3 aktive egne kategorier. Arkiverede kategorier forbliver i rapporterne';

  @override
  String get archived => 'Arkiveret';

  @override
  String get builtIn => 'Indbygget';

  @override
  String get custom => 'Egen';

  @override
  String get restoreCategory => 'Gendan kategori';

  @override
  String get archiveCategory => 'Arkivér kategori';

  @override
  String get editCategory => 'Rediger kategori';

  @override
  String get name => 'Navn';

  @override
  String get expense => 'Udgift';

  @override
  String get icon => 'IKON';

  @override
  String get color => 'FARVE';

  @override
  String get color2 => 'Farve';

  @override
  String get enterACategoryName => 'Angiv et kategorinavn';

  @override
  String get saveCategory => 'Gem kategori';

  @override
  String get changeCurrency => 'Skift valuta';

  @override
  String get oneCurrencyAClearPicture => 'Én valuta. Tydeligt overblik';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      'Alle transaktioner og budgetter omregnes med én kurs, du angiver, ikke med historiske kurser';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd =>
      'Vælg valuta til dine transaktioner og rapporter';

  @override
  String get newCurrency => 'Ny valuta';

  @override
  String get exchangeRate => 'Valutakurs';

  @override
  String get previewConversion => 'Se omregning';

  @override
  String get saveCurrency => 'Gem valuta';

  @override
  String get beforeAfter => 'Før → Efter';

  @override
  String transactionsBudgets(String value1, String value2) {
    return 'Transaktioner: $value1 · Budgetter: $value2';
  }

  @override
  String get budget => 'Budget';

  @override
  String get eachAmountIsRoundedToTheNew =>
      'Hvert beløb afrundes til den nye valutas mindste enhed. Gem først en sikkerhedskopi';

  @override
  String get saveBackupConvert => 'Gem kopi og omregn';

  @override
  String get convertAllYourData => 'Omregn alle dine data?';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      'Transaktioner og budgetter ændres. Gendan den påkrævede sikkerhedskopi for at fortryde senere';

  @override
  String get currencyConvertedBackupSaved =>
      'Valuta omregnet. Sikkerhedskopi gemt';

  @override
  String get backupCancelledNothingWasChanged =>
      'Sikkerhedskopiering annulleret. Intet blev ændret';

  @override
  String get premiumCategoriesShortTitle => 'Ubegrænsede kategorier';

  @override
  String get analyticsPremiumTitle => 'Mere kontrol';

  @override
  String get analyticsPremiumTitleAccent => 'over din økonomi';

  @override
  String get analyticsPremiumDescription =>
      'Premium giver detaljerede rapporter og månedlige forbrugsplaner:';

  @override
  String get analyticsComparisonTitle => 'Sammenlign perioder';

  @override
  String get analyticsComparisonDescription =>
      'Se ændringer i indtægter og udgifter pr. måned, år og kategori';

  @override
  String get analyticsTrendsTitle => 'Årlige tendenser';

  @override
  String get analyticsTrendsDescription =>
      'Se dine dyreste måneder i ét diagram';

  @override
  String get savedBudgets => 'Gemte budgetter';

  @override
  String get savedBudgetsReadOnly =>
      'Dine budgetter er bevaret. Oprettelse og redigering kræver Premium';

  @override
  String get thisPeriodIsStillInProgress => 'Denne periode er stadig i gang';

  @override
  String get aBiggerPicture => 'Et større overblik';

  @override
  String get compareMonthsAndYearsSpotChangesBy =>
      'Sammenlign måneder og år, se ændringer pr. kategori, og udforsk årlige tendenser';

  @override
  String get yearAtAGlance => 'Året i overblik';

  @override
  String get categoryBudgets => 'Kategoribudgetter';

  @override
  String get addBudgetShort => 'Tilføj';

  @override
  String get addBudget => 'Tilføj budget';

  @override
  String get previousMonth => 'Forrige måned';

  @override
  String get nextMonth => 'Næste måned';

  @override
  String get spendWithAPlan => 'Brug penge med en plan';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS =>
      'Sæt månedlige grænser pr. kategori, og se hvad der er tilbage før næste køb';

  @override
  String get aPlanStartsHere => 'Her starter planen';

  @override
  String get chooseACategoryAndAMonthlySpending =>
      'Vælg en kategori og en månedlig forbrugsgrænse';

  @override
  String get createBudget => 'Opret budget';

  @override
  String get previousMonthCopiedExistingLimitsWereKept =>
      'Forrige måned kopieret. Eksisterende grænser bevaret';

  @override
  String get copyPreviousMonth => 'Kopiér forrige måned';

  @override
  String get illustrationYourReportsUnlockWithPremium =>
      'Illustration · Lås rapporter op med Premium';

  @override
  String get explorePremium => 'Åbn Premium';

  @override
  String get comparedWithThePreviousPeriod => 'Periodesammenligning';

  @override
  String get byCategory => 'Efter kategori';

  @override
  String get analyticsNoPreviousExpenses => 'Ingen udgifter i forrige periode';

  @override
  String get analyticsNoPreviousIncome => 'Ingen indtægter i forrige periode';

  @override
  String analyticsAmountIncreased(String amount) {
    return '$amount mere';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return '$amount mindre';
  }

  @override
  String get analyticsAmountUnchanged => 'Ingen ændring';

  @override
  String get noPreviousAmount => 'Intet tidligere beløb';

  @override
  String overBudgetBy(String value1) {
    return '$value1 over budget';
  }

  @override
  String left(String value1) {
    return '$value1 tilbage';
  }

  @override
  String get monthlyBudget => 'Månedsbudget';

  @override
  String get category => 'Kategori';

  @override
  String get spendingLimit => 'Forbrugsgrænse';

  @override
  String get saveBudget => 'Gem budget';

  @override
  String get budgetActions => 'Budgethandlinger';

  @override
  String get deleteBudget => 'Slet budget';

  @override
  String get overview => 'Overblik';

  @override
  String get transactions => 'Transaktioner';

  @override
  String get insights => 'Indsigt';

  @override
  String get settings => 'Indstillinger';

  @override
  String get storedOnYourDevice => 'Gemt på din enhed';

  @override
  String get makeRoomForWhatMatters => 'Giv plads til det vigtige';

  @override
  String get everyLittleDetailInOnePlace => 'Alle detaljer samlet ét sted';

  @override
  String get understandYourMoneyALittleBetter => 'Forstå dine penge bedre';

  @override
  String get yourMoneyYourPreferences => 'Dine penge. Dine præferencer';

  @override
  String get recentTransactions => 'Seneste transaktioner';

  @override
  String get seeAll => 'Se alle';

  @override
  String get aFreshStart => 'En frisk start';

  @override
  String get addYourFirstExpenseOrIncomeTo =>
      'Tilføj din første udgift eller indtægt for at få overblik';

  @override
  String get addTransaction => 'Tilføj transaktion';

  @override
  String get addExpense => 'Tilføj udgift';

  @override
  String get history => 'Historik';

  @override
  String get searchNotes => 'Søg i noter';

  @override
  String get all => 'Alle';

  @override
  String get allCategories => 'Alle kategorier';

  @override
  String get applyFilters => 'Anvend';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kategorier valgt',
      one: '$count kategori valgt',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => 'Ryd kategorier';

  @override
  String get nothingHereYet => 'Her er endnu ikke noget';

  @override
  String get tryAnotherPeriodOrFilterOrAdd =>
      'Prøv en anden periode eller et andet filter, eller tilføj en transaktion';

  @override
  String get month => 'Måned';

  @override
  String get year => 'År';

  @override
  String get previousPeriod => 'Forrige periode';

  @override
  String get chooseAYear => 'Vælg år';

  @override
  String get nextPeriod => 'Næste periode';

  @override
  String get currentPeriod => 'Aktuel periode';

  @override
  String get remainingThisPeriod => 'Tilbage i denne periode';

  @override
  String get whereItAllGoes => 'Hvor pengene går hen';

  @override
  String get totalSpent => 'SAMLEDE UDGIFTER';

  @override
  String categories2(String value1) {
    return '$value1 kategorier';
  }

  @override
  String get yourFirstExpenseWillBringThisChart =>
      'Din første udgift giver liv til diagrammet';

  @override
  String get newTransaction => 'Ny transaktion';

  @override
  String get editTransaction => 'Rediger transaktion';

  @override
  String get amount => 'Beløb';

  @override
  String get category2 => 'KATEGORI';

  @override
  String get date => 'Dato';

  @override
  String get noteOptional => 'Note (valgfri)';

  @override
  String get saveTransaction => 'Gem transaktion';

  @override
  String get deleteTransaction => 'Slet transaktion';

  @override
  String get deleteAction => 'Slet';

  @override
  String get deleteTransactionConfirmation =>
      'Transaktionen fjernes fra historikken, og periodens summer genberegnes';

  @override
  String get chooseACategory => 'Vælg kategori';

  @override
  String get transactionDeleted => 'Transaktion slettet';

  @override
  String get undo => 'Fortryd';

  @override
  String get close => 'Luk';

  @override
  String get makeSpaceForEveryPartOfYour =>
      'Giv plads til alle dele af dit liv';

  @override
  String get seeHowYourHabitsChangeOverTime =>
      'Se dine vaner ændre sig over tid';

  @override
  String get giveEveryCategoryALittleDirection =>
      'Giv hver kategori lidt retning';

  @override
  String get moreClarityMorePossibilities => 'Mere klarhed. Flere muligheder';

  @override
  String get unlimitedCustomCategories => 'Ubegrænsede egne kategorier';

  @override
  String get periodComparisonsYearlyTrends =>
      'Periodesammenligninger og årlige tendenser';

  @override
  String get monthlyCategoryBudgets => 'Månedlige kategoribudgetter';

  @override
  String get yearly => 'Årligt';

  @override
  String get monthly => 'Månedligt';

  @override
  String get demo => 'Demo';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      'DEMOTILSTAND · Ingen betaling\nButikskøb er ikke tilsluttet. Priser vises efter opsætning';

  @override
  String get demoOnlyNoPaymentWasMadeAnd =>
      'Kun en demo. Ingen betaling er foretaget, og intet abonnement er aktiveret';

  @override
  String get previewSubscription => 'Se abonnement';

  @override
  String get demoModeStoreRestorationIsNotConnected =>
      'Demotilstand: gendannelse af butikskøb er ikke tilsluttet';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      'Ingen prøveperiode. Rigtig administration bliver tilgængelig, når butiksbetalinger tilsluttes';

  @override
  String get yourCurrency => 'Din valuta';

  @override
  String get letSGetStarted => 'Kom i gang';

  @override
  String get noRegistrationRequired => 'Ingen registrering nødvendig';

  @override
  String get appName => 'Senfy';

  @override
  String get continueFree => 'Fortsæt gratis';

  @override
  String get categoryRequired => 'Vælg kategori';

  @override
  String get errorAmount => 'Angiv et beløb';

  @override
  String get errorPrecision =>
      'Brug det antal decimaler, som valutaen understøtter';

  @override
  String get errorRate => 'Angiv en positiv valutakurs (højst 12 decimaler)';

  @override
  String get errorBackup =>
      'Sikkerhedskopien er beskadiget eller har et ikke-understøttet format';

  @override
  String get errorStaleConversion => 'Dine data er ændret. Se omregningen igen';

  @override
  String get errorConversion =>
      'Kontrollér dine data. Omregnede beløb skal være positive og inden for grænserne';

  @override
  String get errorBudgetExists =>
      'Der findes allerede et budget for kategorien i den valgte måned';

  @override
  String get errorBudgetChanged =>
      'Budgettet er ændret — åbn det igen, og prøv på ny';

  @override
  String get errorGeneric =>
      'Handlingen kunne ikke gennemføres. Dine gemte data er sikre. Prøv igen';

  @override
  String get errorUndo =>
      'Kan ikke fortryde efter valutaskift. Gendan en sikkerhedskopi om nødvendigt';

  @override
  String get uiKit => 'UI-kit';

  @override
  String get uiKitDescription => 'Fælles komponenter og designtokens';

  @override
  String get primaryAction => 'Primær handling';

  @override
  String get secondaryAction => 'Sekundær handling';

  @override
  String get inputExample => 'Eksempel på input';

  @override
  String get loadingData => 'Åbner din økonomidagbog…';

  @override
  String get noActiveCategories =>
      'Gendan en kategori i Indstillinger for at tilføje en transaktion';

  @override
  String iconColor(int number) {
    return 'Farve $number';
  }

  @override
  String get demoPurchaseResult =>
      'Kun en demo. Ingen betaling er foretaget, og intet abonnement er aktiveret';

  @override
  String get demoRestoreResult =>
      'Demotilstand: gendannelse af butikskøb er ikke tilsluttet';

  @override
  String get backupSavedResult => 'Sikkerhedskopi gemt';

  @override
  String get backupCancelledResult => 'Lagring annulleret';

  @override
  String get backupRestoredResult => 'Sikkerhedskopi gendannet';

  @override
  String get conversionSavedResult => 'Valuta omregnet. Sikkerhedskopi gemt';

  @override
  String get conversionCancelledResult =>
      'Sikkerhedskopiering annulleret. Intet blev ændret';

  @override
  String get copiedBudgetsTitle => 'Budgetter kopieret';

  @override
  String get copiedBudgetsDescription => 'Eksisterende grænser bevaret';

  @override
  String get copiedBudgetsResult =>
      'Forrige måned kopieret. Eksisterende grænser bevaret';

  @override
  String get categoryExpenseGroceries => 'Dagligvarer';

  @override
  String get categoryExpenseCafe => 'Café og restaurant';

  @override
  String get categoryExpenseTransport => 'Transport';

  @override
  String get categoryExpenseHome => 'Bolig og regninger';

  @override
  String get categoryExpenseShopping => 'Shopping';

  @override
  String get categoryExpenseHealth => 'Sundhed';

  @override
  String get categoryExpenseFun => 'Underholdning';

  @override
  String get categoryExpenseEducation => 'Uddannelse';

  @override
  String get categoryExpenseTravel => 'Rejser';

  @override
  String get categoryExpenseOther => 'Andet';

  @override
  String get categoryIncomeSalary => 'Løn';

  @override
  String get categoryIncomeFreelance => 'Freelance';

  @override
  String get categoryIncomeGift => 'Gaver';

  @override
  String get categoryIncomeInvestments => 'Investeringer';

  @override
  String get categoryIncomeOther => 'Andre indtægter';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kategorier',
      one: '$count kategori',
      zero: 'Ingen kategorier',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => 'Fortsæt';

  @override
  String get senfyPremium => 'Senfy Premium';

  @override
  String get couldNotOpenYourData => 'Dine data kunne ikke åbnes';

  @override
  String get yourDatabaseHasNotBeenResetRetry =>
      'Databasen er ikke nulstillet. Prøv at åbne den igen';

  @override
  String get retry => 'Prøv igen';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return 'Budget · $category';
  }

  @override
  String get searchCategories => 'Søg kategorier';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => 'Ryd søgning';

  @override
  String get noMatchingCategories => 'Ingen matchende kategorier';

  @override
  String get tryAnotherCategoryQuery =>
      'Prøv et andet navn, eller ryd søgningen';

  @override
  String get resetFilters => 'Nulstil';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaktioner',
      one: '$count transaktion',
      zero: 'Ingen transaktioner',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode => 'Testtilstand · Ingen rigtige betalinger';

  @override
  String get subscriptionUnknown => 'Abonnementsstatus er ikke tilgængelig';

  @override
  String get subscriptionNetwork =>
      'Kunne ikke forbinde til abonnementstjenesten — kontrollér forbindelsen, og prøv igen';

  @override
  String get subscriptionConfiguration =>
      'Køb er ikke konfigureret til denne appversion';

  @override
  String get subscriptionUnavailable =>
      'Abonnementer er ikke tilgængelige — prøv igen senere';

  @override
  String get subscriptionNotAllowed =>
      'Butikken kunne ikke gennemføre købet — kontrollér konto- og betalingsindstillinger';

  @override
  String get subscriptionUnsupported =>
      'Abonnementer findes i apps til iOS og Android';

  @override
  String get subscriptionBusy => 'En abonnementshandling er allerede i gang';

  @override
  String get subscriptionError =>
      'Abonnementshandlingen mislykkedes — prøv igen';

  @override
  String get subscriptionPurchased => 'Premium-adgang aktiveret';

  @override
  String get subscriptionPurchaseThankYou =>
      'Tak for dit abonnement!\nDu er altid velkommen til at kontakte support med feedback om appen eller forslag til forbedringer';

  @override
  String get subscriptionRestored => 'Premium-adgang gendannet';

  @override
  String get subscriptionNothingToRestore => 'Intet aktivt Premium-køb fundet';

  @override
  String get subscriptionPending =>
      'Betaling afventer godkendelse — Premium aktiveres efter bekræftelse';

  @override
  String get subscriptionEntitlementMissing =>
      'Købet er gennemført, men Premium er ikke tilgængeligt — prøv at gendanne køb';

  @override
  String get subscriptionRestoreDescription =>
      'Gendan adgang fra tidligere køb';

  @override
  String subscriptionRenewsOn(String date) {
    return 'Fornyes den $date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return 'Adgang indtil $date';
  }

  @override
  String get weekly => 'Ugentligt';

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
  String get historyFiltersTitle => 'Filtre';

  @override
  String get currentLanguage => 'Aktuelt sprog';

  @override
  String get searchLanguages => 'Søg sprog';

  @override
  String get noMatchingLanguages => 'Ingen sprog fundet';

  @override
  String get tryAnotherLanguageQuery =>
      'Prøv et andet navn eller en anden sprogkode';

  @override
  String get chooseAMonth => 'Vælg måned';

  @override
  String get pickerDone => 'Færdig';

  @override
  String undoSecondsRemaining(int seconds) {
    return 'Fortryd er tilgængelig i $seconds s';
  }

  @override
  String get currentMonth => 'Denne måned';

  @override
  String get currentYear => 'Dette år';

  @override
  String get returnToCurrentMonth => 'Tilbage til denne måned';

  @override
  String get returnToCurrentYear => 'Tilbage til dette år';

  @override
  String get searchCurrencies => 'Valutakode eller symbol';

  @override
  String get noMatchingCurrencies => 'Ingen valutaer fundet';

  @override
  String get tryAnotherCurrencyQuery =>
      'Prøv en anden valutakode eller et andet symbol';

  @override
  String get premiumAdFreeTitle => 'Uden reklamer';

  @override
  String get premiumAdFreeDescription =>
      'Premium fjerner reklamer i hele appen';

  @override
  String get addTransactionDiscoveryMessage =>
      'En udgift eller indtægt? Registrer den med et par tryk';

  @override
  String get onboardingQuickStartTitle => 'Din første transaktion i 3 trin';

  @override
  String onboardingStartStep(String buttonLabel) {
    return 'Tryk på ”$buttonLabel” nedenfor';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return 'På skærmen ”$overviewLabel” trykker du på + nederst i midten';
  }

  @override
  String get onboardingSaveStep =>
      'Angiv et beløb, vælg en kategori, og gem transaktionen';

  @override
  String get discoveryOverviewMessage =>
      'Se hvad der er tilbage, og hvor pengene går hen';

  @override
  String get discoveryHistoryMessage =>
      'Alle transaktioner lige ved hånden med søgning og filtre';

  @override
  String get discoveryAnalyticsMessage =>
      'Følg dine udgifter, og planlæg budgetter med Premium';

  @override
  String get discoverySettingsMessage =>
      'Tilpas Senfy, og sikkerhedskopiér dine data';

  @override
  String get discoveryNext => 'Næste';

  @override
  String get discoveryBack => 'Tilbage';

  @override
  String get discoverySkip => 'Spring over';

  @override
  String get discoveryDone => 'Færdig';

  @override
  String discoveryStepProgress(int current, int total) {
    return '$current af $total';
  }

  @override
  String categoryFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kategorier',
      one: '$count kategori',
    );
    return '$_temp0';
  }

  @override
  String get categoryArchiveTitle => 'Kategoriarkiv';

  @override
  String categoryArchiveCount(int count) {
    return 'Arkiv ($count)';
  }

  @override
  String get categoryArchiveDescription =>
      'Disse kategorier skjules, når du tilføjer transaktioner, men bevares i historik og rapporter';

  @override
  String get categoryArchiveEmpty => 'Ingen arkiverede kategorier endnu';

  @override
  String get categoryArchiveEmptyDescription =>
      'Kategorier af denne type vises her, når du arkiverer dem';

  @override
  String get categoryListEmptyDescription =>
      'Brug + til at tilføje en kategori, eller gendan en fra arkivet';

  @override
  String get categoryArchivedResult => 'Kategori arkiveret';

  @override
  String get categoryRestoredResult => 'Kategori gendannet til listen';

  @override
  String get premiumUnlimitedCategoriesTitle => 'Ubegrænsede egne kategorier';

  @override
  String get premiumUnlimitedCategoriesDescription =>
      'Opret så mange udgifts- og indtægtskategorier, du har brug for';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Op til $limit egne kategorier',
      one: 'Op til $limit egen kategori',
    );
    return '$_temp0';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return 'Brugt: $used af $limit';
  }

  @override
  String get customCategoryLimitDescription =>
      'Basisversion: én fælles grænse for udgifter og indtægter; arkiverede kategorier tæller ikke med';

  @override
  String get expenseAdded => 'Udgift tilføjet';

  @override
  String get incomeAdded => 'Indtægt tilføjet';

  @override
  String get keepTransaction => 'Behold';

  @override
  String get categoryAdded => 'Kategori tilføjet';

  @override
  String get transactionUpdated => 'Transaktion opdateret';

  @override
  String get transactionNoteLabel => 'Note';

  @override
  String get optionalFieldHint => 'Valgfri';

  @override
  String get deleteAmountDigit => 'Slet sidste tegn';

  @override
  String get clearAmount => 'Hold inde for at rydde beløbet';

  @override
  String transactionDateToday(String date) {
    return 'I dag, $date';
  }

  @override
  String get noAvailableCategories => 'Ingen kategorier tilgængelige';

  @override
  String get manageCategoriesHint =>
      'Tilføj en kategori, eller gendan en fra arkivet i Indstillinger';

  @override
  String get saveNote => 'Gem note';

  @override
  String get welcomeHeadline => 'Vid hvor\ndine penge går hen';

  @override
  String get welcomeDescription =>
      'Indtægter, udgifter og saldo samlet ét sted';

  @override
  String get welcomePrivacy => 'Dine registreringer gemmes på din enhed';

  @override
  String get addTransactionNote => 'Tilføj note';

  @override
  String get transactionActions => 'Transaktionshandlinger';

  @override
  String get adsPrivacySubtitle => 'Privatliv';

  @override
  String get adsPrivacyTitle => 'Annonceindstillinger';

  @override
  String get adsPrivacyUnavailable =>
      'Kunne ikke åbne annonceindstillingerne. Prøv igen senere';

  @override
  String get privacyPolicy => 'Privatlivspolitik';

  @override
  String get termsOfUse => 'Brugsvilkår';

  @override
  String get legalSectionTitle => 'Juridisk';

  @override
  String get legalDocumentPendingTitle => 'Dokument under udarbejdelse';

  @override
  String get legalDocumentPendingBody =>
      'Det offentlige dokument vises her før udgivelsen. Dette er en pladsholder til test af grænsefladen';

  @override
  String get subscriptionBillingDisclosure =>
      'Abonnementer fornys automatisk, indtil du opsiger dem i butikkens indstillinger. Sletning af appen opsiger ikke abonnementet';

  @override
  String get adsSectionTitle => 'Reklamer';

  @override
  String get adsPrivacyNotRequired =>
      'Google kræver i øjeblikket ikke en formular til privatlivsvalg på denne enhed';

  @override
  String get externalLinkUnavailable =>
      'Kunne ikke åbne linket. Prøv igen senere';

  @override
  String get currentSubscriptionPlan => 'Aktuel plan';

  @override
  String get upgradeToPremium => 'Opgrader til Premium';

  @override
  String get contactSupport => 'Kontakt support';

  @override
  String get cancelSubscription => 'Opsig abonnement';

  @override
  String get aboutApp => 'Om appen';

  @override
  String get additionalSettings => 'Mere';

  @override
  String get supportMessageIntro =>
      'Fortæl os, hvad der skete, eller hvad vi kan forbedre';

  @override
  String get supportMessageHint => 'Din besked';

  @override
  String get supportReplyHint =>
      'Vi bruger denne e-mailadresse til at svare på din besked';

  @override
  String get supportMessageSend => 'Send besked';

  @override
  String get supportMessageSending => 'Sender…';

  @override
  String get supportMessageAccepted => 'Besked sendt';

  @override
  String get supportMessageInvalid => 'Skriv en besked på højst 2000 tegn';

  @override
  String get supportConnectionFailed => 'Kunne ikke forbinde';

  @override
  String get supportConnectionHint => 'Kontrollér din internetforbindelse';

  @override
  String get supportConnectionRetry => 'Prøv igen';

  @override
  String get supportConnectionChecking => 'Forbinder…';

  @override
  String get supportMessageNetwork =>
      'Afsendelsen kunne ikke bekræftes. Din tekst er bevaret — prøv igen';

  @override
  String get supportMessageRateLimited =>
      'For mange anmodninger. Prøv igen om lidt';

  @override
  String get supportMessageUnavailable =>
      'Support er ikke tilgængelig lige nu. Din tekst er bevaret — prøv senere';

  @override
  String get supportEmailLabel => 'E-mail til svar';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => 'Angiv en gyldig e-mailadresse';

  @override
  String get supportCooldownHint => 'Du kan sende én besked hvert 10. minut';

  @override
  String supportCooldownUntil(String time) {
    return 'Du kan sende en ny besked kl. $time';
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
  String get reviewAccessCode => 'Adgangskode';

  @override
  String get reviewAccessActivate => 'Aktivér';

  @override
  String get reviewAccessCheck => 'Kontrollér adgang';

  @override
  String get reviewAccessDisconnect => 'Afslut demoadgang';

  @override
  String get reviewAccessMissing =>
      'Premium-adgang er endnu ikke tildelt — prøv igen senere';

  @override
  String get reviewAccessGranted => 'Premium-adgang aktiveret';

  @override
  String get reviewAccessDisconnected => 'Adgang afsluttet';

  @override
  String get reviewAccessInvalidCode => 'Indtast en gyldig adgangskode';

  @override
  String get reviewAccessUnavailable =>
      'Adgangskoder er ikke tilgængelige lige nu';

  @override
  String get reviewAccessAlreadyPremium =>
      'Premium er allerede aktivt — en adgangskode er ikke nødvendig';

  @override
  String get companionHome => 'Hjem';

  @override
  String get companionIntroTitle => 'En lille ven til din økonomi';

  @override
  String get companionIntroDescription =>
      'Hold styr på pengene, opbyg gode vaner og skab et hyggeligt hjem til din ven';

  @override
  String get companionProfile => 'Mød din ven';

  @override
  String get companionNameHint => 'Vælg et navn på 1–24 tegn';

  @override
  String get companionPet => 'Kæl for din ven';

  @override
  String get companionRoom => 'Dit værelse';

  @override
  String get companionDecorate => 'Indret';

  @override
  String get companionPlan => 'Månedlig udgiftsplan';

  @override
  String get companionPlanDescription =>
      'Sæt en samlet udgiftsgrænse for denne måned';

  @override
  String get companionRemaining => 'Tilbage i planen';

  @override
  String get companionBudgetBasis =>
      'Registrerede udgifter til i dag · En prognose over 110% af grænsen viser højere tempo';

  @override
  String get companionTasks => 'Opgaver';

  @override
  String get companionDaily => 'Gennemgå dagen';

  @override
  String get companionDailyDescription =>
      'Tjek dagens poster, og bekræft at alt er registreret';

  @override
  String get companionNoActivity => 'Ingen transaktioner i dag';

  @override
  String get companionRecorded => 'Alt er registreret';

  @override
  String get companionWeekly => 'Din ugegennemgang';

  @override
  String get companionWeeklyDescription =>
      'Se sidste uges indtægter, udgifter og største udgiftskategori';

  @override
  String get companionFirstPlan => 'Lav din første plan';

  @override
  String get companionFirstPlanDescription =>
      'Din første månedsgrænse giver ét omsorgspoint';

  @override
  String get companionRewardDescription =>
      'Registrer din økonomi, pas dit kæledyr og løs opgaver for at få hjerter og låse op for ting til hjemmet';

  @override
  String get companionCompleted => 'Fuldført';

  @override
  String get companionEquip => 'Placer i værelset';

  @override
  String get companionPreview => 'Forhåndsvisning';

  @override
  String get companionRemove => 'Fjern fra værelset';

  @override
  String get companionBackup => 'Sikkerhedskopi af din ven';

  @override
  String get companionBackupDescription =>
      'Ven, værelse, belønninger og månedsgrænse · Økonomiske data gemmes separat';

  @override
  String get companionBackupConfirm =>
      'Erstat ven, værelse, belønninger og grænse med denne kopi? Økonomiske data bevares';

  @override
  String get companionWeekCategory => 'Største udgiftskategori';

  @override
  String get companionProgressError =>
      'Vennen kunne ikke indlæses · Prøv igen, eller gendan sikkerhedskopien';

  @override
  String companionCareMarks(int count) {
    return 'Omsorgspoint: $count';
  }

  @override
  String companionUnlockAt(int count) {
    return 'Nødvendige point: $count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Kat',
      'dog': 'Hund',
      'other': 'Kat',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': 'Lav en plan, så finder vi din rytme sammen',
      'calm': 'Dine registrerede udgifter følger planen',
      'concerned': 'Udgifterne går hurtigere end planen · Lad os se sammen',
      'joyful': 'Lidt omsorg, lidt glæde — godt gået',
      'other': 'Lav en plan, så finder vi din rytme sammen',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': 'Enkel seng',
      'simpleRug': 'Enkelt tæppe',
      'ball': 'Bold',
      'stripedRug': 'Stribet tæppe',
      'fern': 'Bregne',
      'wovenBed': 'Flettet seng',
      'garland': 'Guirlande',
      'plush': 'Bamsekanin',
      'starWallpaper': 'Stjernetapet',
      'cloudBed': 'Skyseng',
      'moonLamp': 'Månelampe',
      'constellation': 'Stjernebillede',
      'bookStack': 'Bogstak',
      'sunPillow': 'Solpude',
      'flowerVase': 'Vase med margueritter',
      'dreamMobile': 'Drømmeuro',
      'leafRug': 'Bladtæppe',
      'patchworkBed': 'Patchworkseng',
      'other': 'Enkel seng',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return 'Niveau $level';
  }

  @override
  String get companionClaimReward => 'Hent belønning';

  @override
  String get companionNextRewards => 'Næste belønninger';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Spind!',
      'dog': 'Vuf! Hej',
      'other': 'Spind!',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription =>
      'Registrer din økonomi, pas dit kæledyr og løs opgaver for at få hjerter og låse op for ting til hjemmet';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': 'Registrerede udgifter: $target',
      'income': 'Registrerede indtægter: $target',
      'recordDays': 'Dage med nye poster: $target',
      'dailyReviews': 'Daglige økonomitjek: $target',
      'weeklyReviews': 'Ugentlige overblik: $target',
      'petDays': 'Dage med kæleri: $target',
      'decorationDays': 'Dage med indretning: $target',
      'backupDays': 'Dage med gemt fremskridt: $target',
      'planMonths': 'Måneder med en plan: $target',
      'other': 'Opgaver: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'Spine-prototype';

  @override
  String get companionSpineHint =>
      'Spine-demougle: træk hen over scenen for at få den til at dreje, eller tryk for at se dens reaktion';

  @override
  String get companionAnimationPause => 'Sæt animation på pause';

  @override
  String get companionAnimationResume => 'Fortsæt animation';
}
