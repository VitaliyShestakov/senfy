// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get developmentAccessIsActive => 'A fejlesztői hozzáférés aktív';

  @override
  String get moreInsightIntoYourEveryday => 'Több kontroll · Reklámok nélkül';

  @override
  String get preferences => 'Beállítások';

  @override
  String get language => 'Nyelv';

  @override
  String get appearance => 'Megjelenés';

  @override
  String get light => 'Világos';

  @override
  String get dark => 'Sötét';

  @override
  String get system => 'Rendszer';

  @override
  String get currency => 'Pénznem';

  @override
  String get categories => 'Kategóriák';

  @override
  String get personalizeYourTracker => 'Szabd személyre a pénzügyeidet';

  @override
  String get yourData => 'Saját adatok';

  @override
  String get backupCopyLabel => 'Biztonsági másolat';

  @override
  String get backupRestoreLabel => 'Visszaállítás';

  @override
  String get backupStorageWarning =>
      'Az alkalmazás törlése előtt helyezd át a biztonsági másolatot';

  @override
  String get backupStorageHelpTitle => 'Hol található a biztonsági másolat?';

  @override
  String get backupStorageIosTitle => 'iOS-en';

  @override
  String get backupStorageIphoneLocation => 'Fájlok → Az iPhone-omon → Senfy';

  @override
  String get backupStorageAndroidTitle => 'Androidon';

  @override
  String get backupStorageAndroidLocation =>
      'Mentéskor válassz mappát a biztonsági másolatnak';

  @override
  String get backupStorageRemovalTitle => 'Őrizd meg a biztonsági másolatot';

  @override
  String get backupStorageRemovalHint =>
      'Ha iPhone-on törlöd a Senfyt, az alkalmazás mappájában lévő másolatok is törlődnek\n\nElőbb nyisd meg a Fájlokat, és helyezd át a másolatot az iCloud Drive-ra vagy a Senfyn kívüli mappába';

  @override
  String settingsAppVersion(String version) {
    return 'Verzió: $version';
  }

  @override
  String get saveBackup => 'Másolat mentése';

  @override
  String get keepACopyOutsideTheDatabase =>
      'Tarts egy másolatot az adatbázison kívül';

  @override
  String get restoreBackup => 'Adatok visszaállítása';

  @override
  String get replaceDataFromASenfyFile => 'Adatok cseréje egy Senfy-fájlból';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      'iPhone-on a másolatok itt vannak: Fájlok → Az iPhone-omon → Senfy. Az alkalmazás törlése előtt helyezd át őket. Androidon mentéskor válassz célmappát';

  @override
  String get subscription => 'Előfizetés';

  @override
  String get demoModeNoCharges => 'Demómód · Terhelés nélkül';

  @override
  String get restorePurchases => 'Vásárlások visszaállítása';

  @override
  String get availableAfterStoreSetup => 'Az áruház beállítása után érhető el';

  @override
  String get demoModeRealPurchasesAreNotConnected =>
      'Demómód: a valódi vásárlások nincsenek bekötve';

  @override
  String get manageSubscription => 'Előfizetés kezelése';

  @override
  String get noActiveStoreSubscription => 'Nincs aktív áruházi előfizetés';

  @override
  String get thereIsNoStoreSubscriptionToManage =>
      'Demómódban nincs kezelhető áruházi előfizetés';

  @override
  String get developmentTools => 'Fejlesztői eszközök';

  @override
  String get testPremiumAccess => 'Premium-hozzáférés tesztelése';

  @override
  String get developmentAccessNotice =>
      'Csak a DEV környezetben látható. Nem utánoz valódi vásárlást, és nem kerül a biztonsági másolatba';

  @override
  String get free => 'Ingyenes';

  @override
  String get premiumActive => 'Premium aktív';

  @override
  String get premiumExpired => 'Premium lejárt';

  @override
  String get madeForAMoreMindfulEverydayV1 => 'A tudatosabb mindennapokért';

  @override
  String get backupSaved => 'Biztonsági másolat elmentve';

  @override
  String get savingCancelled => 'Mentés megszakítva';

  @override
  String get replaceYourData => 'Lecseréled az adataidat?';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      'Minden tranzakció, kategória, költségkeret és beállítás lecserélődik';

  @override
  String get backupRestoreSaveHint =>
      'Mentsd el a jelenlegi adatokat, hogy később visszaállíthasd őket';

  @override
  String get cancel => 'Mégse';

  @override
  String get replaceWithoutSaving => 'Csere mentés nélkül';

  @override
  String get saveAndRestore => 'Mentés és visszaállítás';

  @override
  String get backupRestored => 'Biztonsági másolat visszaállítva';

  @override
  String get newCategory => 'Új kategória';

  @override
  String get expenses => 'Kiadások';

  @override
  String get income => 'Bevételek';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      'Az ingyenes verzióban 3 aktív saját kategória lehet. Az archivált kategóriák megmaradnak a kimutatásokban';

  @override
  String get archived => 'Archivált';

  @override
  String get builtIn => 'Beépített';

  @override
  String get custom => 'Saját';

  @override
  String get restoreCategory => 'Kategória visszaállítása';

  @override
  String get archiveCategory => 'Kategória archiválása';

  @override
  String get editCategory => 'Kategória szerkesztése';

  @override
  String get name => 'Név';

  @override
  String get expense => 'Kiadás';

  @override
  String get icon => 'IKON';

  @override
  String get color => 'SZÍN';

  @override
  String get color2 => 'Szín';

  @override
  String get enterACategoryName => 'Add meg a kategória nevét';

  @override
  String get saveCategory => 'Kategória mentése';

  @override
  String get changeCurrency => 'Pénznemváltás';

  @override
  String get oneCurrencyAClearPicture => 'Egy pénznem. Tiszta kép';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      'Minden tranzakció és költségkeret az általad megadott egyetlen árfolyammal lesz átszámítva, nem korábbi árfolyamokkal';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd =>
      'Válassz pénznemet a tranzakciókhoz és kimutatásokhoz';

  @override
  String get newCurrency => 'Új pénznem';

  @override
  String get exchangeRate => 'Árfolyam';

  @override
  String get previewConversion => 'Átszámítás előnézete';

  @override
  String get saveCurrency => 'Pénznem mentése';

  @override
  String get beforeAfter => 'Előtte → Utána';

  @override
  String transactionsBudgets(String value1, String value2) {
    return 'Tranzakciók: $value1 · Keretek: $value2';
  }

  @override
  String get budget => 'Költségkeret';

  @override
  String get eachAmountIsRoundedToTheNew =>
      'Minden összeg az új pénznem legkisebb egységére kerekítődik. Előtte kötelező biztonsági másolatot menteni';

  @override
  String get saveBackupConvert => 'Másolat mentése és átszámítás';

  @override
  String get convertAllYourData => 'Minden adat átszámítása?';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      'A tranzakciók és keretek megváltoznak. A visszavonáshoz a kötelező biztonsági másolatot kell visszaállítanod';

  @override
  String get currencyConvertedBackupSaved =>
      'Pénznem átszámítva. Biztonsági másolat elmentve';

  @override
  String get backupCancelledNothingWasChanged =>
      'Másolat mentése megszakítva. Semmi sem változott';

  @override
  String get premiumCategoriesShortTitle => 'Korlátlan kategória';

  @override
  String get analyticsPremiumTitle => 'Több kontroll';

  @override
  String get analyticsPremiumTitleAccent => 'a pénzügyeid felett';

  @override
  String get analyticsPremiumDescription =>
      'A Premium részletes kimutatásokat és havi kiadási terveket ad:';

  @override
  String get analyticsComparisonTitle => 'Időszakok összehasonlítása';

  @override
  String get analyticsComparisonDescription =>
      'Nézd meg a bevételek és kiadások változását hónap, év és kategória szerint';

  @override
  String get analyticsTrendsTitle => 'Éves trendek';

  @override
  String get analyticsTrendsDescription =>
      'Lásd egy grafikonon a legdrágább hónapjaidat';

  @override
  String get savedBudgets => 'Mentett költségkeretek';

  @override
  String get savedBudgetsReadOnly =>
      'A kereteid megmaradtak. Létrehozásukhoz és szerkesztésükhöz Premium kell';

  @override
  String get thisPeriodIsStillInProgress => 'Ez az időszak még tart';

  @override
  String get aBiggerPicture => 'Átfogóbb kép';

  @override
  String get compareMonthsAndYearsSpotChangesBy =>
      'Hasonlíts össze hónapokat és éveket, nézd meg a kategóriák változásait és az éves trendeket';

  @override
  String get yearAtAGlance => 'Az év áttekintése';

  @override
  String get categoryBudgets => 'Kategóriakeretek';

  @override
  String get addBudgetShort => 'Hozzáadás';

  @override
  String get addBudget => 'Keret hozzáadása';

  @override
  String get previousMonth => 'Előző hónap';

  @override
  String get nextMonth => 'Következő hónap';

  @override
  String get spendWithAPlan => 'Költs terv szerint';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS =>
      'Állíts be havi kategórialimiteket, és nézd meg a maradékot a következő vásárlás előtt';

  @override
  String get aPlanStartsHere => 'Itt kezdődik a terv';

  @override
  String get chooseACategoryAndAMonthlySpending =>
      'Válassz kategóriát és havi kiadási limitet';

  @override
  String get createBudget => 'Keret létrehozása';

  @override
  String get previousMonthCopiedExistingLimitsWereKept =>
      'Előző hónap másolva. A meglévő limitek megmaradtak';

  @override
  String get copyPreviousMonth => 'Előző hónap másolása';

  @override
  String get illustrationYourReportsUnlockWithPremium =>
      'Illusztráció · Kimutatások feloldása Premiummal';

  @override
  String get explorePremium => 'Premium megnyitása';

  @override
  String get comparedWithThePreviousPeriod => 'Időszakok összevetése';

  @override
  String get byCategory => 'Kategóriánként';

  @override
  String get analyticsNoPreviousExpenses =>
      'Nem volt kiadás az előző időszakban';

  @override
  String get analyticsNoPreviousIncome =>
      'Nem volt bevétel az előző időszakban';

  @override
  String analyticsAmountIncreased(String amount) {
    return 'Növekedés: $amount';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return 'Csökkenés: $amount';
  }

  @override
  String get analyticsAmountUnchanged => 'Nincs változás';

  @override
  String get noPreviousAmount => 'Nincs korábbi összeg';

  @override
  String overBudgetBy(String value1) {
    return 'Keret túllépése: $value1';
  }

  @override
  String left(String value1) {
    return 'Hátralévő: $value1';
  }

  @override
  String get monthlyBudget => 'Havi költségkeret';

  @override
  String get category => 'Kategória';

  @override
  String get spendingLimit => 'Kiadási limit';

  @override
  String get saveBudget => 'Keret mentése';

  @override
  String get budgetActions => 'Keretműveletek';

  @override
  String get deleteBudget => 'Keret törlése';

  @override
  String get overview => 'Áttekintés';

  @override
  String get transactions => 'Tranzakciók';

  @override
  String get insights => 'Elemzések';

  @override
  String get settings => 'Beállítások';

  @override
  String get storedOnYourDevice => 'Az eszközödön tárolva';

  @override
  String get makeRoomForWhatMatters => 'Adj teret annak, ami fontos';

  @override
  String get everyLittleDetailInOnePlace => 'Minden apró részlet egy helyen';

  @override
  String get understandYourMoneyALittleBetter =>
      'Értsd meg jobban a pénzügyeidet';

  @override
  String get yourMoneyYourPreferences => 'A te pénzed. A te beállításaid';

  @override
  String get recentTransactions => 'Legutóbbi tranzakciók';

  @override
  String get seeAll => 'Összes megtekintése';

  @override
  String get aFreshStart => 'Új kezdet';

  @override
  String get addYourFirstExpenseOrIncomeTo =>
      'Add hozzá az első kiadást vagy bevételt az áttekintéshez';

  @override
  String get addTransaction => 'Tranzakció hozzáadása';

  @override
  String get addExpense => 'Kiadás hozzáadása';

  @override
  String get history => 'Előzmények';

  @override
  String get searchNotes => 'Keresés a jegyzetekben';

  @override
  String get all => 'Összes';

  @override
  String get allCategories => 'Minden kategória';

  @override
  String get applyFilters => 'Alkalmaz';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kategória kiválasztva',
      one: '$count kategória kiválasztva',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => 'Kategóriák törlése a szűrőből';

  @override
  String get nothingHereYet => 'Még nincs itt semmi';

  @override
  String get tryAnotherPeriodOrFilterOrAdd =>
      'Próbálj másik időszakot vagy szűrőt, vagy adj hozzá tranzakciót';

  @override
  String get month => 'Hónap';

  @override
  String get year => 'Év';

  @override
  String get previousPeriod => 'Előző időszak';

  @override
  String get chooseAYear => 'Év kiválasztása';

  @override
  String get nextPeriod => 'Következő időszak';

  @override
  String get currentPeriod => 'Aktuális időszak';

  @override
  String get remainingThisPeriod => 'Hátralévő ebben az időszakban';

  @override
  String get whereItAllGoes => 'Mire megy el a pénz';

  @override
  String get totalSpent => 'ÖSSZES KIADÁS';

  @override
  String categories2(String value1) {
    return '$value1 kategória';
  }

  @override
  String get yourFirstExpenseWillBringThisChart =>
      'Az első kiadásod életre kelti a grafikont';

  @override
  String get newTransaction => 'Új tranzakció';

  @override
  String get editTransaction => 'Tranzakció szerkesztése';

  @override
  String get amount => 'Összeg';

  @override
  String get category2 => 'KATEGÓRIA';

  @override
  String get date => 'Dátum';

  @override
  String get noteOptional => 'Jegyzet (nem kötelező)';

  @override
  String get saveTransaction => 'Tranzakció mentése';

  @override
  String get deleteTransaction => 'Tranzakció törlése';

  @override
  String get deleteAction => 'Törlés';

  @override
  String get deleteTransactionConfirmation =>
      'A tranzakció törlődik az előzményekből, és az időszak összesítése újraszámolódik';

  @override
  String get chooseACategory => 'Válassz kategóriát';

  @override
  String get transactionDeleted => 'Tranzakció törölve';

  @override
  String get undo => 'Visszavonás';

  @override
  String get close => 'Bezárás';

  @override
  String get makeSpaceForEveryPartOfYour =>
      'Adj teret az életed minden részének';

  @override
  String get seeHowYourHabitsChangeOverTime => 'Kövesd a szokásaid változását';

  @override
  String get giveEveryCategoryALittleDirection =>
      'Adj irányt minden kategóriának';

  @override
  String get moreClarityMorePossibilities =>
      'Nagyobb átláthatóság. Több lehetőség';

  @override
  String get unlimitedCustomCategories => 'Korlátlan saját kategória';

  @override
  String get periodComparisonsYearlyTrends =>
      'Időszak-összehasonlítások és éves trendek';

  @override
  String get monthlyCategoryBudgets => 'Havi kategóriakeretek';

  @override
  String get yearly => 'Évente';

  @override
  String get monthly => 'Havonta';

  @override
  String get demo => 'Demó';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      'DEMÓMÓD · Terhelés nélkül\nAz áruházi vásárlások nincsenek bekötve. Az árak a beállítás után jelennek meg';

  @override
  String get demoOnlyNoPaymentWasMadeAnd =>
      'Csak bemutató. Nem történt fizetés, és nem aktiválódott előfizetés';

  @override
  String get previewSubscription => 'Előfizetés előnézete';

  @override
  String get demoModeStoreRestorationIsNotConnected =>
      'Demómód: az áruházi visszaállítás nincs bekötve';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      'Nincs próbaidőszak. A valódi előfizetés-kezelés az áruházi fizetés bekötése után lesz elérhető';

  @override
  String get yourCurrency => 'Saját pénznem';

  @override
  String get letSGetStarted => 'Kezdjük el';

  @override
  String get noRegistrationRequired => 'Nem kell regisztráció';

  @override
  String get appName => 'Senfy';

  @override
  String get continueFree => 'Folytatás ingyen';

  @override
  String get categoryRequired => 'Válassz kategóriát';

  @override
  String get errorAmount => 'Adj meg egy összeget';

  @override
  String get errorPrecision =>
      'A pénznem által támogatott tizedesjegyszámot használd';

  @override
  String get errorRate =>
      'Adj meg pozitív árfolyamot (legfeljebb 12 tizedesjegy)';

  @override
  String get errorBackup =>
      'A biztonsági másolat sérült, vagy nem támogatott formátumú';

  @override
  String get errorStaleConversion =>
      'Az adataid megváltoztak. Nézd meg újra az átszámítás előnézetét';

  @override
  String get errorConversion =>
      'Ellenőrizd az adatokat. Az átszámított összegeknek pozitívnak és a megengedett tartományon belülinek kell lenniük';

  @override
  String get errorBudgetExists =>
      'Ehhez a kategóriához már van keret a kiválasztott hónapban';

  @override
  String get errorBudgetChanged =>
      'A keret megváltozott — nyisd meg újra, és próbáld ismét';

  @override
  String get errorGeneric =>
      'A művelet nem sikerült. A mentett adataid biztonságban vannak. Próbáld újra';

  @override
  String get errorUndo =>
      'Pénznemváltás után nem vonható vissza. Szükség esetén állíts vissza másolatot';

  @override
  String get uiKit => 'UI-készlet';

  @override
  String get uiKitDescription => 'Közös összetevők és dizájntokenek';

  @override
  String get primaryAction => 'Elsődleges művelet';

  @override
  String get secondaryAction => 'Másodlagos művelet';

  @override
  String get inputExample => 'Példabevitel';

  @override
  String get loadingData => 'A pénzügyi napló megnyitása…';

  @override
  String get noActiveCategories =>
      'Tranzakció hozzáadásához állíts vissza egy kategóriát a Beállításokban';

  @override
  String iconColor(int number) {
    return '$number. szín';
  }

  @override
  String get demoPurchaseResult =>
      'Csak bemutató. Nem történt fizetés, és nem aktiválódott előfizetés';

  @override
  String get demoRestoreResult =>
      'Demómód: az áruházi visszaállítás nincs bekötve';

  @override
  String get backupSavedResult => 'Biztonsági másolat elmentve';

  @override
  String get backupCancelledResult => 'Mentés megszakítva';

  @override
  String get backupRestoredResult => 'Biztonsági másolat visszaállítva';

  @override
  String get conversionSavedResult =>
      'Pénznem átszámítva. Biztonsági másolat elmentve';

  @override
  String get conversionCancelledResult =>
      'Másolat mentése megszakítva. Semmi sem változott';

  @override
  String get copiedBudgetsTitle => 'Keretek másolva';

  @override
  String get copiedBudgetsDescription => 'A meglévő limitek megmaradtak';

  @override
  String get copiedBudgetsResult =>
      'Előző hónap másolva. A meglévő limitek megmaradtak';

  @override
  String get categoryExpenseGroceries => 'Élelmiszer';

  @override
  String get categoryExpenseCafe => 'Kávézó és étterem';

  @override
  String get categoryExpenseTransport => 'Közlekedés';

  @override
  String get categoryExpenseHome => 'Otthon és számlák';

  @override
  String get categoryExpenseShopping => 'Vásárlás';

  @override
  String get categoryExpenseHealth => 'Egészség';

  @override
  String get categoryExpenseFun => 'Szórakozás';

  @override
  String get categoryExpenseEducation => 'Oktatás';

  @override
  String get categoryExpenseTravel => 'Utazás';

  @override
  String get categoryExpenseOther => 'Egyéb';

  @override
  String get categoryIncomeSalary => 'Fizetés';

  @override
  String get categoryIncomeFreelance => 'Szabadúszó munka';

  @override
  String get categoryIncomeGift => 'Ajándékok';

  @override
  String get categoryIncomeInvestments => 'Befektetések';

  @override
  String get categoryIncomeOther => 'Egyéb bevételek';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kategória',
      one: '$count kategória',
      zero: 'Nincsenek kategóriák',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => 'Folytatás';

  @override
  String get senfyPremium => 'Senfy Premium';

  @override
  String get couldNotOpenYourData => 'Az adatok nem nyithatók meg';

  @override
  String get yourDatabaseHasNotBeenResetRetry =>
      'Az adatbázisod nem lett alaphelyzetbe állítva. Próbáld újra megnyitni';

  @override
  String get retry => 'Újrapróbálás';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return 'Keret · $category';
  }

  @override
  String get searchCategories => 'Kategóriák keresése';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => 'Keresés törlése';

  @override
  String get noMatchingCategories => 'Nincs megfelelő kategória';

  @override
  String get tryAnotherCategoryQuery =>
      'Próbálj másik nevet, vagy töröld a keresést';

  @override
  String get resetFilters => 'Alaphelyzet';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tranzakció',
      one: '$count tranzakció',
      zero: 'Nincsenek tranzakciók',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode => 'Tesztmód · Nincs valódi terhelés';

  @override
  String get subscriptionUnknown => 'Az előfizetés állapota nem érhető el';

  @override
  String get subscriptionNetwork =>
      'Nem sikerült csatlakozni az előfizetési szolgáltatáshoz — ellenőrizd a kapcsolatot, és próbáld újra';

  @override
  String get subscriptionConfiguration =>
      'A vásárlás nincs beállítva ehhez az alkalmazásverzióhoz';

  @override
  String get subscriptionUnavailable =>
      'Az előfizetési csomagok nem érhetők el — próbáld később';

  @override
  String get subscriptionNotAllowed =>
      'Az áruház nem tudta befejezni a vásárlást — ellenőrizd a fiók- és fizetési beállításokat';

  @override
  String get subscriptionUnsupported =>
      'Az előfizetés iOS- és Android-alkalmazásokban érhető el';

  @override
  String get subscriptionBusy => 'Már folyamatban van egy előfizetési művelet';

  @override
  String get subscriptionError =>
      'Az előfizetési művelet nem sikerült — próbáld újra';

  @override
  String get subscriptionPurchased => 'Premium-hozzáférés aktiválva';

  @override
  String get subscriptionPurchaseThankYou =>
      'Köszönjük az előfizetésedet!\nHa észrevételed vagy fejlesztési ötleted van, bármikor írhatsz az ügyfélszolgálatnak';

  @override
  String get subscriptionRestored => 'Premium-hozzáférés visszaállítva';

  @override
  String get subscriptionNothingToRestore =>
      'Nem található aktív Premium-vásárlás';

  @override
  String get subscriptionPending =>
      'A fizetés jóváhagyásra vár — a Premium a megerősítés után aktiválódik';

  @override
  String get subscriptionEntitlementMissing =>
      'A vásárlás sikerült, de a Premium nem érhető el — próbáld visszaállítani a vásárlásokat';

  @override
  String get subscriptionRestoreDescription =>
      'Korábbi vásárlások hozzáférésének visszaállítása';

  @override
  String subscriptionRenewsOn(String date) {
    return 'Megújulás: $date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return 'Hozzáférés eddig: $date';
  }

  @override
  String get weekly => 'Hetente';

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
  String get historyFiltersTitle => 'Szűrők';

  @override
  String get currentLanguage => 'Aktuális nyelv';

  @override
  String get searchLanguages => 'Nyelvek keresése';

  @override
  String get noMatchingLanguages => 'Nem található nyelv';

  @override
  String get tryAnotherLanguageQuery => 'Próbálj másik nevet vagy nyelvkódot';

  @override
  String get chooseAMonth => 'Hónap kiválasztása';

  @override
  String get pickerDone => 'Kész';

  @override
  String undoSecondsRemaining(int seconds) {
    return 'Visszavonás még $seconds mp-ig';
  }

  @override
  String get currentMonth => 'Ez a hónap';

  @override
  String get currentYear => 'Ez az év';

  @override
  String get returnToCurrentMonth => 'Vissza ehhez a hónaphoz';

  @override
  String get returnToCurrentYear => 'Vissza ehhez az évhez';

  @override
  String get searchCurrencies => 'Pénznemkód vagy jel';

  @override
  String get noMatchingCurrencies => 'Nem található pénznem';

  @override
  String get tryAnotherCurrencyQuery => 'Próbálj másik pénznemkódot vagy jelet';

  @override
  String get premiumAdFreeTitle => 'Reklámmentes';

  @override
  String get premiumAdFreeDescription =>
      'A Premium eltávolítja a reklámokat az egész alkalmazásból';

  @override
  String get addTransactionDiscoveryMessage =>
      'Kiadás vagy bevétel? Rögzítsd néhány koppintással';

  @override
  String get onboardingQuickStartTitle => 'Az első tranzakciód 3 lépésben';

  @override
  String onboardingStartStep(String buttonLabel) {
    return 'Koppints lent a(z) „$buttonLabel” gombra';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return 'A(z) „$overviewLabel” képernyőn koppints az alsó középső + gombra';
  }

  @override
  String get onboardingSaveStep =>
      'Adj meg összeget, válassz kategóriát, és mentsd a tranzakciót';

  @override
  String get discoveryOverviewMessage =>
      'Nézd meg a maradékot és azt, mire megy el a pénzed';

  @override
  String get discoveryHistoryMessage =>
      'Minden tranzakció kéznél, kereséssel és szűrőkkel';

  @override
  String get discoveryAnalyticsMessage =>
      'Kövesd a kiadásokat, és tervezz kereteket Premiummal';

  @override
  String get discoverySettingsMessage =>
      'Szabd személyre a Senfyt, és készíts biztonsági másolatot';

  @override
  String get discoveryNext => 'Tovább';

  @override
  String get discoveryBack => 'Vissza';

  @override
  String get discoverySkip => 'Kihagyás';

  @override
  String get discoveryDone => 'Kész';

  @override
  String discoveryStepProgress(int current, int total) {
    return '$current/$total';
  }

  @override
  String categoryFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kategória',
      one: '$count kategória',
    );
    return '$_temp0';
  }

  @override
  String get categoryArchiveTitle => 'Kategóriaarchívum';

  @override
  String categoryArchiveCount(int count) {
    return 'Archívum ($count)';
  }

  @override
  String get categoryArchiveDescription =>
      'Új tranzakciónál ezek a kategóriák rejtve vannak, de megmaradnak az előzményekben és kimutatásokban';

  @override
  String get categoryArchiveEmpty => 'Még nincs archivált kategória';

  @override
  String get categoryArchiveEmptyDescription =>
      'Az ilyen típusú kategóriák archiválás után itt jelennek meg';

  @override
  String get categoryListEmptyDescription =>
      'A + gombbal adj hozzá kategóriát, vagy állíts vissza egyet az archívumból';

  @override
  String get categoryArchivedResult => 'Kategória archiválva';

  @override
  String get categoryRestoredResult => 'Kategória visszaállítva a listába';

  @override
  String get premiumUnlimitedCategoriesTitle => 'Korlátlan saját kategória';

  @override
  String get premiumUnlimitedCategoriesDescription =>
      'Hozz létre annyi kiadási és bevételi kategóriát, amennyire szükséged van';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Legfeljebb $limit saját kategória',
      one: 'Legfeljebb $limit saját kategória',
    );
    return '$_temp0';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return 'Felhasználva: $used/$limit';
  }

  @override
  String get customCategoryLimitDescription =>
      'Alapverzió: közös limit a kiadásokra és bevételekre; az archivált kategóriák nem számítanak bele';

  @override
  String get expenseAdded => 'Kiadás hozzáadva';

  @override
  String get incomeAdded => 'Bevétel hozzáadva';

  @override
  String get keepTransaction => 'Megtartás';

  @override
  String get categoryAdded => 'Kategória hozzáadva';

  @override
  String get transactionUpdated => 'Tranzakció frissítve';

  @override
  String get transactionNoteLabel => 'Jegyzet';

  @override
  String get optionalFieldHint => 'Nem kötelező';

  @override
  String get deleteAmountDigit => 'Utolsó karakter törlése';

  @override
  String get clearAmount => 'Hosszan nyomva az összeg törlése';

  @override
  String transactionDateToday(String date) {
    return 'Ma, $date';
  }

  @override
  String get noAvailableCategories => 'Nincs elérhető kategória';

  @override
  String get manageCategoriesHint =>
      'Adj hozzá kategóriát, vagy állíts vissza egyet az archívumból a Beállításokban';

  @override
  String get saveNote => 'Jegyzet mentése';

  @override
  String get welcomeHeadline => 'Tudd, mire\nmegy el a pénzed';

  @override
  String get welcomeDescription => 'Bevételek, kiadások és egyenleg egy helyen';

  @override
  String get welcomePrivacy => 'A bejegyzéseid az eszközödön tárolódnak';

  @override
  String get addTransactionNote => 'Jegyzet hozzáadása';

  @override
  String get transactionActions => 'Tranzakcióműveletek';

  @override
  String get adsPrivacySubtitle => 'Adatvédelem';

  @override
  String get adsPrivacyTitle => 'Hirdetési beállítások';

  @override
  String get adsPrivacyUnavailable =>
      'A hirdetési beállítások nem nyithatók meg. Próbáld később';

  @override
  String get privacyPolicy => 'Adatvédelmi irányelvek';

  @override
  String get termsOfUse => 'Felhasználási feltételek';

  @override
  String get legalSectionTitle => 'Jogi információk';

  @override
  String get legalDocumentPendingTitle => 'A dokumentum készül';

  @override
  String get legalDocumentPendingBody =>
      'A nyilvános dokumentum a megjelenés előtt kerül ide. Ez a felület tesztelésére szolgáló helyőrző';

  @override
  String get subscriptionBillingDisclosure =>
      'Az előfizetés automatikusan megújul, amíg az áruház beállításaiban le nem mondod. Az alkalmazás törlése nem mondja le az előfizetést';

  @override
  String get adsSectionTitle => 'Hirdetések';

  @override
  String get adsPrivacyNotRequired =>
      'A Google jelenleg nem kér adatvédelmi választási űrlapot ehhez az eszközhöz';

  @override
  String get externalLinkUnavailable =>
      'A hivatkozás nem nyitható meg. Próbáld később';

  @override
  String get currentSubscriptionPlan => 'Aktuális csomag';

  @override
  String get upgradeToPremium => 'Váltás Premiumra';

  @override
  String get contactSupport => 'Kapcsolat az ügyfélszolgálattal';

  @override
  String get cancelSubscription => 'Előfizetés lemondása';

  @override
  String get aboutApp => 'Az alkalmazásról';

  @override
  String get additionalSettings => 'Továbbiak';

  @override
  String get supportMessageIntro => 'Írd meg, mi történt vagy min javíthatnánk';

  @override
  String get supportMessageHint => 'Az üzeneted';

  @override
  String get supportReplyHint =>
      'Ezen az e-mail-címen válaszolunk az üzenetedre';

  @override
  String get supportMessageSend => 'Üzenet küldése';

  @override
  String get supportMessageSending => 'Küldés…';

  @override
  String get supportMessageAccepted => 'Üzenet elküldve';

  @override
  String get supportMessageInvalid => 'Legfeljebb 2000 karakteres üzenetet írj';

  @override
  String get supportConnectionFailed => 'Nem sikerült csatlakozni';

  @override
  String get supportConnectionHint => 'Ellenőrizd az internetkapcsolatot';

  @override
  String get supportConnectionRetry => 'Próbáld újra';

  @override
  String get supportConnectionChecking => 'Csatlakozás…';

  @override
  String get supportMessageNetwork =>
      'A küldés nem erősíthető meg. A szöveged megmaradt — próbáld újra';

  @override
  String get supportMessageRateLimited =>
      'Túl sok kérés. Próbáld kicsit később';

  @override
  String get supportMessageUnavailable =>
      'Az ügyfélszolgálat most nem érhető el. A szöveged megmaradt — próbáld később';

  @override
  String get supportEmailLabel => 'E-mail-cím a válaszhoz';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => 'Adj meg érvényes e-mail-címet';

  @override
  String get supportCooldownHint => '10 percenként egy üzenetet küldhetsz';

  @override
  String supportCooldownUntil(String time) {
    return 'Újabb üzenetet küldhetsz ekkor: $time';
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
  String get reviewAccessCode => 'Hozzáférési kód';

  @override
  String get reviewAccessActivate => 'Aktiválás';

  @override
  String get reviewAccessCheck => 'Hozzáférés ellenőrzése';

  @override
  String get reviewAccessDisconnect => 'Hozzáférés kikapcsolása';

  @override
  String get reviewAccessMissing =>
      'A Premium-hozzáférés még nincs megadva — ellenőrizd újra később';

  @override
  String get reviewAccessGranted => 'A Premium-hozzáférés aktiválva';

  @override
  String get reviewAccessDisconnected => 'A hozzáférés kikapcsolva';

  @override
  String get reviewAccessInvalidCode => 'Adj meg érvényes hozzáférési kódot';

  @override
  String get reviewAccessUnavailable =>
      'A hozzáférési kódok jelenleg nem használhatók';

  @override
  String get reviewAccessAlreadyPremium =>
      'A Premium már aktív — nincs szükség hozzáférési kódra';

  @override
  String get companionHome => 'Otthon';

  @override
  String get companionIntroTitle => 'Egy kis barát a pénzügyeidhez';

  @override
  String get companionIntroDescription =>
      'Kövesd a pénzed, alakíts ki jó szokásokat, és teremts meghitt otthont társadnak';

  @override
  String get companionProfile => 'Ismerd meg társad';

  @override
  String get companionNameHint => 'Válassz 1–24 karakteres nevet';

  @override
  String get companionPet => 'Simogasd meg társad';

  @override
  String get companionRoom => 'A szobád';

  @override
  String get companionDecorate => 'Berendezés';

  @override
  String get companionPlan => 'Havi kiadási terv';

  @override
  String get companionPlanDescription =>
      'Állíts be teljes kiadási keretet erre a hónapra';

  @override
  String get companionRemaining => 'A tervből maradt';

  @override
  String get companionBudgetBasis =>
      'A máig rögzített kiadások alapján · A keret 110%-át meghaladó előrejelzés gyorsabb ütemet jelez';

  @override
  String get companionTasks => 'Feladatok';

  @override
  String get companionDaily => 'Mai áttekintés';

  @override
  String get companionDailyDescription =>
      'Ellenőrizd a mai tételeket, és erősítsd meg, hogy minden rögzítve van';

  @override
  String get companionNoActivity => 'Ma nem volt tranzakció';

  @override
  String get companionRecorded => 'Minden rögzítve';

  @override
  String get companionWeekly => 'Heti áttekintés';

  @override
  String get companionWeeklyDescription =>
      'Nézd át a múlt heti bevételeket, kiadásokat és a legnagyobb kategóriát';

  @override
  String get companionFirstPlan => 'Első terv készítése';

  @override
  String get companionFirstPlanDescription =>
      'Az első havi keret egy gondoskodáspontot ad';

  @override
  String get companionRewardDescription =>
      'Rögzítsd pénzügyeidet, gondoskodj kedvencedről és teljesíts feladatokat, hogy szíveket és új otthoni tárgyakat szerezz';

  @override
  String get companionCompleted => 'Kész';

  @override
  String get companionEquip => 'Elhelyezés a szobában';

  @override
  String get companionPreview => 'Előnézet';

  @override
  String get companionRemove => 'Eltávolítás a szobából';

  @override
  String get companionBackup => 'A társ biztonsági mentése';

  @override
  String get companionBackupDescription =>
      'Társ, szoba, jutalmak és havi keret · A pénzügyi adatokról külön mentés készül';

  @override
  String get companionBackupConfirm =>
      'Lecseréled a társat, szobát, jutalmakat és keretet erre a másolatra? A pénzügyi adatok megmaradnak';

  @override
  String get companionWeekCategory => 'Legnagyobb kiadási kategória';

  @override
  String get companionProgressError =>
      'A társ nem tölthető be · Próbáld újra, vagy állítsd vissza a mentését';

  @override
  String companionCareMarks(int count) {
    return 'Gondoskodáspontok: $count';
  }

  @override
  String companionUnlockAt(int count) {
    return 'Szükséges pontok: $count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Macska',
      'dog': 'Kutya',
      'other': 'Macska',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': 'Készítsünk tervet, és találjuk meg együtt a ritmusod',
      'calm': 'A rögzített kiadások a terven belül vannak',
      'concerned': 'A kiadások gyorsabbak a tervnél · Nézzük át együtt',
      'joyful': 'Egy kis gondoskodás, egy kis öröm — ügyes vagy',
      'other': 'Készítsünk tervet, és találjuk meg együtt a ritmusod',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': 'Egyszerű fekhely',
      'simpleRug': 'Egyszerű szőnyeg',
      'ball': 'Labda',
      'stripedRug': 'Csíkos szőnyeg',
      'fern': 'Páfrány',
      'wovenBed': 'Fonott fekhely',
      'garland': 'Girland',
      'plush': 'Plüssnyuszi',
      'starWallpaper': 'Csillagos tapéta',
      'cloudBed': 'Felhőfekhely',
      'moonLamp': 'Holdlámpa',
      'constellation': 'Csillagkép',
      'bookStack': 'Könyvhalom',
      'sunPillow': 'Nappárna',
      'flowerVase': 'Százszorszépváza',
      'dreamMobile': 'Álomforgó',
      'leafRug': 'Levélszőnyeg',
      'patchworkBed': 'Patchwork fekhely',
      'other': 'Egyszerű fekhely',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return '$level. szint';
  }

  @override
  String get companionClaimReward => 'Jutalom átvétele';

  @override
  String get companionNextRewards => 'Következő jutalmak';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Doromb!',
      'dog': 'Vau! Szia',
      'other': 'Doromb!',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription =>
      'Rögzítsd pénzügyeidet, gondoskodj kedvencedről és teljesíts feladatokat, hogy szíveket és új otthoni tárgyakat szerezz';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': 'Rögzített kiadások: $target',
      'income': 'Rögzített bevételek: $target',
      'recordDays': 'Új bejegyzésekkel töltött napok: $target',
      'dailyReviews': 'Napi pénzügyi áttekintések: $target',
      'weeklyReviews': 'Heti áttekintések: $target',
      'petDays': 'Simogatással töltött napok: $target',
      'decorationDays': 'Lakberendezési napok: $target',
      'backupDays': 'Mentéssel töltött napok: $target',
      'planMonths': 'Tervezett hónapok: $target',
      'other': 'Feladatok: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'Spine-prototípus';

  @override
  String get companionSpineHint =>
      'Spine bemutatóbagoly: húzd végig az ujjad a jeleneten, hogy megforduljon, vagy koppints a reakciójához';

  @override
  String get companionAnimationPause => 'Animáció szüneteltetése';

  @override
  String get companionAnimationResume => 'Animáció folytatása';
}
