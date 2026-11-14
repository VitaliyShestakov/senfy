// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get developmentAccessIsActive =>
      'Kehittäjän käyttöoikeus on aktiivinen';

  @override
  String get moreInsightIntoYourEveryday => 'Enemmän hallintaa · Ei mainoksia';

  @override
  String get preferences => 'Omat asetukset';

  @override
  String get language => 'Kieli';

  @override
  String get appearance => 'Ulkoasu';

  @override
  String get light => 'Vaalea';

  @override
  String get dark => 'Tumma';

  @override
  String get system => 'Järjestelmä';

  @override
  String get currency => 'Valuutta';

  @override
  String get categories => 'Luokat';

  @override
  String get personalizeYourTracker => 'Muokkaa talousseurannasta omannäköinen';

  @override
  String get yourData => 'Omat tiedot';

  @override
  String get backupCopyLabel => 'Varmuuskopio';

  @override
  String get backupRestoreLabel => 'Palauta';

  @override
  String get backupStorageWarning =>
      'Siirrä varmuuskopio muualle ennen sovelluksen poistamista';

  @override
  String get backupStorageHelpTitle => 'Mihin varmuuskopio tallennetaan?';

  @override
  String get backupStorageIosTitle => 'iOS-laitteella';

  @override
  String get backupStorageIphoneLocation =>
      'Tiedostot → Omassa iPhonessa → Senfy';

  @override
  String get backupStorageAndroidTitle => 'Android-laitteella';

  @override
  String get backupStorageAndroidLocation =>
      'Valitse kansio, kun tallennat varmuuskopion';

  @override
  String get backupStorageRemovalTitle => 'Pidä varmuuskopio tallessa';

  @override
  String get backupStorageRemovalHint =>
      'Senfyn poistaminen iPhonesta poistaa myös sovelluksen kansiossa olevat varmuuskopiot\n\nAvaa ensin Tiedostot ja siirrä kopio iCloud Driveen tai Senfyn ulkopuoliseen kansioon';

  @override
  String settingsAppVersion(String version) {
    return 'Versio $version';
  }

  @override
  String get saveBackup => 'Tallenna kopio';

  @override
  String get keepACopyOutsideTheDatabase =>
      'Säilytä kopio tietokannan ulkopuolella';

  @override
  String get restoreBackup => 'Palauta tiedot';

  @override
  String get replaceDataFromASenfyFile => 'Korvaa tiedot Senfy-tiedostolla';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      'iPhonessa kopiot ovat kohdassa Tiedostot → Omassa iPhonessa → Senfy. Siirrä ne muualle ennen sovelluksen poistamista. Androidissa valitset tallennuspaikan';

  @override
  String get subscription => 'Tilaus';

  @override
  String get demoModeNoCharges => 'Esittelytila · Ei veloituksia';

  @override
  String get restorePurchases => 'Palauta ostot';

  @override
  String get availableAfterStoreSetup =>
      'Saatavilla kaupan määrityksen jälkeen';

  @override
  String get demoModeRealPurchasesAreNotConnected =>
      'Esittelytila: oikeita ostoja ei ole yhdistetty';

  @override
  String get manageSubscription => 'Hallitse tilausta';

  @override
  String get noActiveStoreSubscription => 'Ei aktiivista kaupan tilausta';

  @override
  String get thereIsNoStoreSubscriptionToManage =>
      'Esittelytilassa ei ole hallittavaa kaupan tilausta';

  @override
  String get developmentTools => 'Kehittäjän työkalut';

  @override
  String get testPremiumAccess => 'Testaa Premium-käyttöoikeutta';

  @override
  String get developmentAccessNotice =>
      'Näkyy vain DEV-ympäristössä. Ei jäljittele oikeaa ostoa eikä sisälly varmuuskopioihin';

  @override
  String get free => 'Maksuton';

  @override
  String get premiumActive => 'Premium aktiivinen';

  @override
  String get premiumExpired => 'Premium päättynyt';

  @override
  String get madeForAMoreMindfulEverydayV1 => 'Tietoisempaan arkeen';

  @override
  String get backupSaved => 'Varmuuskopio tallennettu';

  @override
  String get savingCancelled => 'Tallennus peruttu';

  @override
  String get replaceYourData => 'Korvataanko tietosi?';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      'Kaikki tapahtumat, luokat, budjetit ja asetukset korvataan';

  @override
  String get backupRestoreSaveHint =>
      'Tallenna nykyisistä tiedoista kopio, jotta voit palauttaa ne myöhemmin';

  @override
  String get cancel => 'Peru';

  @override
  String get replaceWithoutSaving => 'Korvaa tallentamatta';

  @override
  String get saveAndRestore => 'Tallenna ja palauta';

  @override
  String get backupRestored => 'Varmuuskopio palautettu';

  @override
  String get newCategory => 'Uusi luokka';

  @override
  String get expenses => 'Menot';

  @override
  String get income => 'Tulot';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      'Maksuton versio sisältää 3 aktiivista omaa luokkaa. Arkistoidut luokat säilyvät raporteissa';

  @override
  String get archived => 'Arkistoitu';

  @override
  String get builtIn => 'Valmis';

  @override
  String get custom => 'Oma';

  @override
  String get restoreCategory => 'Palauta luokka';

  @override
  String get archiveCategory => 'Arkistoi luokka';

  @override
  String get editCategory => 'Muokkaa luokkaa';

  @override
  String get name => 'Nimi';

  @override
  String get expense => 'Meno';

  @override
  String get icon => 'KUVAKE';

  @override
  String get color => 'VÄRI';

  @override
  String get color2 => 'Väri';

  @override
  String get enterACategoryName => 'Anna luokan nimi';

  @override
  String get saveCategory => 'Tallenna luokka';

  @override
  String get changeCurrency => 'Vaihda valuutta';

  @override
  String get oneCurrencyAClearPicture => 'Yksi valuutta. Selkeä kokonaiskuva';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      'Kaikki tapahtumat ja budjetit muunnetaan yhdellä antamallasi kurssilla, ei historiallisilla kursseilla';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd =>
      'Valitse tapahtumien ja raporttien valuutta';

  @override
  String get newCurrency => 'Uusi valuutta';

  @override
  String get exchangeRate => 'Vaihtokurssi';

  @override
  String get previewConversion => 'Esikatsele muunnos';

  @override
  String get saveCurrency => 'Tallenna valuutta';

  @override
  String get beforeAfter => 'Ennen → Jälkeen';

  @override
  String transactionsBudgets(String value1, String value2) {
    return 'Tapahtumat: $value1 · Budjetit: $value2';
  }

  @override
  String get budget => 'Budjetti';

  @override
  String get eachAmountIsRoundedToTheNew =>
      'Jokainen summa pyöristetään uuden valuutan pienimpään yksikköön. Varmuuskopio on tallennettava ennen muunnosta';

  @override
  String get saveBackupConvert => 'Tallenna kopio ja muunna';

  @override
  String get convertAllYourData => 'Muunna kaikki tietosi?';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      'Tapahtumat ja budjetit muuttuvat. Voit perua muutoksen palauttamalla pakollisen varmuuskopion';

  @override
  String get currencyConvertedBackupSaved =>
      'Valuutta muunnettu. Varmuuskopio tallennettu';

  @override
  String get backupCancelledNothingWasChanged =>
      'Varmuuskopiointi peruttu. Mitään ei muutettu';

  @override
  String get premiumCategoriesShortTitle => 'Rajattomasti luokkia';

  @override
  String get analyticsPremiumTitle => 'Enemmän hallintaa';

  @override
  String get analyticsPremiumTitleAccent => 'omaan talouteesi';

  @override
  String get analyticsPremiumDescription =>
      'Premium avaa tarkat raportit ja kuukausittaiset menosuunnitelmat:';

  @override
  String get analyticsComparisonTitle => 'Vertaa ajanjaksoja';

  @override
  String get analyticsComparisonDescription =>
      'Katso tulojen ja menojen muutokset kuukausittain, vuosittain ja luokittain';

  @override
  String get analyticsTrendsTitle => 'Vuotuiset trendit';

  @override
  String get analyticsTrendsDescription =>
      'Näe kalleimmat kuukaudet yhdestä kaaviosta';

  @override
  String get savedBudgets => 'Tallennetut budjetit';

  @override
  String get savedBudgetsReadOnly =>
      'Budjettisi ovat tallella. Luominen ja muokkaaminen vaativat Premiumin';

  @override
  String get thisPeriodIsStillInProgress => 'Tämä ajanjakso on vielä kesken';

  @override
  String get aBiggerPicture => 'Laajempi kokonaiskuva';

  @override
  String get compareMonthsAndYearsSpotChangesBy =>
      'Vertaa kuukausia ja vuosia, tarkastele luokkien muutoksia ja tutki vuositrendejä';

  @override
  String get yearAtAGlance => 'Vuosi yhdellä silmäyksellä';

  @override
  String get categoryBudgets => 'Luokkakohtaiset budjetit';

  @override
  String get addBudgetShort => 'Lisää';

  @override
  String get addBudget => 'Lisää budjetti';

  @override
  String get previousMonth => 'Edellinen kuukausi';

  @override
  String get nextMonth => 'Seuraava kuukausi';

  @override
  String get spendWithAPlan => 'Käytä rahaa suunnitelmallisesti';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS =>
      'Aseta luokkien kuukausirajat ja näe jäljellä oleva summa ennen seuraavaa ostosta';

  @override
  String get aPlanStartsHere => 'Suunnitelma alkaa tästä';

  @override
  String get chooseACategoryAndAMonthlySpending =>
      'Valitse luokka ja kuukausittainen menoraja';

  @override
  String get createBudget => 'Luo budjetti';

  @override
  String get previousMonthCopiedExistingLimitsWereKept =>
      'Edellinen kuukausi kopioitu. Nykyiset rajat säilytettiin';

  @override
  String get copyPreviousMonth => 'Kopioi edellinen kuukausi';

  @override
  String get illustrationYourReportsUnlockWithPremium =>
      'Kuvitus · Avaa raportit Premiumilla';

  @override
  String get explorePremium => 'Avaa Premium';

  @override
  String get comparedWithThePreviousPeriod => 'Ajanjaksojen vertailu';

  @override
  String get byCategory => 'Luokittain';

  @override
  String get analyticsNoPreviousExpenses =>
      'Ei menoja edellisellä ajanjaksolla';

  @override
  String get analyticsNoPreviousIncome => 'Ei tuloja edellisellä ajanjaksolla';

  @override
  String analyticsAmountIncreased(String amount) {
    return '$amount enemmän';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return '$amount vähemmän';
  }

  @override
  String get analyticsAmountUnchanged => 'Ei muutosta';

  @override
  String get noPreviousAmount => 'Ei aiempaa summaa';

  @override
  String overBudgetBy(String value1) {
    return 'Budjetti ylittynyt: $value1';
  }

  @override
  String left(String value1) {
    return 'Jäljellä $value1';
  }

  @override
  String get monthlyBudget => 'Kuukausibudjetti';

  @override
  String get category => 'Luokka';

  @override
  String get spendingLimit => 'Menoraja';

  @override
  String get saveBudget => 'Tallenna budjetti';

  @override
  String get budgetActions => 'Budjettitoiminnot';

  @override
  String get deleteBudget => 'Poista budjetti';

  @override
  String get overview => 'Yleiskuva';

  @override
  String get transactions => 'Tapahtumat';

  @override
  String get insights => 'Analyysit';

  @override
  String get settings => 'Asetukset';

  @override
  String get storedOnYourDevice => 'Tallennetaan laitteellesi';

  @override
  String get makeRoomForWhatMatters => 'Anna tilaa tärkeälle';

  @override
  String get everyLittleDetailInOnePlace =>
      'Kaikki yksityiskohdat yhdessä paikassa';

  @override
  String get understandYourMoneyALittleBetter =>
      'Ymmärrä rahankäyttöäsi paremmin';

  @override
  String get yourMoneyYourPreferences => 'Omat rahat. Omat asetukset';

  @override
  String get recentTransactions => 'Viimeisimmät tapahtumat';

  @override
  String get seeAll => 'Näytä kaikki';

  @override
  String get aFreshStart => 'Uusi alku';

  @override
  String get addYourFirstExpenseOrIncomeTo =>
      'Lisää ensimmäinen meno tai tulo nähdäksesi taloutesi yhdellä silmäyksellä';

  @override
  String get addTransaction => 'Lisää tapahtuma';

  @override
  String get addExpense => 'Lisää meno';

  @override
  String get history => 'Historia';

  @override
  String get searchNotes => 'Hae muistiinpanoista';

  @override
  String get all => 'Kaikki';

  @override
  String get allCategories => 'Kaikki luokat';

  @override
  String get applyFilters => 'Käytä';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count luokkaa valittu',
      one: '$count luokka valittu',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => 'Tyhjennä luokat';

  @override
  String get nothingHereYet => 'Ei vielä mitään';

  @override
  String get tryAnotherPeriodOrFilterOrAdd =>
      'Kokeile toista ajanjaksoa tai suodatinta tai lisää tapahtuma';

  @override
  String get month => 'Kuukausi';

  @override
  String get year => 'Vuosi';

  @override
  String get previousPeriod => 'Edellinen ajanjakso';

  @override
  String get chooseAYear => 'Valitse vuosi';

  @override
  String get nextPeriod => 'Seuraava ajanjakso';

  @override
  String get currentPeriod => 'Nykyinen ajanjakso';

  @override
  String get remainingThisPeriod => 'Jäljellä tällä ajanjaksolla';

  @override
  String get whereItAllGoes => 'Mihin rahat kuluvat';

  @override
  String get totalSpent => 'MENOT YHTEENSÄ';

  @override
  String categories2(String value1) {
    return '$value1 luokkaa';
  }

  @override
  String get yourFirstExpenseWillBringThisChart =>
      'Ensimmäinen menosi herättää kaavion eloon';

  @override
  String get newTransaction => 'Uusi tapahtuma';

  @override
  String get editTransaction => 'Muokkaa tapahtumaa';

  @override
  String get amount => 'Summa';

  @override
  String get category2 => 'LUOKKA';

  @override
  String get date => 'Päiväys';

  @override
  String get noteOptional => 'Muistiinpano (valinnainen)';

  @override
  String get saveTransaction => 'Tallenna tapahtuma';

  @override
  String get deleteTransaction => 'Poista tapahtuma';

  @override
  String get deleteAction => 'Poista';

  @override
  String get deleteTransactionConfirmation =>
      'Tapahtuma poistetaan historiasta ja ajanjakson yhteissummat lasketaan uudelleen';

  @override
  String get chooseACategory => 'Valitse luokka';

  @override
  String get transactionDeleted => 'Tapahtuma poistettu';

  @override
  String get undo => 'Kumoa';

  @override
  String get close => 'Sulje';

  @override
  String get makeSpaceForEveryPartOfYour =>
      'Anna tilaa elämän kaikille puolille';

  @override
  String get seeHowYourHabitsChangeOverTime =>
      'Katso tapojesi muuttuvan ajan myötä';

  @override
  String get giveEveryCategoryALittleDirection =>
      'Anna jokaiselle luokalle suunta';

  @override
  String get moreClarityMorePossibilities =>
      'Enemmän selkeyttä. Lisää mahdollisuuksia';

  @override
  String get unlimitedCustomCategories => 'Rajattomasti omia luokkia';

  @override
  String get periodComparisonsYearlyTrends =>
      'Ajanjaksovertailut ja vuositrendit';

  @override
  String get monthlyCategoryBudgets => 'Kuukausittaiset luokkabudjetit';

  @override
  String get yearly => 'Vuosittain';

  @override
  String get monthly => 'Kuukausittain';

  @override
  String get demo => 'Esittely';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      'ESITTELYTILA · Ei veloituksia\nKauppaostoja ei ole yhdistetty. Hinnat näkyvät määrityksen jälkeen';

  @override
  String get demoOnlyNoPaymentWasMadeAnd =>
      'Vain esittely. Maksua ei tehty eikä tilausta aktivoitu';

  @override
  String get previewSubscription => 'Esikatsele tilaus';

  @override
  String get demoModeStoreRestorationIsNotConnected =>
      'Esittelytila: kauppaostojen palautusta ei ole yhdistetty';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      'Ei kokeilujaksoa. Oikeiden tilausten hallinta tulee saataville kauppamaksujen yhdistämisen jälkeen';

  @override
  String get yourCurrency => 'Oma valuutta';

  @override
  String get letSGetStarted => 'Aloitetaan';

  @override
  String get noRegistrationRequired => 'Rekisteröintiä ei tarvita';

  @override
  String get appName => 'Senfy';

  @override
  String get continueFree => 'Jatka maksutta';

  @override
  String get categoryRequired => 'Valitse luokka';

  @override
  String get errorAmount => 'Anna summa';

  @override
  String get errorPrecision => 'Käytä valuutan tukemaa desimaalien määrää';

  @override
  String get errorRate =>
      'Anna positiivinen vaihtokurssi (enintään 12 desimaalia)';

  @override
  String get errorBackup =>
      'Varmuuskopio on vioittunut tai sen muotoa ei tueta';

  @override
  String get errorStaleConversion =>
      'Tietosi ovat muuttuneet. Esikatsele muunnos uudelleen';

  @override
  String get errorConversion =>
      'Tarkista tiedot. Muunnettujen summien on oltava positiivisia ja sallituissa rajoissa';

  @override
  String get errorBudgetExists =>
      'Valitulla kuukaudella on jo tämän luokan budjetti';

  @override
  String get errorBudgetChanged =>
      'Budjetti on muuttunut — avaa se uudelleen ja yritä taas';

  @override
  String get errorGeneric =>
      'Toimintoa ei voitu suorittaa. Tallennetut tietosi ovat turvassa. Yritä uudelleen';

  @override
  String get errorUndo =>
      'Kumoaminen ei onnistu valuutan vaihdon jälkeen. Palauta tarvittaessa varmuuskopio';

  @override
  String get uiKit => 'UI-kirjasto';

  @override
  String get uiKitDescription =>
      'Yhteiset komponentit ja suunnittelutunnisteet';

  @override
  String get primaryAction => 'Ensisijainen toiminto';

  @override
  String get secondaryAction => 'Toissijainen toiminto';

  @override
  String get inputExample => 'Esimerkkisyöte';

  @override
  String get loadingData => 'Avataan talousseurantaa…';

  @override
  String get noActiveCategories =>
      'Palauta luokka Asetuksissa, jotta voit lisätä tapahtuman';

  @override
  String iconColor(int number) {
    return 'Väri $number';
  }

  @override
  String get demoPurchaseResult =>
      'Vain esittely. Maksua ei tehty eikä tilausta aktivoitu';

  @override
  String get demoRestoreResult =>
      'Esittelytila: kauppaostojen palautusta ei ole yhdistetty';

  @override
  String get backupSavedResult => 'Varmuuskopio tallennettu';

  @override
  String get backupCancelledResult => 'Tallennus peruttu';

  @override
  String get backupRestoredResult => 'Varmuuskopio palautettu';

  @override
  String get conversionSavedResult =>
      'Valuutta muunnettu. Varmuuskopio tallennettu';

  @override
  String get conversionCancelledResult =>
      'Varmuuskopiointi peruttu. Mitään ei muutettu';

  @override
  String get copiedBudgetsTitle => 'Budjetit kopioitu';

  @override
  String get copiedBudgetsDescription => 'Nykyiset rajat säilytettiin';

  @override
  String get copiedBudgetsResult =>
      'Edellinen kuukausi kopioitu. Nykyiset rajat säilytettiin';

  @override
  String get categoryExpenseGroceries => 'Ruokaostokset';

  @override
  String get categoryExpenseCafe => 'Kahvilat ja ravintolat';

  @override
  String get categoryExpenseTransport => 'Liikenne';

  @override
  String get categoryExpenseHome => 'Asuminen ja laskut';

  @override
  String get categoryExpenseShopping => 'Ostokset';

  @override
  String get categoryExpenseHealth => 'Terveys';

  @override
  String get categoryExpenseFun => 'Viihde';

  @override
  String get categoryExpenseEducation => 'Koulutus';

  @override
  String get categoryExpenseTravel => 'Matkat';

  @override
  String get categoryExpenseOther => 'Muut';

  @override
  String get categoryIncomeSalary => 'Palkka';

  @override
  String get categoryIncomeFreelance => 'Freelance-työ';

  @override
  String get categoryIncomeGift => 'Lahjat';

  @override
  String get categoryIncomeInvestments => 'Sijoitukset';

  @override
  String get categoryIncomeOther => 'Muut tulot';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count luokkaa',
      one: '$count luokka',
      zero: 'Ei luokkia',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => 'Jatka';

  @override
  String get senfyPremium => 'Senfy Premium';

  @override
  String get couldNotOpenYourData => 'Tietojasi ei voitu avata';

  @override
  String get yourDatabaseHasNotBeenResetRetry =>
      'Tietokantaasi ei ole nollattu. Yritä avata se uudelleen';

  @override
  String get retry => 'Yritä uudelleen';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return 'Budjetti · $category';
  }

  @override
  String get searchCategories => 'Hae luokkia';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => 'Tyhjennä haku';

  @override
  String get noMatchingCategories => 'Ei vastaavia luokkia';

  @override
  String get tryAnotherCategoryQuery =>
      'Kokeile toista nimeä tai tyhjennä haku';

  @override
  String get resetFilters => 'Nollaa';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tapahtumaa',
      one: '$count tapahtuma',
      zero: 'Ei tapahtumia',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode => 'Testitila · Ei oikeita veloituksia';

  @override
  String get subscriptionUnknown => 'Tilauksen tila ei ole saatavilla';

  @override
  String get subscriptionNetwork =>
      'Tilauspalveluun ei saatu yhteyttä — tarkista yhteys ja yritä uudelleen';

  @override
  String get subscriptionConfiguration =>
      'Ostoja ei ole määritetty tälle sovellusversiolle';

  @override
  String get subscriptionUnavailable =>
      'Tilausvaihtoehdot eivät ole saatavilla — yritä myöhemmin uudelleen';

  @override
  String get subscriptionNotAllowed =>
      'Kauppa ei voinut suorittaa ostoa — tarkista tilisi ja maksuasetuksesi';

  @override
  String get subscriptionUnsupported =>
      'Tilaukset ovat saatavilla iOS- ja Android-sovelluksissa';

  @override
  String get subscriptionBusy => 'Tilaustoiminto on jo käynnissä';

  @override
  String get subscriptionError =>
      'Tilaustoiminto epäonnistui — yritä uudelleen';

  @override
  String get subscriptionPurchased => 'Premium-käyttöoikeus aktivoitu';

  @override
  String get subscriptionPurchaseThankYou =>
      'Kiitos tilauksestasi!\nVoit aina ottaa yhteyttä tukeen, jos sinulla on palautetta sovelluksesta tai kehitysideoita';

  @override
  String get subscriptionRestored => 'Premium-käyttöoikeus palautettu';

  @override
  String get subscriptionNothingToRestore =>
      'Aktiivista Premium-ostoa ei löytynyt';

  @override
  String get subscriptionPending =>
      'Maksu odottaa hyväksyntää — Premium aktivoituu vahvistuksen jälkeen';

  @override
  String get subscriptionEntitlementMissing =>
      'Osto valmistui, mutta Premium ei ole saatavilla — kokeile ostojen palauttamista';

  @override
  String get subscriptionRestoreDescription =>
      'Palauta aiempien ostojen käyttöoikeus';

  @override
  String subscriptionRenewsOn(String date) {
    return 'Uusiutuu $date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return 'Käyttöoikeus päättyy $date';
  }

  @override
  String get weekly => 'Viikoittain';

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
  String get historyFiltersTitle => 'Suodattimet';

  @override
  String get currentLanguage => 'Nykyinen kieli';

  @override
  String get searchLanguages => 'Hae kieliä';

  @override
  String get noMatchingLanguages => 'Kieliä ei löytynyt';

  @override
  String get tryAnotherLanguageQuery => 'Kokeile toista nimeä tai kielikoodia';

  @override
  String get chooseAMonth => 'Valitse kuukausi';

  @override
  String get pickerDone => 'Valmis';

  @override
  String undoSecondsRemaining(int seconds) {
    return 'Kumoaminen käytettävissä $seconds s';
  }

  @override
  String get currentMonth => 'Tämä kuukausi';

  @override
  String get currentYear => 'Tämä vuosi';

  @override
  String get returnToCurrentMonth => 'Takaisin tähän kuukauteen';

  @override
  String get returnToCurrentYear => 'Takaisin tähän vuoteen';

  @override
  String get searchCurrencies => 'Valuuttakoodi tai symboli';

  @override
  String get noMatchingCurrencies => 'Valuuttoja ei löytynyt';

  @override
  String get tryAnotherCurrencyQuery =>
      'Kokeile toista valuuttakoodia tai symbolia';

  @override
  String get premiumAdFreeTitle => 'Ei mainoksia';

  @override
  String get premiumAdFreeDescription =>
      'Premium poistaa mainokset koko sovelluksesta';

  @override
  String get addTransactionDiscoveryMessage =>
      'Meno vai tulo? Kirjaa se parilla napautuksella';

  @override
  String get onboardingQuickStartTitle => 'Ensimmäinen tapahtumasi 3 vaiheessa';

  @override
  String onboardingStartStep(String buttonLabel) {
    return 'Napauta alla ”$buttonLabel”';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return 'Napauta näytössä ”$overviewLabel” alhaalla keskellä olevaa +-painiketta';
  }

  @override
  String get onboardingSaveStep =>
      'Anna summa, valitse luokka ja tallenna tapahtuma';

  @override
  String get discoveryOverviewMessage =>
      'Näe jäljellä oleva summa ja mihin rahasi kuluvat';

  @override
  String get discoveryHistoryMessage =>
      'Kaikki tapahtumat käden ulottuvilla haun ja suodattimien avulla';

  @override
  String get discoveryAnalyticsMessage =>
      'Seuraa menoja ja suunnittele budjetteja Premiumilla';

  @override
  String get discoverySettingsMessage =>
      'Tee Senfystä omannäköinen ja varmuuskopioi tietosi';

  @override
  String get discoveryNext => 'Seuraava';

  @override
  String get discoveryBack => 'Takaisin';

  @override
  String get discoverySkip => 'Ohita';

  @override
  String get discoveryDone => 'Valmis';

  @override
  String discoveryStepProgress(int current, int total) {
    return '$current/$total';
  }

  @override
  String categoryFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count luokkaa',
      one: '$count luokka',
    );
    return '$_temp0';
  }

  @override
  String get categoryArchiveTitle => 'Luokka-arkisto';

  @override
  String categoryArchiveCount(int count) {
    return 'Arkisto ($count)';
  }

  @override
  String get categoryArchiveDescription =>
      'Nämä luokat piilotetaan tapahtumia lisätessä, mutta ne säilyvät historiassa ja raporteissa';

  @override
  String get categoryArchiveEmpty => 'Ei vielä arkistoituja luokkia';

  @override
  String get categoryArchiveEmptyDescription =>
      'Tämän tyypin luokat näkyvät täällä arkistoinnin jälkeen';

  @override
  String get categoryListEmptyDescription =>
      'Lisää luokka +-painikkeella tai palauta luokka arkistosta';

  @override
  String get categoryArchivedResult => 'Luokka siirretty arkistoon';

  @override
  String get categoryRestoredResult => 'Luokka palautettu luetteloon';

  @override
  String get premiumUnlimitedCategoriesTitle => 'Rajattomasti omia luokkia';

  @override
  String get premiumUnlimitedCategoriesDescription =>
      'Luo niin monta meno- ja tuloluokkaa kuin tarvitset';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Enintään $limit omaa luokkaa',
      one: 'Enintään $limit oma luokka',
    );
    return '$_temp0';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return 'Käytössä: $used/$limit';
  }

  @override
  String get customCategoryLimitDescription =>
      'Perusversio: yhteinen raja menoille ja tuloille; arkistoituja luokkia ei lasketa';

  @override
  String get expenseAdded => 'Meno lisätty';

  @override
  String get incomeAdded => 'Tulo lisätty';

  @override
  String get keepTransaction => 'Säilytä';

  @override
  String get categoryAdded => 'Luokka lisätty';

  @override
  String get transactionUpdated => 'Tapahtuma päivitetty';

  @override
  String get transactionNoteLabel => 'Muistiinpano';

  @override
  String get optionalFieldHint => 'Valinnainen';

  @override
  String get deleteAmountDigit => 'Poista viimeinen merkki';

  @override
  String get clearAmount => 'Tyhjennä summa pitämällä painettuna';

  @override
  String transactionDateToday(String date) {
    return 'Tänään, $date';
  }

  @override
  String get noAvailableCategories => 'Luokkia ei ole saatavilla';

  @override
  String get manageCategoriesHint =>
      'Lisää luokka tai palauta luokka arkistosta Asetuksissa';

  @override
  String get saveNote => 'Tallenna muistiinpano';

  @override
  String get welcomeHeadline => 'Tiedä mihin\nrahasi kuluvat';

  @override
  String get welcomeDescription => 'Tulot, menot ja saldo yhdessä paikassa';

  @override
  String get welcomePrivacy => 'Kirjauksesi tallennetaan laitteellesi';

  @override
  String get addTransactionNote => 'Lisää muistiinpano';

  @override
  String get transactionActions => 'Tapahtumatoiminnot';

  @override
  String get adsPrivacySubtitle => 'Tietosuoja';

  @override
  String get adsPrivacyTitle => 'Mainosasetukset';

  @override
  String get adsPrivacyUnavailable =>
      'Mainosasetuksia ei voitu avata. Yritä myöhemmin uudelleen';

  @override
  String get privacyPolicy => 'Tietosuojakäytäntö';

  @override
  String get termsOfUse => 'Käyttöehdot';

  @override
  String get legalSectionTitle => 'Oikeudelliset tiedot';

  @override
  String get legalDocumentPendingTitle => 'Asiakirja valmisteilla';

  @override
  String get legalDocumentPendingBody =>
      'Julkinen asiakirja tulee saataville ennen julkaisua. Tämä on käyttöliittymän testaukseen tarkoitettu paikkamerkki';

  @override
  String get subscriptionBillingDisclosure =>
      'Tilaukset uusiutuvat automaattisesti, kunnes ne perutaan kaupan asetuksissa. Sovelluksen poistaminen ei peru tilausta';

  @override
  String get adsSectionTitle => 'Mainonta';

  @override
  String get adsPrivacyNotRequired =>
      'Google ei tällä hetkellä edellytä tällä laitteella tietosuojavalintojen lomaketta';

  @override
  String get externalLinkUnavailable =>
      'Linkkiä ei voitu avata. Yritä myöhemmin uudelleen';

  @override
  String get currentSubscriptionPlan => 'Nykyinen tilaus';

  @override
  String get upgradeToPremium => 'Päivitä Premiumiin';

  @override
  String get contactSupport => 'Ota yhteyttä tukeen';

  @override
  String get cancelSubscription => 'Peru tilaus';

  @override
  String get aboutApp => 'Tietoja sovelluksesta';

  @override
  String get additionalSettings => 'Lisää';

  @override
  String get supportMessageIntro =>
      'Kerro mitä tapahtui tai mitä voisimme parantaa';

  @override
  String get supportMessageHint => 'Viestisi';

  @override
  String get supportReplyHint =>
      'Vastaamme viestiisi tähän sähköpostiosoitteeseen';

  @override
  String get supportMessageSend => 'Lähetä viesti';

  @override
  String get supportMessageSending => 'Lähetetään…';

  @override
  String get supportMessageAccepted => 'Viesti lähetetty';

  @override
  String get supportMessageInvalid => 'Kirjoita enintään 2000 merkin viesti';

  @override
  String get supportConnectionFailed => 'Yhteyttä ei saatu';

  @override
  String get supportConnectionHint => 'Tarkista internetyhteys';

  @override
  String get supportConnectionRetry => 'Yritä uudelleen';

  @override
  String get supportConnectionChecking => 'Yhdistetään…';

  @override
  String get supportMessageNetwork =>
      'Lähetystä ei voitu vahvistaa. Tekstisi on tallella — yritä uudelleen';

  @override
  String get supportMessageRateLimited =>
      'Liikaa pyyntöjä. Yritä hetken kuluttua uudelleen';

  @override
  String get supportMessageUnavailable =>
      'Tuki ei ole nyt saatavilla. Tekstisi on tallella — yritä myöhemmin';

  @override
  String get supportEmailLabel => 'Sähköposti vastauksille';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => 'Anna kelvollinen sähköpostiosoite';

  @override
  String get supportCooldownHint =>
      'Voit lähettää yhden viestin 10 minuutin välein';

  @override
  String supportCooldownUntil(String time) {
    return 'Voit lähettää uuden viestin kello $time';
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
  String get reviewAccessCode => 'Pääsykoodi';

  @override
  String get reviewAccessActivate => 'Aktivoi';

  @override
  String get reviewAccessCheck => 'Tarkista käyttöoikeus';

  @override
  String get reviewAccessDisconnect => 'Lopeta demokäyttö';

  @override
  String get reviewAccessMissing =>
      'Premium-käyttöoikeutta ei ole vielä myönnetty — tarkista myöhemmin uudelleen';

  @override
  String get reviewAccessGranted => 'Premium-käyttöoikeus on aktivoitu';

  @override
  String get reviewAccessDisconnected => 'Käyttöoikeus on poistettu';

  @override
  String get reviewAccessInvalidCode => 'Anna kelvollinen pääsykoodi';

  @override
  String get reviewAccessUnavailable =>
      'Pääsykoodit eivät ole tällä hetkellä käytettävissä';

  @override
  String get reviewAccessAlreadyPremium =>
      'Premium on jo aktiivinen — pääsykoodia ei tarvita';

  @override
  String get companionHome => 'Koti';

  @override
  String get companionIntroTitle => 'Pieni ystävä raha-asioihisi';

  @override
  String get companionIntroDescription =>
      'Seuraa rahojasi, rakenna hyviä tapoja ja sisusta ystävällesi kodikas koti';

  @override
  String get companionProfile => 'Tutustu ystävääsi';

  @override
  String get companionNameHint => 'Valitse 1–24 merkin nimi';

  @override
  String get companionPet => 'Silitä ystävääsi';

  @override
  String get companionRoom => 'Huoneesi';

  @override
  String get companionDecorate => 'Sisusta';

  @override
  String get companionPlan => 'Kuukauden menosuunnitelma';

  @override
  String get companionPlanDescription =>
      'Aseta tämän kuukauden kokonaismenoraja';

  @override
  String get companionRemaining => 'Suunnitelmasta jäljellä';

  @override
  String get companionBudgetBasis =>
      'Tähän päivään kirjatut menot · Yli 110% rajasta ennustava tahti on suunniteltua nopeampi';

  @override
  String get companionTasks => 'Tehtävät';

  @override
  String get companionDaily => 'Tarkista tämä päivä';

  @override
  String get companionDailyDescription =>
      'Tarkista päivän kirjaukset ja vahvista, että kaikki on kirjattu';

  @override
  String get companionNoActivity => 'Ei tapahtumia tänään';

  @override
  String get companionRecorded => 'Kaikki kirjattu';

  @override
  String get companionWeekly => 'Viikkokatsaus';

  @override
  String get companionWeeklyDescription =>
      'Katso viime viikon tulot, menot ja suurin menoluokka';

  @override
  String get companionFirstPlan => 'Luo ensimmäinen suunnitelma';

  @override
  String get companionFirstPlanDescription =>
      'Ensimmäinen kuukausiraja antaa yhden huolenpitopisteen';

  @override
  String get companionRewardDescription =>
      'Kirjaa talouttasi, hoida lemmikkiäsi ja suorita tehtäviä ansaitaksesi sydämiä ja avataksesi tavaroita kotiin';

  @override
  String get companionCompleted => 'Valmis';

  @override
  String get companionEquip => 'Aseta huoneeseen';

  @override
  String get companionPreview => 'Esikatselu';

  @override
  String get companionRemove => 'Poista huoneesta';

  @override
  String get companionBackup => 'Ystävän varmuuskopio';

  @override
  String get companionBackupDescription =>
      'Ystävä, huone, palkinnot ja kuukausiraja · Taloustiedot varmuuskopioidaan erikseen';

  @override
  String get companionBackupConfirm =>
      'Korvataanko ystävä, huone, palkinnot ja raja tällä kopiolla? Taloustiedot säilyvät';

  @override
  String get companionWeekCategory => 'Suurin menoluokka';

  @override
  String get companionProgressError =>
      'Ystävää ei voitu ladata · Yritä uudelleen tai palauta varmuuskopio';

  @override
  String companionCareMarks(int count) {
    return 'Huolenpitopisteet: $count';
  }

  @override
  String companionUnlockAt(int count) {
    return 'Tarvittavat pisteet: $count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Kissa',
      'dog': 'Koira',
      'other': 'Kissa',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': 'Tehdään suunnitelma ja löydetään rytmisi yhdessä',
      'calm': 'Kirjatut menosi ovat suunnitelman mukaiset',
      'concerned': 'Menot etenevät suunniteltua nopeammin · Katsotaan yhdessä',
      'joyful': 'Hieman huolenpitoa, hieman iloa — hienosti tehty',
      'other': 'Tehdään suunnitelma ja löydetään rytmisi yhdessä',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': 'Tavallinen peti',
      'simpleRug': 'Tavallinen matto',
      'ball': 'Pallo',
      'stripedRug': 'Raidallinen matto',
      'fern': 'Saniainen',
      'wovenBed': 'Punottu peti',
      'garland': 'Viirinauha',
      'plush': 'Pehmopupu',
      'starWallpaper': 'Tähtitapetti',
      'cloudBed': 'Pilvipeti',
      'moonLamp': 'Kuulamppu',
      'constellation': 'Tähdistö',
      'bookStack': 'Kirjapino',
      'sunPillow': 'Aurinkotyyny',
      'flowerVase': 'Päivänkakkaramaljakko',
      'dreamMobile': 'Unimobile',
      'leafRug': 'Lehtimatto',
      'patchworkBed': 'Tilkkupeti',
      'other': 'Tavallinen peti',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return 'Taso $level';
  }

  @override
  String get companionClaimReward => 'Lunasta palkinto';

  @override
  String get companionNextRewards => 'Seuraavat palkinnot';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Purr!',
      'dog': 'Hau! Hei',
      'other': 'Purr!',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription =>
      'Kirjaa talouttasi, hoida lemmikkiäsi ja suorita tehtäviä ansaitaksesi sydämiä ja avataksesi tavaroita kotiin';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': 'Kirjatut menot: $target',
      'income': 'Kirjatut tulot: $target',
      'recordDays': 'Päivät uusilla kirjauksilla: $target',
      'dailyReviews': 'Päivittäiset talouskatsaukset: $target',
      'weeklyReviews': 'Viikkokatsaukset: $target',
      'petDays': 'Lemmikin silityspäivät: $target',
      'decorationDays': 'Kodin sisustuspäivät: $target',
      'backupDays': 'Edistymisen tallennuspäivät: $target',
      'planMonths': 'Kuukaudet suunnitelmalla: $target',
      'other': 'Tehtävät: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'Spine-prototyyppi';

  @override
  String get companionSpineHint =>
      'Spine-esimerkkipöllö: vedä sormea näkymässä, niin se kääntyy, tai napauta nähdäksesi reaktion';

  @override
  String get companionAnimationPause => 'Keskeytä animaatio';

  @override
  String get companionAnimationResume => 'Jatka animaatiota';
}
