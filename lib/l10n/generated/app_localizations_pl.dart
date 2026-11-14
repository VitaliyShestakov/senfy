// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get developmentAccessIsActive => 'Dostęp programistyczny jest aktywny';

  @override
  String get moreInsightIntoYourEveryday => 'Więcej kontroli · Bez reklam';

  @override
  String get preferences => 'Preferencje';

  @override
  String get language => 'Język';

  @override
  String get appearance => 'Wygląd';

  @override
  String get light => 'Jasny';

  @override
  String get dark => 'Ciemny';

  @override
  String get system => 'Systemowy';

  @override
  String get currency => 'Waluta';

  @override
  String get categories => 'Kategorie';

  @override
  String get personalizeYourTracker => 'Spersonalizuj swój tracker';

  @override
  String get yourData => 'Twoje dane';

  @override
  String get backupCopyLabel => 'Kopia zapasowa';

  @override
  String get backupRestoreLabel => 'Przywracanie';

  @override
  String get backupStorageWarning =>
      'Przed usunięciem aplikacji przenieś kopię zapasową w inne miejsce';

  @override
  String get backupStorageHelpTitle => 'Gdzie jest zapisana kopia?';

  @override
  String get backupStorageIosTitle => 'W iOS';

  @override
  String get backupStorageIphoneLocation => 'Pliki → Na moim iPhonie → Senfy';

  @override
  String get backupStorageAndroidTitle => 'Na Androidzie';

  @override
  String get backupStorageAndroidLocation =>
      'Wybierz folder podczas zapisywania kopii';

  @override
  String get backupStorageRemovalTitle => 'Zadbaj o kopię zapasową';

  @override
  String get backupStorageRemovalHint =>
      'Na iPhonie usunięcie Senfy usuwa także kopie zapasowe z folderu aplikacji\n\nPrzed usunięciem aplikacji otwórz Pliki i przenieś kopię do iCloud Drive lub innego folderu poza Senfy';

  @override
  String settingsAppVersion(String version) {
    return 'Wersja $version';
  }

  @override
  String get saveBackup => 'Zapisz kopię';

  @override
  String get keepACopyOutsideTheDatabase => 'Zachowaj kopię poza bazą danych';

  @override
  String get restoreBackup => 'Przywróć dane';

  @override
  String get replaceDataFromASenfyFile => 'Zastąp dane z pliku Senfy';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      'Na iPhonie zapisane kopie zapasowe znajdują się w Pliki → Na moim iPhonie → Senfy. Skopiuj je w inne miejsce przed usunięciem aplikacji. W systemie Android wybierz miejsce docelowe podczas zapisywania';

  @override
  String get subscription => 'Subskrypcja';

  @override
  String get demoModeNoCharges => 'Tryb demonstracyjny · Brak opłat';

  @override
  String get restorePurchases => 'Przywróć zakupy';

  @override
  String get availableAfterStoreSetup => 'Dostępne po skonfigurowaniu sklepu';

  @override
  String get demoModeRealPurchasesAreNotConnected =>
      'Tryb demonstracyjny: rzeczywiste zakupy nie są połączone';

  @override
  String get manageSubscription => 'Zarządzaj subskrypcją';

  @override
  String get noActiveStoreSubscription => 'Brak aktywnej subskrypcji sklepu';

  @override
  String get thereIsNoStoreSubscriptionToManage =>
      'Brak subskrypcji sklepu do zarządzania w trybie demonstracyjnym';

  @override
  String get developmentTools => 'Narzędzia programistyczne';

  @override
  String get testPremiumAccess => 'Testuj dostęp Premium';

  @override
  String get developmentAccessNotice =>
      'Widoczne tylko w środowisku DEV. Nie symuluje prawdziwego zakupu i nie jest uwzględniany w kopiach zapasowych';

  @override
  String get free => 'Bezpłatny';

  @override
  String get premiumActive => 'Premium aktywny';

  @override
  String get premiumExpired => 'Premium wygasło';

  @override
  String get madeForAMoreMindfulEverydayV1 =>
      'Stworzony z myślą o bardziej uważnym codziennym życiu';

  @override
  String get backupSaved => 'Zapisano kopię zapasową';

  @override
  String get savingCancelled => 'Zapisywanie anulowane';

  @override
  String get replaceYourData => 'Wymienić dane?';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      'Wszystkie transakcje, kategorie, budżety i ustawienia zostaną zastąpione';

  @override
  String get backupRestoreSaveHint =>
      'Zapisz kopię obecnych danych, aby móc je później przywrócić';

  @override
  String get cancel => 'Anuluj';

  @override
  String get replaceWithoutSaving => 'Zastąp bez zapisywania';

  @override
  String get saveAndRestore => 'Zapisz i przywróć';

  @override
  String get backupRestored => 'Przywrócono kopię zapasową';

  @override
  String get newCategory => 'Nowa kategoria';

  @override
  String get expenses => 'Wydatki';

  @override
  String get income => 'Przychody';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      'Free zawiera 3 aktywne kategorie niestandardowe. Zarchiwizowane kategorie pozostają w Twoich raportach';

  @override
  String get archived => 'Zarchiwizowane';

  @override
  String get builtIn => 'Wbudowany';

  @override
  String get custom => 'Własna';

  @override
  String get restoreCategory => 'Przywróć kategorię';

  @override
  String get archiveCategory => 'Archiwizuj kategorię';

  @override
  String get editCategory => 'Edytuj kategorię';

  @override
  String get name => 'Nazwa';

  @override
  String get expense => 'Wydatek';

  @override
  String get icon => 'IKONA';

  @override
  String get color => 'KOLOR';

  @override
  String get color2 => 'Kolor';

  @override
  String get enterACategoryName => 'Wprowadź nazwę kategorii';

  @override
  String get saveCategory => 'Zapisz kategorię';

  @override
  String get changeCurrency => 'Zmień walutę';

  @override
  String get oneCurrencyAClearPicture => 'Jedna waluta. Wyraźny obraz';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      'Wszystkie transakcje i budżety zostaną przeliczone przy użyciu jednego podanego przez Ciebie kursu. To nie jest przeliczenie po kursie historycznym';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd =>
      'Wybierz walutę dla swoich transakcji i raportów';

  @override
  String get newCurrency => 'Nowa waluta';

  @override
  String get exchangeRate => 'Kurs wymiany';

  @override
  String get previewConversion => 'Podgląd konwersji';

  @override
  String get saveCurrency => 'Zapisz walutę';

  @override
  String get beforeAfter => 'Przed → Po';

  @override
  String transactionsBudgets(String value1, String value2) {
    return 'Transakcje: $value1 · Budżety: $value2';
  }

  @override
  String get budget => 'Budżet';

  @override
  String get eachAmountIsRoundedToTheNew =>
      'Każda kwota jest zaokrąglana do najmniejszej jednostki nowej waluty. Przed konwersją należy zapisać kopię zapasową';

  @override
  String get saveBackupConvert => 'Zapisz kopię zapasową i przekonwertuj';

  @override
  String get convertAllYourData => 'Konwertować wszystkie dane?';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      'Transakcje i budżety ulegną zmianie. Aby cofnąć tę czynność później, przywróć kopię zapasową. Wymagane jest zapisanie kopii zapasowej';

  @override
  String get currencyConvertedBackupSaved =>
      'Przeliczona waluta. Kopia zapasowa została zapisana';

  @override
  String get backupCancelledNothingWasChanged =>
      'Tworzenie kopii zapasowej anulowane. Nic nie zostało zmienione';

  @override
  String get premiumCategoriesShortTitle => 'Kategorie bez limitu';

  @override
  String get analyticsPremiumTitle => 'Więcej kontroli';

  @override
  String get analyticsPremiumTitleAccent => 'nad finansami';

  @override
  String get analyticsPremiumDescription =>
      'Premium odblokowuje szczegółowe raporty i miesięczne plany wydatków. Oto, co otrzymasz:';

  @override
  String get analyticsComparisonTitle => 'Porównaj okresy';

  @override
  String get analyticsComparisonDescription =>
      'Zobacz, jak zmieniają się dochody i wydatki według miesiąca, roku i kategorii';

  @override
  String get analyticsTrendsTitle => 'Trendy roczne';

  @override
  String get analyticsTrendsDescription =>
      'Znajdź miesiące z najwyższymi wydatkami na jednym wykresie';

  @override
  String get savedBudgets => 'Zapisane budżety';

  @override
  String get savedBudgetsReadOnly =>
      'Twoje budżety nadal tu są. Tworzenie i edytowanie budżetów wymaga Premium';

  @override
  String get thisPeriodIsStillInProgress => 'Ten okres nadal trwa';

  @override
  String get aBiggerPicture => 'Większy obraz';

  @override
  String get compareMonthsAndYearsSpotChangesBy =>
      'Porównuj miesiące i lata, dostrzegaj zmiany według kategorii i odkrywaj swoje roczne trendy';

  @override
  String get yearAtAGlance => 'Rok w skrócie';

  @override
  String get categoryBudgets => 'Budżety kategorii';

  @override
  String get addBudgetShort => 'Dodaj';

  @override
  String get addBudget => 'Dodaj budżet';

  @override
  String get previousMonth => 'Poprzedni miesiąc';

  @override
  String get nextMonth => 'Następny miesiąc';

  @override
  String get spendWithAPlan => 'Wydaj z planem';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS =>
      'Ustaw miesięczne limity kategorii. Zobacz, ile pozostało do następnego zakupu';

  @override
  String get aPlanStartsHere => 'Plan zaczyna się tutaj';

  @override
  String get chooseACategoryAndAMonthlySpending =>
      'Wybierz kategorię i miesięczny limit wydatków';

  @override
  String get createBudget => 'Utwórz budżet';

  @override
  String get previousMonthCopiedExistingLimitsWereKept =>
      'Skopiowano poprzedni miesiąc. Istniejące limity zostały utrzymane';

  @override
  String get copyPreviousMonth => 'Skopiuj poprzedni miesiąc';

  @override
  String get illustrationYourReportsUnlockWithPremium =>
      'Ilustracja · Twoje raporty odblokowują się za pomocą Premium';

  @override
  String get explorePremium => 'Poznaj Premium';

  @override
  String get comparedWithThePreviousPeriod => 'Porównanie okresów';

  @override
  String get byCategory => 'Według kategorii';

  @override
  String get analyticsNoPreviousExpenses =>
      'Brak wydatków w poprzednim okresie';

  @override
  String get analyticsNoPreviousIncome => 'Brak dochodów w poprzednim okresie';

  @override
  String analyticsAmountIncreased(String amount) {
    return 'O $amount więcej';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return 'O $amount mniej';
  }

  @override
  String get analyticsAmountUnchanged => 'Bez zmian';

  @override
  String get noPreviousAmount => 'Brak poprzedniej kwoty';

  @override
  String overBudgetBy(String value1) {
    return 'Przekroczono budżet o $value1';
  }

  @override
  String left(String value1) {
    return 'Pozostało: $value1';
  }

  @override
  String get monthlyBudget => 'Budżet miesięczny';

  @override
  String get category => 'Kategoria';

  @override
  String get spendingLimit => 'Limit wydatków';

  @override
  String get saveBudget => 'Oszczędź budżet';

  @override
  String get budgetActions => 'Działania budżetu';

  @override
  String get deleteBudget => 'Usuń budżet';

  @override
  String get overview => 'Przegląd';

  @override
  String get transactions => 'Transakcje';

  @override
  String get insights => 'Analizy';

  @override
  String get settings => 'Ustawienia';

  @override
  String get storedOnYourDevice => 'Zapisane na Twoim urządzeniu';

  @override
  String get makeRoomForWhatMatters => 'Zrób miejsce na to, co ważne';

  @override
  String get everyLittleDetailInOnePlace =>
      'Każdy najmniejszy szczegół w jednym miejscu';

  @override
  String get understandYourMoneyALittleBetter =>
      'Zrozum lepiej swoje pieniądze';

  @override
  String get yourMoneyYourPreferences => 'Twoje pieniądze. Twoje preferencje';

  @override
  String get recentTransactions => 'Ostatnie transakcje';

  @override
  String get seeAll => 'Zobacz wszystkie';

  @override
  String get aFreshStart => 'Nowy początek';

  @override
  String get addYourFirstExpenseOrIncomeTo =>
      'Dodaj swój pierwszy wydatek lub dochód, aby szybko zobaczyć swoje pieniądze';

  @override
  String get addTransaction => 'Dodaj transakcję';

  @override
  String get addExpense => 'Dodaj wydatek';

  @override
  String get history => 'Historia';

  @override
  String get searchNotes => 'Szukaj notatek';

  @override
  String get all => 'Wszystkie';

  @override
  String get allCategories => 'Wszystkie kategorie';

  @override
  String get applyFilters => 'Zastosuj';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wybrano $count kategorii',
      many: 'Wybrano $count kategorii',
      few: 'Wybrano $count kategorie',
      one: 'Wybrano $count kategorię',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => 'Wyczyść kategorie';

  @override
  String get nothingHereYet => 'Jeszcze nic tu nie ma';

  @override
  String get tryAnotherPeriodOrFilterOrAdd =>
      'Wypróbuj inny okres lub filtr, albo dodaj transakcję';

  @override
  String get month => 'Miesiąc';

  @override
  String get year => 'Rok';

  @override
  String get previousPeriod => 'Poprzedni okres';

  @override
  String get chooseAYear => 'Wybierz rok';

  @override
  String get nextPeriod => 'Następny okres';

  @override
  String get currentPeriod => 'Bieżący okres';

  @override
  String get remainingThisPeriod => 'Pozostało w tym okresie';

  @override
  String get whereItAllGoes => 'Na co wydajesz';

  @override
  String get totalSpent => 'ŁĄCZNE WYDATKI';

  @override
  String categories2(String value1) {
    return '$value1 kategorie';
  }

  @override
  String get yourFirstExpenseWillBringThisChart =>
      'Twój pierwszy wydatek ożywi ten wykres';

  @override
  String get newTransaction => 'Nowa transakcja';

  @override
  String get editTransaction => 'Edytuj transakcję';

  @override
  String get amount => 'Kwota';

  @override
  String get category2 => 'KATEGORIA';

  @override
  String get date => 'Data';

  @override
  String get noteOptional => 'Uwaga (opcjonalnie)';

  @override
  String get saveTransaction => 'Zapisz transakcję';

  @override
  String get deleteTransaction => 'Usuń transakcję';

  @override
  String get deleteAction => 'Usuń';

  @override
  String get deleteTransactionConfirmation =>
      'Transakcja zostanie usunięta z historii, a podsumowanie okresu zostanie przeliczone';

  @override
  String get chooseACategory => 'Wybierz kategorię';

  @override
  String get transactionDeleted => 'Transakcja usunięta';

  @override
  String get undo => 'Cofnij';

  @override
  String get close => 'Zamknij';

  @override
  String get makeSpaceForEveryPartOfYour =>
      'Zrób miejsce na każdą część swojego życia';

  @override
  String get seeHowYourHabitsChangeOverTime =>
      'Zobacz, jak zmieniają się Twoje nawyki w czasie';

  @override
  String get giveEveryCategoryALittleDirection =>
      'Nadaj każdej kategorii mały kierunek';

  @override
  String get moreClarityMorePossibilities =>
      'Większa przejrzystość. Więcej możliwości';

  @override
  String get unlimitedCustomCategories =>
      'Nieograniczone kategorie niestandardowe';

  @override
  String get periodComparisonsYearlyTrends =>
      'Porównania okresów i trendy roczne';

  @override
  String get monthlyCategoryBudgets => 'Miesięczne budżety kategorii';

  @override
  String get yearly => 'Co roku';

  @override
  String get monthly => 'Co miesiąc';

  @override
  String get demo => 'Wersja demonstracyjna';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      'TRYB DEMO · Brak opłat\nZakupy w sklepie nie są połączone. Ceny pojawią się po skonfigurowaniu sklepu';

  @override
  String get demoOnlyNoPaymentWasMadeAnd =>
      'Tylko wersja demonstracyjna. Nie dokonano żadnej płatności i nie aktywowano żadnej subskrypcji';

  @override
  String get previewSubscription => 'Podgląd subskrypcji';

  @override
  String get demoModeStoreRestorationIsNotConnected =>
      'Tryb demonstracyjny: przywracanie sklepu nie jest podłączone';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      'Brak okresu próbnego. Prawdziwe zarządzanie subskrypcjami będzie możliwe po podłączeniu płatności w sklepie';

  @override
  String get yourCurrency => 'Twoja waluta';

  @override
  String get letSGetStarted => 'Zacznijmy';

  @override
  String get noRegistrationRequired => 'Bez rejestracji';

  @override
  String get appName => 'Senfy';

  @override
  String get continueFree => 'Kontynuuj za darmo';

  @override
  String get categoryRequired => 'Wybierz kategorię';

  @override
  String get errorAmount => 'Wprowadź kwotę';

  @override
  String get errorPrecision =>
      'Użyj liczby miejsc dziesiętnych obsługiwanych przez tę walutę';

  @override
  String get errorRate =>
      'Podaj dodatni kurs wymiany (do 12 miejsc po przecinku)';

  @override
  String get errorBackup =>
      'Ta kopia zapasowa jest uszkodzona lub ma nieobsługiwany format';

  @override
  String get errorStaleConversion =>
      'Twoje dane uległy zmianie. Proszę ponownie wyświetlić podgląd konwersji';

  @override
  String get errorConversion =>
      'Sprawdź swoje dane. Przeliczone kwoty muszą pozostać powyżej zera i mieścić się w zakresie';

  @override
  String get errorBudgetExists =>
      'Budżet dla tej kategorii już istnieje w wybranym miesiącu';

  @override
  String get errorBudgetChanged =>
      'Budżet został zmieniony — otwórz go ponownie';

  @override
  String get errorGeneric =>
      'Nie można ukończyć tej akcji. Twoje zapisane dane są bezpieczne. Spróbuj ponownie';

  @override
  String get errorUndo =>
      'Nie można cofnąć po zmianie waluty. W razie potrzeby przywróć kopię zapasową';

  @override
  String get uiKit => 'Zestaw interfejsu';

  @override
  String get uiKitDescription => 'Współdzielone komponenty i tokeny projektowe';

  @override
  String get primaryAction => 'Akcja podstawowa';

  @override
  String get secondaryAction => 'Działanie dodatkowe';

  @override
  String get inputExample => 'Przykładowe wejście';

  @override
  String get loadingData => 'Otwieranie trackera…';

  @override
  String get noActiveCategories =>
      'Przywróć kategorię w Ustawieniach, aby dodać transakcję';

  @override
  String iconColor(int number) {
    return 'Kolor $number';
  }

  @override
  String get demoPurchaseResult =>
      'Tylko wersja demonstracyjna. Nie dokonano żadnej płatności i nie aktywowano żadnej subskrypcji';

  @override
  String get demoRestoreResult =>
      'Tryb demonstracyjny: przywracanie sklepu nie jest podłączone';

  @override
  String get backupSavedResult => 'Zapisano kopię zapasową';

  @override
  String get backupCancelledResult => 'Zapisywanie anulowane';

  @override
  String get backupRestoredResult => 'Przywrócono kopię zapasową';

  @override
  String get conversionSavedResult =>
      'Przeliczenie waluty. Kopia zapasowa została zapisana';

  @override
  String get conversionCancelledResult =>
      'Tworzenie kopii zapasowej anulowane. Nic nie zostało zmienione';

  @override
  String get copiedBudgetsTitle => 'Budżety skopiowane';

  @override
  String get copiedBudgetsDescription =>
      'Dotychczasowe limity zostały zachowane';

  @override
  String get copiedBudgetsResult =>
      'Skopiowano poprzedni miesiąc. Istniejące limity zostały utrzymane';

  @override
  String get categoryExpenseGroceries => 'Artykuły spożywcze';

  @override
  String get categoryExpenseCafe => 'Kawiarnie i restauracje';

  @override
  String get categoryExpenseTransport => 'Transport';

  @override
  String get categoryExpenseHome => 'Dom i rachunki';

  @override
  String get categoryExpenseShopping => 'Zakupy';

  @override
  String get categoryExpenseHealth => 'Zdrowie';

  @override
  String get categoryExpenseFun => 'Rozrywka';

  @override
  String get categoryExpenseEducation => 'Edukacja';

  @override
  String get categoryExpenseTravel => 'Podróż';

  @override
  String get categoryExpenseOther => 'Inne';

  @override
  String get categoryIncomeSalary => 'Wynagrodzenie';

  @override
  String get categoryIncomeFreelance => 'Praca na zlecenie';

  @override
  String get categoryIncomeGift => 'Prezenty';

  @override
  String get categoryIncomeInvestments => 'Inwestycje';

  @override
  String get categoryIncomeOther => 'Inne dochody';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kategorii',
      many: '$count kategorii',
      few: '$count kategorie',
      one: '$count kategoria',
      zero: 'Brak kategorii',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => 'Kontynuuj';

  @override
  String get senfyPremium => 'Senfy Premium';

  @override
  String get couldNotOpenYourData => 'Nie można otworzyć danych';

  @override
  String get yourDatabaseHasNotBeenResetRetry =>
      'Twoja baza danych nie została zresetowana. Spróbuj ponownie otworzyć';

  @override
  String get retry => 'Ponów próbę';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return 'Budżet · $category';
  }

  @override
  String get searchCategories => 'Kategorie wyszukiwania';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => 'Wyczyść wyszukiwanie';

  @override
  String get noMatchingCategories => 'Brak pasujących kategorii';

  @override
  String get tryAnotherCategoryQuery =>
      'Spróbuj innej nazwy lub wyczyść wyszukiwanie';

  @override
  String get resetFilters => 'Zresetuj';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transakcji',
      many: '$count transakcji',
      few: '$count transakcje',
      one: '$count transakcja',
      zero: 'Brak transakcji',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode => 'Tryb testowy · Brak rzeczywistych opłat';

  @override
  String get subscriptionUnknown => 'Stan subskrypcji niedostępny';

  @override
  String get subscriptionNetwork =>
      'Nie można połączyć się z usługą subskrypcji — sprawdź połączenie i spróbuj ponownie';

  @override
  String get subscriptionConfiguration =>
      'Zakupy nie są skonfigurowane dla tej wersji aplikacji';

  @override
  String get subscriptionUnavailable =>
      'Plany subskrypcji są niedostępne — spróbuj ponownie później';

  @override
  String get subscriptionNotAllowed =>
      'Sklep nie mógł sfinalizować zakupu — sprawdź swoje konto i ustawienia płatności';

  @override
  String get subscriptionUnsupported =>
      'Subskrypcje są dostępne w aplikacjach na iOS i Androida';

  @override
  String get subscriptionBusy => 'Operacja subskrypcji już trwa';

  @override
  String get subscriptionError =>
      'Nie można ukończyć akcji subskrypcji — spróbuj ponownie';

  @override
  String get subscriptionPurchased => 'Aktywowano dostęp Premium';

  @override
  String get subscriptionPurchaseThankYou =>
      'Dziękujemy za subskrypcję!\nZawsze możesz napisać do pomocy technicznej z uwagami dotyczącymi aplikacji lub pomysłami na ulepszenia';

  @override
  String get subscriptionRestored => 'Przywrócono dostęp Premium';

  @override
  String get subscriptionNothingToRestore =>
      'Nie znaleziono aktywnego zakupu Premium';

  @override
  String get subscriptionPending =>
      'Płatność oczekuje na zatwierdzenie — dostęp Premium zostanie aktywowany po potwierdzeniu';

  @override
  String get subscriptionEntitlementMissing =>
      'Zakup został zakończony, ale dostęp Premium nie został przyznany — spróbuj przywrócić zakupy';

  @override
  String get subscriptionRestoreDescription =>
      'Przywróć dostęp z poprzednich zakupów';

  @override
  String subscriptionRenewsOn(String date) {
    return 'Odnowienie: $date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return 'Dostęp do $date';
  }

  @override
  String get weekly => 'Co tydzień';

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
  String get historyFiltersTitle => 'Filtry';

  @override
  String get currentLanguage => 'Bieżący język';

  @override
  String get searchLanguages => 'Szukaj języka';

  @override
  String get noMatchingLanguages => 'Nie znaleziono języków';

  @override
  String get tryAnotherLanguageQuery => 'Spróbuj innej nazwy lub kodu języka';

  @override
  String get chooseAMonth => 'Wybierz miesiąc';

  @override
  String get pickerDone => 'Gotowe';

  @override
  String undoSecondsRemaining(int seconds) {
    return 'Pozostało $seconds s na cofnięcie';
  }

  @override
  String get currentMonth => 'Bieżący miesiąc';

  @override
  String get currentYear => 'Bieżący rok';

  @override
  String get returnToCurrentMonth => 'Do bieżącego miesiąca';

  @override
  String get returnToCurrentYear => 'Do bieżącego roku';

  @override
  String get searchCurrencies => 'Kod lub symbol waluty';

  @override
  String get noMatchingCurrencies => 'Nie znaleziono walut';

  @override
  String get tryAnotherCurrencyQuery =>
      'Spróbuj innego kodu lub symbolu waluty';

  @override
  String get premiumAdFreeTitle => 'Bez reklam';

  @override
  String get premiumAdFreeDescription =>
      'Premium usuwa reklamy z całej aplikacji';

  @override
  String get addTransactionDiscoveryMessage =>
      'Wydatek czy przychód? Zapisz go kilkoma dotknięciami';

  @override
  String get onboardingQuickStartTitle => 'Pierwsza transakcja w 3 krokach';

  @override
  String onboardingStartStep(String buttonLabel) {
    return 'Naciśnij „$buttonLabel” poniżej';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return 'Na ekranie „$overviewLabel” naciśnij + na dole pośrodku';
  }

  @override
  String get onboardingSaveStep =>
      'Wpisz kwotę, wybierz kategorię i zapisz transakcję';

  @override
  String get discoveryOverviewMessage =>
      'Zobacz, ile zostało i na co wydajesz pieniądze';

  @override
  String get discoveryHistoryMessage =>
      'Każda transakcja pod ręką — z wyszukiwaniem i filtrami';

  @override
  String get discoveryAnalyticsMessage =>
      'Śledź wydatki i planuj budżet z Premium';

  @override
  String get discoverySettingsMessage =>
      'Dostosuj Senfy i zapisz kopię swoich danych';

  @override
  String get discoveryNext => 'Dalej';

  @override
  String get discoveryBack => 'Wstecz';

  @override
  String get discoverySkip => 'Pomiń';

  @override
  String get discoveryDone => 'Gotowe';

  @override
  String discoveryStepProgress(int current, int total) {
    return '$current z $total';
  }

  @override
  String categoryFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kategorii',
      many: '$count kategorii',
      few: '$count kategorie',
      one: '$count kategoria',
    );
    return '$_temp0';
  }

  @override
  String get categoryArchiveTitle => 'Archiwum kategorii';

  @override
  String categoryArchiveCount(int count) {
    return 'Archiwum ($count)';
  }

  @override
  String get categoryArchiveDescription =>
      'Te kategorie są ukryte przy dodawaniu transakcji, ale pozostają w historii i raportach';

  @override
  String get categoryArchiveEmpty =>
      'Nie ma jeszcze zarchiwizowanych kategorii';

  @override
  String get categoryArchiveEmptyDescription =>
      'Kategorie tego typu pojawią się tutaj po zarchiwizowaniu';

  @override
  String get categoryListEmptyDescription =>
      'Dodaj kategorię przyciskiem + lub przywróć ją z archiwum';

  @override
  String get categoryArchivedResult => 'Kategoria przeniesiona do archiwum';

  @override
  String get categoryRestoredResult => 'Kategoria przywrócona na listę';

  @override
  String get premiumUnlimitedCategoriesTitle => 'Własne kategorie bez limitu';

  @override
  String get premiumUnlimitedCategoriesDescription =>
      'Twórz dowolną liczbę kategorii wydatków i przychodów';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Do $limit własnych kategorii',
      one: 'Do $limit własnej kategorii',
    );
    return '$_temp0';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return 'Wykorzystano: $used z $limit';
  }

  @override
  String get customCategoryLimitDescription =>
      'Wersja podstawowa: wspólny limit dla wydatków i przychodów, bez zarchiwizowanych kategorii';

  @override
  String get expenseAdded => 'Wydatek dodany';

  @override
  String get incomeAdded => 'Przychód dodany';

  @override
  String get keepTransaction => 'Zachowaj';

  @override
  String get categoryAdded => 'Kategoria dodana';

  @override
  String get transactionUpdated => 'Transakcja zaktualizowana';

  @override
  String get transactionNoteLabel => 'Notatka';

  @override
  String get optionalFieldHint => 'Opcjonalnie';

  @override
  String get deleteAmountDigit => 'Usuń ostatni znak';

  @override
  String get clearAmount => 'Przytrzymaj, aby wyczyścić kwotę';

  @override
  String transactionDateToday(String date) {
    return 'Dzisiaj, $date';
  }

  @override
  String get noAvailableCategories => 'Brak dostępnych kategorii';

  @override
  String get manageCategoriesHint =>
      'Dodaj kategorię lub przywróć ją z archiwum w ustawieniach';

  @override
  String get saveNote => 'Zapisz notatkę';

  @override
  String get welcomeHeadline => 'Wiedz, dokąd\ntrafiają Twoje pieniądze';

  @override
  String get welcomeDescription =>
      'Przychody, wydatki i saldo w jednym miejscu';

  @override
  String get welcomePrivacy => 'Twoje wpisy są przechowywane na urządzeniu';

  @override
  String get addTransactionNote => 'Dodaj notatkę';

  @override
  String get transactionActions => 'Działania transakcji';

  @override
  String get adsPrivacySubtitle => 'Prywatność';

  @override
  String get adsPrivacyTitle => 'Ustawienia reklam';

  @override
  String get adsPrivacyUnavailable =>
      'Nie udało się otworzyć ustawień reklam. Spróbuj ponownie później';

  @override
  String get privacyPolicy => 'Polityka prywatności';

  @override
  String get termsOfUse => 'Warunki użytkowania';

  @override
  String get legalSectionTitle => 'Informacje prawne';

  @override
  String get legalDocumentPendingTitle => 'Dokument jest przygotowywany';

  @override
  String get legalDocumentPendingBody =>
      'Dokument publiczny będzie dostępny tutaj przed premierą. To tymczasowy ekran do testowania interfejsu';

  @override
  String get subscriptionBillingDisclosure =>
      'Subskrypcja odnawia się automatycznie, dopóki nie anulujesz jej w ustawieniach sklepu. Usunięcie aplikacji nie anuluje subskrypcji';

  @override
  String get adsSectionTitle => 'Reklamy';

  @override
  String get adsPrivacyNotRequired =>
      'Google nie wymaga obecnie formularza ustawień prywatności dla tego urządzenia';

  @override
  String get externalLinkUnavailable =>
      'Nie udało się otworzyć linku. Spróbuj ponownie później';

  @override
  String get currentSubscriptionPlan => 'Obecny plan';

  @override
  String get upgradeToPremium => 'Przejdź na Premium';

  @override
  String get contactSupport => 'Skontaktuj się z pomocą';

  @override
  String get cancelSubscription => 'Anuluj subskrypcję';

  @override
  String get aboutApp => 'O aplikacji';

  @override
  String get additionalSettings => 'Dodatkowe';

  @override
  String get supportMessageIntro =>
      'Opisz, co się stało lub co możemy poprawić';

  @override
  String get supportMessageHint => 'Twoja wiadomość';

  @override
  String get supportReplyHint =>
      'Użyjemy tego adresu, aby odpowiedzieć na Twoją wiadomość';

  @override
  String get supportMessageSend => 'Wyślij wiadomość';

  @override
  String get supportMessageSending => 'Wysyłanie…';

  @override
  String get supportMessageAccepted => 'Wiadomość wysłana';

  @override
  String get supportMessageInvalid =>
      'Wpisz wiadomość o długości do 2000 znaków';

  @override
  String get supportConnectionFailed => 'Nie udało się połączyć';

  @override
  String get supportConnectionHint => 'Sprawdź połączenie z internetem';

  @override
  String get supportConnectionRetry => 'Spróbuj ponownie';

  @override
  String get supportConnectionChecking => 'Łączenie…';

  @override
  String get supportMessageNetwork =>
      'Nie udało się potwierdzić wysłania. Tekst został zachowany — spróbuj ponownie';

  @override
  String get supportMessageRateLimited =>
      'Zbyt wiele żądań. Spróbuj ponownie za chwilę';

  @override
  String get supportMessageUnavailable =>
      'Pomoc jest teraz niedostępna. Tekst został zachowany — spróbuj później';

  @override
  String get supportEmailLabel => 'E-mail do odpowiedzi';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => 'Podaj poprawny adres e-mail';

  @override
  String get supportCooldownHint => 'Możesz wysłać jedną wiadomość co 10 minut';

  @override
  String supportCooldownUntil(String time) {
    return 'Kolejną wiadomość możesz wysłać o $time';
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
  String get reviewAccessCode => 'Kod dostępu';

  @override
  String get reviewAccessActivate => 'Aktywuj';

  @override
  String get reviewAccessCheck => 'Sprawdź dostęp';

  @override
  String get reviewAccessDisconnect => 'Wyłącz dostęp';

  @override
  String get reviewAccessMissing =>
      'Dostęp do Premium nie został jeszcze przyznany — sprawdź ponownie później';

  @override
  String get reviewAccessGranted => 'Dostęp do Premium został aktywowany';

  @override
  String get reviewAccessDisconnected => 'Dostęp został wyłączony';

  @override
  String get reviewAccessInvalidCode => 'Wpisz prawidłowy kod dostępu';

  @override
  String get reviewAccessUnavailable => 'Kody dostępu są obecnie niedostępne';

  @override
  String get reviewAccessAlreadyPremium =>
      'Premium jest już aktywne — kod dostępu nie jest potrzebny';

  @override
  String get companionHome => 'Dom';

  @override
  String get companionIntroTitle => 'Mały przyjaciel Twoich finansów';

  @override
  String get companionIntroDescription =>
      'Zapisuj wydatki, buduj dobre nawyki i urządź przytulny dom dla swojego towarzysza';

  @override
  String get companionProfile => 'Poznaj towarzysza';

  @override
  String get companionNameHint => 'Wybierz imię od 1 do 24 znaków';

  @override
  String get companionPet => 'Pogłaszcz towarzysza';

  @override
  String get companionRoom => 'Twój pokój';

  @override
  String get companionDecorate => 'Urządź';

  @override
  String get companionPlan => 'Miesięczny plan wydatków';

  @override
  String get companionPlanDescription =>
      'Ustal łączny limit wydatków na ten miesiąc';

  @override
  String get companionRemaining => 'Pozostało w planie';

  @override
  String get companionBudgetBasis =>
      'Wydatki zapisane do dziś · Prognoza powyżej 110% limitu oznacza szybsze tempo';

  @override
  String get companionTasks => 'Zadania';

  @override
  String get companionDaily => 'Podsumuj dzień';

  @override
  String get companionDailyDescription =>
      'Sprawdź dzisiejsze wpisy i potwierdź, że wszystko zapisano';

  @override
  String get companionNoActivity => 'Dziś bez transakcji';

  @override
  String get companionRecorded => 'Wszystko zapisane';

  @override
  String get companionWeekly => 'Podsumowanie tygodnia';

  @override
  String get companionWeeklyDescription =>
      'Sprawdź przychody, wydatki i największą kategorię z ubiegłego tygodnia';

  @override
  String get companionFirstPlan => 'Utwórz pierwszy plan';

  @override
  String get companionFirstPlanDescription =>
      'Pierwszy limit miesięczny daje jeden punkt troski';

  @override
  String get companionRewardDescription =>
      'Zapisuj finanse, dbaj o zwierzaka i wykonuj zadania, by zdobywać serduszka i odblokowywać rzeczy do domu';

  @override
  String get companionCompleted => 'Ukończono';

  @override
  String get companionEquip => 'Umieść w pokoju';

  @override
  String get companionPreview => 'Podgląd';

  @override
  String get companionRemove => 'Usuń z pokoju';

  @override
  String get companionBackup => 'Kopia danych towarzysza';

  @override
  String get companionBackupDescription =>
      'Towarzysz, pokój, nagrody i limit · Dane finansowe są zapisywane osobno';

  @override
  String get companionBackupConfirm =>
      'Zastąpić towarzysza, pokój, nagrody i limit tą kopią? Dane finansowe pozostaną bez zmian';

  @override
  String get companionWeekCategory => 'Największa kategoria wydatków';

  @override
  String get companionProgressError =>
      'Nie można wczytać towarzysza · Spróbuj ponownie lub przywróć jego kopię';

  @override
  String companionCareMarks(int count) {
    return 'Punkty troski: $count';
  }

  @override
  String companionUnlockAt(int count) {
    return 'Wymagane punkty troski: $count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Kot',
      'dog': 'Pies',
      'other': 'Kot',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': 'Ustalmy plan i znajdźmy wspólny rytm',
      'calm': 'Zapisane wydatki mieszczą się w planie',
      'concerned': 'Wydatki rosną szybciej niż plan · Sprawdźmy to razem',
      'joyful': 'Trochę troski, trochę radości — świetnie',
      'other': 'Ustalmy plan i znajdźmy wspólny rytm',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': 'Proste legowisko',
      'simpleRug': 'Prosty dywanik',
      'ball': 'Piłka',
      'stripedRug': 'Dywanik w paski',
      'fern': 'Paproć',
      'wovenBed': 'Wiklinowe legowisko',
      'garland': 'Girlanda',
      'plush': 'Pluszowy królik',
      'starWallpaper': 'Tapeta w gwiazdy',
      'cloudBed': 'Legowisko chmurka',
      'moonLamp': 'Lampa księżycowa',
      'constellation': 'Gwiazdozbiór',
      'bookStack': 'Stos książek',
      'sunPillow': 'Słoneczna poduszka',
      'flowerVase': 'Wazon ze stokrotkami',
      'dreamMobile': 'Karuzela snów',
      'leafRug': 'Dywan liść',
      'patchworkBed': 'Patchworkowe legowisko',
      'other': 'Proste legowisko',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return 'Poziom $level';
  }

  @override
  String get companionClaimReward => 'Odbierz nagrodę';

  @override
  String get companionNextRewards => 'Kolejne nagrody';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Mrrr!',
      'dog': 'Hau! Cześć',
      'other': 'Mrrr!',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription =>
      'Zapisuj finanse, dbaj o zwierzaka i wykonuj zadania, by zdobywać serduszka i odblokowywać rzeczy do domu';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': 'Zapisane wydatki: $target',
      'income': 'Zapisane przychody: $target',
      'recordDays': 'Dni z nowymi wpisami: $target',
      'dailyReviews': 'Codzienne przeglądy finansów: $target',
      'weeklyReviews': 'Przeglądy tygodniowe: $target',
      'petDays': 'Dni głaskania zwierzaka: $target',
      'decorationDays': 'Dni urządzania domu: $target',
      'backupDays': 'Dni zapisywania postępów: $target',
      'planMonths': 'Miesiące z planem: $target',
      'other': 'Zadania: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'Prototyp Spine';

  @override
  String get companionSpineHint =>
      'Sowa demonstracyjna Spine: przesuń palcem po scenie, by się odwróciła, lub dotknij, by zobaczyć reakcję';

  @override
  String get companionAnimationPause => 'Wstrzymaj animację';

  @override
  String get companionAnimationResume => 'Wznów animację';
}
