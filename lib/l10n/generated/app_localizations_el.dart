// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get developmentAccessIsActive => 'Η πρόσβαση ανάπτυξης είναι ενεργή';

  @override
  String get moreInsightIntoYourEveryday =>
      'Περισσότερος έλεγχος · Χωρίς διαφημίσεις';

  @override
  String get preferences => 'Προτιμήσεις';

  @override
  String get language => 'Γλώσσα';

  @override
  String get appearance => 'Εμφάνιση';

  @override
  String get light => 'Φωτεινό';

  @override
  String get dark => 'Σκούρο';

  @override
  String get system => 'Συστήματος';

  @override
  String get currency => 'Νόμισμα';

  @override
  String get categories => 'Κατηγορίες';

  @override
  String get personalizeYourTracker => 'Εξατομικεύστε τον ιχνηλάτη';

  @override
  String get yourData => 'Τα δεδομένα σας';

  @override
  String get backupCopyLabel => 'Αντίγραφο ασφαλείας';

  @override
  String get backupRestoreLabel => 'Επαναφορά';

  @override
  String get backupStorageWarning =>
      'Πριν διαγράψετε την εφαρμογή, μεταφέρετε το αντίγραφο ασφαλείας σε άλλη τοποθεσία';

  @override
  String get backupStorageHelpTitle => 'Πού αποθηκεύεται το αντίγραφο;';

  @override
  String get backupStorageIosTitle => 'Στο iOS';

  @override
  String get backupStorageIphoneLocation => 'Αρχεία → Στο iPhone μου → Senfy';

  @override
  String get backupStorageAndroidTitle => 'Σε Android';

  @override
  String get backupStorageAndroidLocation =>
      'Επιλέξτε φάκελο κατά την αποθήκευση του αντιγράφου';

  @override
  String get backupStorageRemovalTitle => 'Προστατέψτε το αντίγραφο ασφαλείας';

  @override
  String get backupStorageRemovalHint =>
      'Στο iPhone, η διαγραφή του Senfy διαγράφει και τα αντίγραφα ασφαλείας στον φάκελο της εφαρμογής\n\nΠριν διαγράψετε την εφαρμογή, ανοίξτε τα Αρχεία και μεταφέρετε το αντίγραφο στο iCloud Drive ή σε άλλον φάκελο εκτός Senfy';

  @override
  String settingsAppVersion(String version) {
    return 'Έκδοση $version';
  }

  @override
  String get saveBackup => 'Αποθήκευση αντιγράφου';

  @override
  String get keepACopyOutsideTheDatabase =>
      'Κρατήστε ένα αντίγραφο εκτός της βάσης δεδομένων';

  @override
  String get restoreBackup => 'Επαναφορά δεδομένων';

  @override
  String get replaceDataFromASenfyFile =>
      'Αντικαταστήστε τα δεδομένα από ένα αρχείο Senfy';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      'Στο iPhone, τα αποθηκευμένα αντίγραφα ασφαλείας βρίσκονται στα Αρχεία → Στο iPhone μου → Senfy. Αντιγράψτε τα αλλού πριν διαγράψετε την εφαρμογή. Στο Android, επιλέξτε έναν προορισμό κατά την αποθήκευση του';

  @override
  String get subscription => 'Συνδρομή';

  @override
  String get demoModeNoCharges => 'Λειτουργία επίδειξης · Χωρίς χρεώσεις';

  @override
  String get restorePurchases => 'Επαναφορά αγορών';

  @override
  String get availableAfterStoreSetup =>
      'Διαθέσιμο μετά την εγκατάσταση του καταστήματος';

  @override
  String get demoModeRealPurchasesAreNotConnected =>
      'Λειτουργία επίδειξης: οι πραγματικές αγορές δεν συνδέονται';

  @override
  String get manageSubscription => 'Διαχείριση συνδρομής';

  @override
  String get noActiveStoreSubscription =>
      'Δεν υπάρχει ενεργή συνδρομή καταστήματος';

  @override
  String get thereIsNoStoreSubscriptionToManage =>
      'Δεν υπάρχει συνδρομή καταστήματος για διαχείριση σε λειτουργία επίδειξης';

  @override
  String get developmentTools => 'Εργαλεία ανάπτυξης';

  @override
  String get testPremiumAccess => 'Δοκιμαστική πρόσβαση Premium';

  @override
  String get developmentAccessNotice =>
      'Ορατό μόνο στο περιβάλλον DEV. Δεν προσομοιώνει πραγματική αγορά και δεν περιλαμβάνεται στα αντίγραφα ασφαλείας';

  @override
  String get free => 'Δωρεάν';

  @override
  String get premiumActive => 'Premium ενεργό';

  @override
  String get premiumExpired => 'Premium έληξε';

  @override
  String get madeForAMoreMindfulEverydayV1 =>
      'Φτιαγμένο για μια πιο προσεκτική καθημερινότητα';

  @override
  String get backupSaved => 'Το αντίγραφο ασφαλείας αποθηκεύτηκε';

  @override
  String get savingCancelled => 'Η αποθήκευση ακυρώθηκε';

  @override
  String get replaceYourData => 'Αντικατάσταση των δεδομένων σας;';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      'Όλες οι συναλλαγές, οι κατηγορίες, οι προϋπολογισμοί και οι ρυθμίσεις θα αντικατασταθούν';

  @override
  String get backupRestoreSaveHint =>
      'Αποθηκεύστε ένα αντίγραφο των τωρινών δεδομένων για να μπορείτε να τα επαναφέρετε αργότερα';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get replaceWithoutSaving => 'Αντικατάσταση χωρίς αποθήκευση';

  @override
  String get saveAndRestore => 'Αποθήκευση και επαναφορά';

  @override
  String get backupRestored => 'Αποκαταστάθηκε το αντίγραφο ασφαλείας';

  @override
  String get newCategory => 'Νέα κατηγορία';

  @override
  String get expenses => 'Έξοδα';

  @override
  String get income => 'Έσοδα';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      'Το Free περιλαμβάνει 3 ενεργές προσαρμοσμένες κατηγορίες. Οι αρχειοθετημένες κατηγορίες παραμένουν στις αναφορές σας';

  @override
  String get archived => 'Αρχειοθετήθηκε';

  @override
  String get builtIn => 'Ενσωματωμένο';

  @override
  String get custom => 'Προσαρμοσμένη';

  @override
  String get restoreCategory => 'Επαναφορά κατηγορίας';

  @override
  String get archiveCategory => 'Αρχειοθέτηση κατηγορίας';

  @override
  String get editCategory => 'Επεξεργασία κατηγορίας';

  @override
  String get name => 'Όνομα';

  @override
  String get expense => 'Δαπάνη';

  @override
  String get icon => 'ΕΙΚΟΝΙΔΙΟ';

  @override
  String get color => 'ΧΡΩΜΑ';

  @override
  String get color2 => 'Χρώμα';

  @override
  String get enterACategoryName => 'Εισαγάγετε ένα όνομα κατηγορίας';

  @override
  String get saveCategory => 'Αποθήκευση κατηγορίας';

  @override
  String get changeCurrency => 'Αλλαγή νομίσματος';

  @override
  String get oneCurrencyAClearPicture => 'Ένα νόμισμα. Μια καθαρή εικόνα';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      'Όλες οι συναλλαγές και οι προϋπολογισμοί θα μετατραπούν χρησιμοποιώντας μία τιμή που παρέχετε. Δεν πρόκειται για μετατροπή ιστορικού ποσοστού';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd =>
      'Επιλέξτε το νόμισμα για τις συναλλαγές και τις αναφορές σας';

  @override
  String get newCurrency => 'Νέο νόμισμα';

  @override
  String get exchangeRate => 'Συναλλαγματική ισοτιμία';

  @override
  String get previewConversion => 'Προεπισκόπηση μετατροπής';

  @override
  String get saveCurrency => 'Αποθήκευση νομίσματος';

  @override
  String get beforeAfter => 'Πριν → Μετά το';

  @override
  String transactionsBudgets(String value1, String value2) {
    return 'Συναλλαγές: $value1 · Προϋπολογισμοί: $value2';
  }

  @override
  String get budget => 'Προϋπολογισμός';

  @override
  String get eachAmountIsRoundedToTheNew =>
      'Κάθε ποσό στρογγυλοποιείται στη μικρότερη μονάδα του νέου νομίσματος. Πρέπει να αποθηκευτεί ένα αντίγραφο ασφαλείας πριν από τη μετατροπή';

  @override
  String get saveBackupConvert =>
      'Αποθήκευση αντιγράφων ασφαλείας και μετατροπή';

  @override
  String get convertAllYourData => 'Μετατροπή όλων των δεδομένων σας;';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      'Οι συναλλαγές και οι προϋπολογισμοί θα αλλάξουν. Για να το αναιρέσετε αργότερα, επαναφέρετε το αντίγραφο ασφαλείας. Απαιτείται αποθήκευση αντιγράφου ασφαλείας';

  @override
  String get currencyConvertedBackupSaved =>
      'Το νόμισμα μετατράπηκε. Το αντίγραφο ασφαλείας αποθηκεύτηκε';

  @override
  String get backupCancelledNothingWasChanged =>
      'Η δημιουργία αντιγράφων ασφαλείας ακυρώθηκε. Δεν άλλαξε τίποτα';

  @override
  String get premiumCategoriesShortTitle => 'Απεριόριστες κατηγορίες';

  @override
  String get analyticsPremiumTitle => 'Περισσότερος έλεγχος';

  @override
  String get analyticsPremiumTitleAccent => 'στα οικονομικά σας';

  @override
  String get analyticsPremiumDescription =>
      'Το Premium ξεκλειδώνει λεπτομερείς αναφορές και μηνιαία σχέδια δαπανών. Να τι θα πάρετε:';

  @override
  String get analyticsComparisonTitle => 'Συγκρίνετε περιόδους';

  @override
  String get analyticsComparisonDescription =>
      'Δείτε πώς αλλάζουν τα έσοδα και τα έξοδα ανά μήνα, έτος και κατηγορία';

  @override
  String get analyticsTrendsTitle => 'Ετήσιες τάσεις';

  @override
  String get analyticsTrendsDescription =>
      'Εντοπίστε τους μήνες με τις υψηλότερες δαπάνες σας σε ένα ενιαίο γράφημα';

  @override
  String get savedBudgets => 'Αποθηκευμένοι προϋπολογισμοί';

  @override
  String get savedBudgetsReadOnly =>
      'Οι προϋπολογισμοί σας είναι ακόμα εδώ. Η δημιουργία και η επεξεργασία προϋπολογισμών απαιτεί Premium';

  @override
  String get thisPeriodIsStillInProgress =>
      'Αυτή η περίοδος είναι ακόμη σε εξέλιξη';

  @override
  String get aBiggerPicture => 'Μια μεγαλύτερη εικόνα';

  @override
  String get compareMonthsAndYearsSpotChangesBy =>
      'Συγκρίνετε μήνες και χρόνια, εντοπίστε τις αλλαγές ανά κατηγορία και εξερευνήστε τις ετήσιες τάσεις σας';

  @override
  String get yearAtAGlance => 'Έτος με μια ματιά';

  @override
  String get categoryBudgets => 'Προϋπολογισμοί κατηγορίας';

  @override
  String get addBudgetShort => 'Προσθήκη';

  @override
  String get addBudget => 'Προσθήκη προϋπολογισμού';

  @override
  String get previousMonth => 'Προηγούμενος μήνας';

  @override
  String get nextMonth => 'Τον επόμενο μήνα';

  @override
  String get spendWithAPlan => 'Δαπάνες με πρόγραμμα';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS =>
      'Ορίστε μηνιαία όρια κατηγορίας. Δείτε τι απομένει πριν από την επόμενη αγορά';

  @override
  String get aPlanStartsHere => 'Ένα σχέδιο ξεκινά εδώ';

  @override
  String get chooseACategoryAndAMonthlySpending =>
      'Επιλέξτε μια κατηγορία και ένα μηνιαίο όριο δαπανών';

  @override
  String get createBudget => 'Δημιουργία προϋπολογισμού';

  @override
  String get previousMonthCopiedExistingLimitsWereKept =>
      'Αντιγράφηκε ο προηγούμενος μήνας. Τα υπάρχοντα όρια διατηρήθηκαν';

  @override
  String get copyPreviousMonth => 'Αντιγράψτε τον προηγούμενο μήνα';

  @override
  String get illustrationYourReportsUnlockWithPremium =>
      'Εικονογράφηση · Οι αναφορές σας ξεκλειδώνουν με Premium';

  @override
  String get explorePremium => 'Ανακαλύψτε το Premium';

  @override
  String get comparedWithThePreviousPeriod => 'Σύγκριση περιόδων';

  @override
  String get byCategory => 'Κατά κατηγορία';

  @override
  String get analyticsNoPreviousExpenses =>
      'Δεν υπήρχαν έξοδα την προηγούμενη περίοδο';

  @override
  String get analyticsNoPreviousIncome =>
      'Δεν υπήρχαν έσοδα την προηγούμενη περίοδο';

  @override
  String analyticsAmountIncreased(String amount) {
    return '$amount περισσότερα';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return '$amount λιγότερα';
  }

  @override
  String get analyticsAmountUnchanged => 'Χωρίς αλλαγή';

  @override
  String get noPreviousAmount => 'Δεν υπάρχει προηγούμενο ποσό';

  @override
  String overBudgetBy(String value1) {
    return 'Υπέρβαση κατά $value1';
  }

  @override
  String left(String value1) {
    return 'Απομένουν $value1';
  }

  @override
  String get monthlyBudget => 'Μηνιαίος προϋπολογισμός';

  @override
  String get category => 'Κατηγορία';

  @override
  String get spendingLimit => 'Όριο δαπανών';

  @override
  String get saveBudget => 'Εξοικονόμηση προϋπολογισμού';

  @override
  String get budgetActions => 'Ενέργειες προϋπολογισμού';

  @override
  String get deleteBudget => 'Διαγραφή προϋπολογισμού';

  @override
  String get overview => 'Σύνοψη';

  @override
  String get transactions => 'Συναλλαγές';

  @override
  String get insights => 'Ανάλυση';

  @override
  String get settings => 'Ρυθμίσεις';

  @override
  String get storedOnYourDevice => 'Αποθηκευμένο στη συσκευή σας';

  @override
  String get makeRoomForWhatMatters => 'Κάντε χώρο για ό,τι έχει σημασία';

  @override
  String get everyLittleDetailInOnePlace =>
      'Κάθε μικρή λεπτομέρεια, σε ένα μέρος';

  @override
  String get understandYourMoneyALittleBetter =>
      'Κατανοήστε τα χρήματά σας λίγο καλύτερα';

  @override
  String get yourMoneyYourPreferences => 'Τα χρήματά σας. Οι προτιμήσεις σας';

  @override
  String get recentTransactions => 'Πρόσφατες συναλλαγές';

  @override
  String get seeAll => 'Δείτε όλα τα';

  @override
  String get aFreshStart => 'Μια νέα αρχή';

  @override
  String get addYourFirstExpenseOrIncomeTo =>
      'Προσθέστε τα πρώτα σας έξοδα ή έσοδα για να δείτε τα χρήματά σας με μια ματιά';

  @override
  String get addTransaction => 'Προσθήκη συναλλαγής';

  @override
  String get addExpense => 'Προσθήκη εξόδων';

  @override
  String get history => 'Ιστορικό';

  @override
  String get searchNotes => 'Σημειώσεις αναζήτησης';

  @override
  String get all => 'Όλα';

  @override
  String get allCategories => 'Όλες οι κατηγορίες';

  @override
  String get applyFilters => 'Εφαρμόστε';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Επιλέχθηκαν $count κατηγορίες',
      one: 'Επιλέχθηκε $count κατηγορία',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => 'Εκκαθάριση κατηγοριών';

  @override
  String get nothingHereYet => 'Τίποτα εδώ ακόμα';

  @override
  String get tryAnotherPeriodOrFilterOrAdd =>
      'Δοκιμάστε άλλη περίοδο ή φίλτρο ή προσθέστε μια συναλλαγή';

  @override
  String get month => 'Μήνας';

  @override
  String get year => 'Έτος';

  @override
  String get previousPeriod => 'Προηγούμενη περίοδος';

  @override
  String get chooseAYear => 'Επιλέξτε ένα χρόνο';

  @override
  String get nextPeriod => 'Επόμενη περίοδος';

  @override
  String get currentPeriod => 'Τρέχουσα περίοδος';

  @override
  String get remainingThisPeriod => 'Υπόλοιπο περιόδου';

  @override
  String get whereItAllGoes => 'Κατανομή εξόδων';

  @override
  String get totalSpent => 'ΣΥΝΟΛΙΚΑ ΕΞΟΔΑ';

  @override
  String categories2(String value1) {
    return 'Κατηγορίες $value1';
  }

  @override
  String get yourFirstExpenseWillBringThisChart =>
      'Η πρώτη σας δαπάνη θα ζωντανέψει αυτό το γράφημα';

  @override
  String get newTransaction => 'Νέα συναλλαγή';

  @override
  String get editTransaction => 'Επεξεργασία συναλλαγής';

  @override
  String get amount => 'Ποσό';

  @override
  String get category2 => 'ΚΑΤΗΓΟΡΙΑ';

  @override
  String get date => 'Ημερομηνία';

  @override
  String get noteOptional => 'Σημείωση (προαιρετικό)';

  @override
  String get saveTransaction => 'Αποθήκευση συναλλαγής';

  @override
  String get deleteTransaction => 'Διαγραφή συναλλαγής';

  @override
  String get deleteAction => 'Διαγραφή';

  @override
  String get deleteTransactionConfirmation =>
      'Η συναλλαγή θα αφαιρεθεί από το ιστορικό και τα σύνολα της περιόδου θα υπολογιστούν ξανά';

  @override
  String get chooseACategory => 'Επιλέξτε μια κατηγορία';

  @override
  String get transactionDeleted => 'Η συναλλαγή διαγράφηκε';

  @override
  String get undo => 'Αναίρεση';

  @override
  String get close => 'Κλείσιμο';

  @override
  String get makeSpaceForEveryPartOfYour =>
      'Κάντε χώρο για κάθε μέρος της ζωής σας';

  @override
  String get seeHowYourHabitsChangeOverTime =>
      'Δείτε πώς αλλάζουν οι συνήθειές σας με την πάροδο του χρόνου';

  @override
  String get giveEveryCategoryALittleDirection =>
      'Δώστε σε κάθε κατηγορία μια μικρή κατεύθυνση';

  @override
  String get moreClarityMorePossibilities =>
      'Περισσότερη ευκρίνεια. Περισσότερες δυνατότητες';

  @override
  String get unlimitedCustomCategories =>
      'Απεριόριστες προσαρμοσμένες κατηγορίες';

  @override
  String get periodComparisonsYearlyTrends =>
      'Συγκρίσεις περιόδων & ετήσιες τάσεις';

  @override
  String get monthlyCategoryBudgets => 'Μηνιαίοι προϋπολογισμοί κατηγορίας';

  @override
  String get yearly => 'Ετήσια';

  @override
  String get monthly => 'Μηνιαία';

  @override
  String get demo => 'Επίδειξη';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      'DEMO MODE · Χωρίς χρεώσεις\nΟι αγορές στο κατάστημα δεν είναι συνδεδεμένες. Οι τιμές θα εμφανιστούν μετά τη ρύθμιση του καταστήματος';

  @override
  String get demoOnlyNoPaymentWasMadeAnd =>
      'Μόνο επίδειξη. Δεν έγινε πληρωμή και δεν ενεργοποιήθηκε καμία συνδρομή';

  @override
  String get previewSubscription => 'Προεπισκόπηση συνδρομής';

  @override
  String get demoModeStoreRestorationIsNotConnected =>
      'Λειτουργία επίδειξης: η επαναφορά καταστήματος δεν είναι συνδεδεμένη';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      'Χωρίς δοκιμαστική περίοδο. Η πραγματική διαχείριση συνδρομών θα είναι διαθέσιμη όταν συνδεθούν οι πληρωμές καταστήματος';

  @override
  String get yourCurrency => 'Το νόμισμά σας';

  @override
  String get letSGetStarted => 'Ας ξεκινήσουμε';

  @override
  String get noRegistrationRequired => 'Χωρίς εγγραφή';

  @override
  String get appName => 'Senfy';

  @override
  String get continueFree => 'Συνεχίστε δωρεάν';

  @override
  String get categoryRequired => 'Επιλέξτε μια κατηγορία';

  @override
  String get errorAmount => 'Εισαγάγετε ένα ποσό';

  @override
  String get errorPrecision =>
      'Χρησιμοποιήστε τον αριθμό των δεκαδικών ψηφίων που υποστηρίζονται από αυτό το νόμισμα';

  @override
  String get errorRate =>
      'Εισαγάγετε μια θετική συναλλαγματική ισοτιμία (έως 12 δεκαδικά ψηφία)';

  @override
  String get errorBackup =>
      'Αυτό το αντίγραφο ασφαλείας είναι κατεστραμμένο ή χρησιμοποιεί μη υποστηριζόμενη μορφή';

  @override
  String get errorStaleConversion =>
      'Τα δεδομένα σας άλλαξαν. Παρακαλούμε δείτε ξανά τη μετατροπή';

  @override
  String get errorConversion =>
      'Ελέγξτε τα δεδομένα σας. Τα ποσά που έχουν μετατραπεί πρέπει να παραμένουν πάνω από το μηδέν και εντός του εύρους';

  @override
  String get errorBudgetExists =>
      'Υπάρχει ήδη προϋπολογισμός για αυτή την κατηγορία στον επιλεγμένο μήνα';

  @override
  String get errorBudgetChanged => 'Ο προϋπολογισμός άλλαξε — ανοίξτε τον ξανά';

  @override
  String get errorGeneric =>
      'Δεν ήταν δυνατή η ολοκλήρωση αυτής της ενέργειας. Τα αποθηκευμένα δεδομένα σας είναι ασφαλή. Δοκιμάστε ξανά';

  @override
  String get errorUndo =>
      'Δεν είναι δυνατή η αναίρεση μετά την αλλαγή νομίσματος. Επαναφέρετε ένα αντίγραφο ασφαλείας εάν χρειάζεται';

  @override
  String get uiKit => 'κιτ διεπαφής χρήστη';

  @override
  String get uiKitDescription =>
      'Κοινόχρηστα εξαρτήματα και διακριτικά σχεδίασης';

  @override
  String get primaryAction => 'Κύρια δράση';

  @override
  String get secondaryAction => 'Δευτερεύουσα δράση';

  @override
  String get inputExample => 'Παράδειγμα εισόδου';

  @override
  String get loadingData => 'Άνοιγμα του ιχνηλάτη σας…';

  @override
  String get noActiveCategories =>
      'Επαναφέρετε μια κατηγορία στις Ρυθμίσεις για να προσθέσετε μια συναλλαγή';

  @override
  String iconColor(int number) {
    return 'Χρώμα $number';
  }

  @override
  String get demoPurchaseResult =>
      'Μόνο επίδειξη. Δεν έγινε πληρωμή και δεν ενεργοποιήθηκε καμία συνδρομή';

  @override
  String get demoRestoreResult =>
      'Λειτουργία επίδειξης: η επαναφορά καταστήματος δεν είναι συνδεδεμένη';

  @override
  String get backupSavedResult => 'Το αντίγραφο ασφαλείας αποθηκεύτηκε';

  @override
  String get backupCancelledResult => 'Η αποθήκευση ακυρώθηκε';

  @override
  String get backupRestoredResult => 'Αποκαταστάθηκε το αντίγραφο ασφαλείας';

  @override
  String get conversionSavedResult =>
      'Το νόμισμα μετατράπηκε. Το αντίγραφο ασφαλείας αποθηκεύτηκε';

  @override
  String get conversionCancelledResult =>
      'Η δημιουργία αντιγράφων ασφαλείας ακυρώθηκε. Δεν άλλαξε τίποτα';

  @override
  String get copiedBudgetsTitle => 'Οι προϋπολογισμοί αντιγράφηκαν';

  @override
  String get copiedBudgetsDescription => 'Τα υπάρχοντα όρια διατηρήθηκαν';

  @override
  String get copiedBudgetsResult =>
      'Αντιγράφηκε ο προηγούμενος μήνας. Τα υπάρχοντα όρια διατηρήθηκαν';

  @override
  String get categoryExpenseGroceries => 'Παντοπωλεία';

  @override
  String get categoryExpenseCafe => 'Καφετέριες και εστιατόρια';

  @override
  String get categoryExpenseTransport => 'Μεταφορές';

  @override
  String get categoryExpenseHome => 'Σπίτι και λογαριασμοί';

  @override
  String get categoryExpenseShopping => 'Αγορές';

  @override
  String get categoryExpenseHealth => 'Υγεία';

  @override
  String get categoryExpenseFun => 'Ψυχαγωγία';

  @override
  String get categoryExpenseEducation => 'Εκπαίδευση';

  @override
  String get categoryExpenseTravel => 'Ταξίδι';

  @override
  String get categoryExpenseOther => 'Άλλο';

  @override
  String get categoryIncomeSalary => 'Μισθός';

  @override
  String get categoryIncomeFreelance => 'Ελεύθερο επάγγελμα';

  @override
  String get categoryIncomeGift => 'Δώρα';

  @override
  String get categoryIncomeInvestments => 'Επενδύσεις';

  @override
  String get categoryIncomeOther => 'Λοιπά έσοδα';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κατηγορίες',
      one: '$count κατηγορία',
      zero: 'Δεν υπάρχουν κατηγορίες',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => 'Συνέχεια';

  @override
  String get senfyPremium => 'Senfy Premium';

  @override
  String get couldNotOpenYourData =>
      'Δεν ήταν δυνατό το άνοιγμα των δεδομένων σας';

  @override
  String get yourDatabaseHasNotBeenResetRetry =>
      'Δεν έχει γίνει επαναφορά της βάσης δεδομένων σας. Δοκιμάστε ξανά να το ανοίξετε';

  @override
  String get retry => 'Δοκιμάστε ξανά το';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return 'Προϋπολογισμός · $category';
  }

  @override
  String get searchCategories => 'Κατηγορίες αναζήτησης';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => 'Εκκαθάριση αναζήτησης';

  @override
  String get noMatchingCategories =>
      'Δεν υπάρχουν κατηγορίες που να ταιριάζουν';

  @override
  String get tryAnotherCategoryQuery =>
      'Δοκιμάστε άλλο όνομα ή διαγράψτε την αναζήτηση';

  @override
  String get resetFilters => 'Επαναφορά';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count συναλλαγές',
      one: '$count συναλλαγή',
      zero: 'Δεν υπάρχουν συναλλαγές',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode =>
      'Δοκιμαστική λειτουργία · Χωρίς πραγματικές χρεώσεις';

  @override
  String get subscriptionUnknown => 'Η κατάσταση συνδρομής δεν είναι διαθέσιμη';

  @override
  String get subscriptionNetwork =>
      'Δεν ήταν δυνατή η σύνδεση στην υπηρεσία συνδρομών — ελέγξτε τη σύνδεσή σας και δοκιμάστε ξανά';

  @override
  String get subscriptionConfiguration =>
      'Οι αγορές δεν έχουν διαμορφωθεί για αυτήν την έκδοση της εφαρμογής';

  @override
  String get subscriptionUnavailable =>
      'Τα προγράμματα συνδρομής δεν είναι διαθέσιμα — δοκιμάστε ξανά αργότερα';

  @override
  String get subscriptionNotAllowed =>
      'Το κατάστημα δεν μπόρεσε να ολοκληρώσει την αγορά — ελέγξτε τον λογαριασμό σας και τις ρυθμίσεις πληρωμής';

  @override
  String get subscriptionUnsupported =>
      'Οι συνδρομές είναι διαθέσιμες στις εφαρμογές iOS και Android';

  @override
  String get subscriptionBusy =>
      'Μια λειτουργία συνδρομής βρίσκεται ήδη σε εξέλιξη';

  @override
  String get subscriptionError =>
      'Δεν ήταν δυνατή η ολοκλήρωση της ενέργειας συνδρομής — δοκιμάστε ξανά';

  @override
  String get subscriptionPurchased => 'Η πρόσβαση Premium ενεργοποιήθηκε';

  @override
  String get subscriptionPurchaseThankYou =>
      'Ευχαριστούμε για τη συνδρομή σας!\nΜπορείτε πάντα να επικοινωνείτε με την υποστήριξη για σχόλια σχετικά με την εφαρμογή ή ιδέες για βελτιώσεις';

  @override
  String get subscriptionRestored => 'Η πρόσβαση Premium αποκαταστάθηκε';

  @override
  String get subscriptionNothingToRestore => 'Δεν βρέθηκε ενεργή αγορά Premium';

  @override
  String get subscriptionPending =>
      'Η πληρωμή εκκρεμεί έγκριση — η πρόσβαση Premium θα ενεργοποιηθεί μετά την επιβεβαίωση';

  @override
  String get subscriptionEntitlementMissing =>
      'Η αγορά ολοκληρώθηκε, αλλά η πρόσβαση Premium δεν είναι διαθέσιμη — δοκιμάστε να επαναφέρετε τις αγορές';

  @override
  String get subscriptionRestoreDescription =>
      'Επαναφορά πρόσβασης από προηγούμενες αγορές';

  @override
  String subscriptionRenewsOn(String date) {
    return 'Ανανέωση στις $date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return 'Πρόσβαση μέχρι $date';
  }

  @override
  String get weekly => 'Εβδομαδιαία';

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
  String get historyFiltersTitle => 'Φίλτρα';

  @override
  String get currentLanguage => 'Τρέχουσα γλώσσα';

  @override
  String get searchLanguages => 'Αναζήτηση γλώσσας';

  @override
  String get noMatchingLanguages => 'Δεν βρέθηκαν γλώσσες';

  @override
  String get tryAnotherLanguageQuery => 'Δοκιμάστε άλλο όνομα ή κωδικό γλώσσας';

  @override
  String get chooseAMonth => 'Επιλέξτε μήνα';

  @override
  String get pickerDone => 'Τέλος';

  @override
  String undoSecondsRemaining(int seconds) {
    return 'Απομένουν $seconds δ για αναίρεση';
  }

  @override
  String get currentMonth => 'Τρέχων μήνας';

  @override
  String get currentYear => 'Τρέχον έτος';

  @override
  String get returnToCurrentMonth => 'Στον τρέχοντα μήνα';

  @override
  String get returnToCurrentYear => 'Στο τρέχον έτος';

  @override
  String get searchCurrencies => 'Κωδικός ή σύμβολο νομίσματος';

  @override
  String get noMatchingCurrencies => 'Δεν βρέθηκαν νομίσματα';

  @override
  String get tryAnotherCurrencyQuery =>
      'Δοκιμάστε άλλον κωδικό ή σύμβολο νομίσματος';

  @override
  String get premiumAdFreeTitle => 'Χωρίς διαφημίσεις';

  @override
  String get premiumAdFreeDescription =>
      'Το Premium αφαιρεί τις διαφημίσεις από όλη την εφαρμογή';

  @override
  String get addTransactionDiscoveryMessage =>
      'Έξοδο ή έσοδο; Καταγράψτε το με λίγα αγγίγματα';

  @override
  String get onboardingQuickStartTitle => 'Η πρώτη σας συναλλαγή σε 3 βήματα';

  @override
  String onboardingStartStep(String buttonLabel) {
    return 'Πατήστε «$buttonLabel» παρακάτω';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return 'Στην οθόνη «$overviewLabel», πατήστε + κάτω στο κέντρο';
  }

  @override
  String get onboardingSaveStep =>
      'Εισαγάγετε ένα ποσό, επιλέξτε κατηγορία και αποθηκεύστε τη συναλλαγή';

  @override
  String get discoveryOverviewMessage =>
      'Δείτε τι απομένει και πού πηγαίνουν τα χρήματά σας';

  @override
  String get discoveryHistoryMessage =>
      'Κάθε συναλλαγή στη διάθεσή σας, με αναζήτηση και φίλτρα';

  @override
  String get discoveryAnalyticsMessage =>
      'Παρακολουθήστε έξοδα και σχεδιάστε προϋπολογισμούς με το Premium';

  @override
  String get discoverySettingsMessage =>
      'Προσαρμόστε το Senfy και κρατήστε αντίγραφο των δεδομένων σας';

  @override
  String get discoveryNext => 'Επόμενο';

  @override
  String get discoveryBack => 'Πίσω';

  @override
  String get discoverySkip => 'Παράλειψη';

  @override
  String get discoveryDone => 'Τέλος';

  @override
  String discoveryStepProgress(int current, int total) {
    return '$current από $total';
  }

  @override
  String categoryFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κατηγορίες',
      one: '$count κατηγορία',
    );
    return '$_temp0';
  }

  @override
  String get categoryArchiveTitle => 'Αρχείο κατηγοριών';

  @override
  String categoryArchiveCount(int count) {
    return 'Αρχείο ($count)';
  }

  @override
  String get categoryArchiveDescription =>
      'Αυτές οι κατηγορίες κρύβονται κατά την προσθήκη συναλλαγών, αλλά παραμένουν στο ιστορικό και στις αναφορές';

  @override
  String get categoryArchiveEmpty => 'Δεν υπάρχουν αρχειοθετημένες κατηγορίες';

  @override
  String get categoryArchiveEmptyDescription =>
      'Οι κατηγορίες αυτού του τύπου θα εμφανιστούν εδώ όταν τις αρχειοθετήσετε';

  @override
  String get categoryListEmptyDescription =>
      'Προσθέστε κατηγορία με το + ή επαναφέρετε μία από το αρχείο';

  @override
  String get categoryArchivedResult => 'Η κατηγορία μεταφέρθηκε στο αρχείο';

  @override
  String get categoryRestoredResult => 'Η κατηγορία επανήλθε στη λίστα';

  @override
  String get premiumUnlimitedCategoriesTitle =>
      'Απεριόριστες δικές σας κατηγορίες';

  @override
  String get premiumUnlimitedCategoriesDescription =>
      'Δημιουργήστε όσες κατηγορίες εξόδων και εσόδων χρειάζεστε';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Έως $limit προσωπικές κατηγορίες',
      one: 'Έως $limit προσωπική κατηγορία',
    );
    return '$_temp0';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return 'Σε χρήση: $used από $limit';
  }

  @override
  String get customCategoryLimitDescription =>
      'Βασική έκδοση: κοινό όριο για έξοδα και έσοδα· οι αρχειοθετημένες κατηγορίες δεν μετρούν';

  @override
  String get expenseAdded => 'Το έξοδο προστέθηκε';

  @override
  String get incomeAdded => 'Το έσοδο προστέθηκε';

  @override
  String get keepTransaction => 'Διατήρηση';

  @override
  String get categoryAdded => 'Η κατηγορία προστέθηκε';

  @override
  String get transactionUpdated => 'Η συναλλαγή ενημερώθηκε';

  @override
  String get transactionNoteLabel => 'Σημείωση';

  @override
  String get optionalFieldHint => 'Προαιρετικό';

  @override
  String get deleteAmountDigit => 'Διαγραφή τελευταίου χαρακτήρα';

  @override
  String get clearAmount => 'Πατήστε παρατεταμένα για εκκαθάριση του ποσού';

  @override
  String transactionDateToday(String date) {
    return 'Σήμερα, $date';
  }

  @override
  String get noAvailableCategories => 'Δεν υπάρχουν διαθέσιμες κατηγορίες';

  @override
  String get manageCategoriesHint =>
      'Προσθέστε μια κατηγορία ή επαναφέρετε μια από το αρχείο στις ρυθμίσεις';

  @override
  String get saveNote => 'Αποθήκευση σημείωσης';

  @override
  String get welcomeHeadline => 'Δείτε πού\nπηγαίνουν τα χρήματά σας';

  @override
  String get welcomeDescription => 'Έσοδα, έξοδα και υπόλοιπο σε ένα μέρος';

  @override
  String get welcomePrivacy => 'Οι εγγραφές αποθηκεύονται στη συσκευή σας';

  @override
  String get addTransactionNote => 'Προσθήκη σημείωσης';

  @override
  String get transactionActions => 'Ενέργειες συναλλαγής';

  @override
  String get adsPrivacySubtitle => 'Απόρρητο';

  @override
  String get adsPrivacyTitle => 'Ρυθμίσεις διαφημίσεων';

  @override
  String get adsPrivacyUnavailable =>
      'Δεν ήταν δυνατό το άνοιγμα των ρυθμίσεων διαφημίσεων. Δοκιμάστε ξανά αργότερα';

  @override
  String get privacyPolicy => 'Πολιτική απορρήτου';

  @override
  String get termsOfUse => 'Όροι χρήσης';

  @override
  String get legalSectionTitle => 'Νομικές πληροφορίες';

  @override
  String get legalDocumentPendingTitle => 'Το έγγραφο προετοιμάζεται';

  @override
  String get legalDocumentPendingBody =>
      'Το δημόσιο έγγραφο θα είναι διαθέσιμο εδώ πριν από την κυκλοφορία. Αυτή είναι μια προσωρινή οθόνη για δοκιμή της διεπαφής';

  @override
  String get subscriptionBillingDisclosure =>
      'Η συνδρομή ανανεώνεται αυτόματα μέχρι να την ακυρώσετε στις ρυθμίσεις του καταστήματος. Η διαγραφή της εφαρμογής δεν ακυρώνει τη συνδρομή';

  @override
  String get adsSectionTitle => 'Διαφημίσεις';

  @override
  String get adsPrivacyNotRequired =>
      'Η Google δεν απαιτεί προς το παρόν φόρμα επιλογών απορρήτου για αυτήν τη συσκευή';

  @override
  String get externalLinkUnavailable =>
      'Δεν ήταν δυνατό το άνοιγμα του συνδέσμου. Δοκιμάστε ξανά αργότερα';

  @override
  String get currentSubscriptionPlan => 'Τρέχον πρόγραμμα';

  @override
  String get upgradeToPremium => 'Αναβάθμιση σε Premium';

  @override
  String get contactSupport => 'Επικοινωνία με την υποστήριξη';

  @override
  String get cancelSubscription => 'Ακύρωση συνδρομής';

  @override
  String get aboutApp => 'Σχετικά με την εφαρμογή';

  @override
  String get additionalSettings => 'Πρόσθετες ρυθμίσεις';

  @override
  String get supportMessageIntro =>
      'Πείτε μας τι συνέβη ή τι μπορούμε να βελτιώσουμε';

  @override
  String get supportMessageHint => 'Το μήνυμά σας';

  @override
  String get supportReplyHint =>
      'Θα χρησιμοποιήσουμε αυτό το email για να σας απαντήσουμε';

  @override
  String get supportMessageSend => 'Αποστολή';

  @override
  String get supportMessageSending => 'Αποστολή…';

  @override
  String get supportMessageAccepted => 'Το μήνυμα στάλθηκε';

  @override
  String get supportMessageInvalid => 'Γράψτε ένα μήνυμα έως 2000 χαρακτήρες';

  @override
  String get supportConnectionFailed => 'Η σύνδεση απέτυχε';

  @override
  String get supportConnectionHint => 'Ελέγξτε τη σύνδεσή σας στο διαδίκτυο';

  @override
  String get supportConnectionRetry => 'Δοκιμάστε ξανά';

  @override
  String get supportConnectionChecking => 'Σύνδεση…';

  @override
  String get supportMessageNetwork =>
      'Δεν επιβεβαιώθηκε η αποστολή. Το κείμενο διατηρήθηκε — δοκιμάστε ξανά';

  @override
  String get supportMessageRateLimited =>
      'Πάρα πολλά αιτήματα. Δοκιμάστε ξανά λίγο αργότερα';

  @override
  String get supportMessageUnavailable =>
      'Η υποστήριξη δεν είναι διαθέσιμη. Το κείμενο διατηρήθηκε — δοκιμάστε αργότερα';

  @override
  String get supportEmailLabel => 'Email για απάντηση';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => 'Εισαγάγετε μια έγκυρη διεύθυνση email';

  @override
  String get supportCooldownHint =>
      'Μπορείτε να στέλνετε ένα μήνυμα κάθε 10 λεπτά';

  @override
  String supportCooldownUntil(String time) {
    return 'Μπορείτε να στείλετε νέο μήνυμα στις $time';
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
  String get reviewAccessCode => 'Κωδικός πρόσβασης';

  @override
  String get reviewAccessActivate => 'Ενεργοποίηση';

  @override
  String get reviewAccessCheck => 'Έλεγχος πρόσβασης';

  @override
  String get reviewAccessDisconnect => 'Απενεργοποίηση πρόσβασης';

  @override
  String get reviewAccessMissing =>
      'Η πρόσβαση στο Premium δεν έχει παραχωρηθεί ακόμη — ελέγξτε ξανά αργότερα';

  @override
  String get reviewAccessGranted => 'Η πρόσβαση στο Premium ενεργοποιήθηκε';

  @override
  String get reviewAccessDisconnected => 'Η πρόσβαση απενεργοποιήθηκε';

  @override
  String get reviewAccessInvalidCode =>
      'Εισαγάγετε έναν έγκυρο κωδικό πρόσβασης';

  @override
  String get reviewAccessUnavailable =>
      'Οι κωδικοί πρόσβασης δεν είναι διαθέσιμοι αυτή τη στιγμή';

  @override
  String get reviewAccessAlreadyPremium =>
      'Το Premium είναι ήδη ενεργό — δεν χρειάζεται κωδικός πρόσβασης';

  @override
  String get companionHome => 'Σπίτι';

  @override
  String get companionIntroTitle => 'Ένας μικρός φίλος για τα οικονομικά σου';

  @override
  String get companionIntroDescription =>
      'Κατάγραψε τα χρήματά σου, χτίσε καλές συνήθειες και φτιάξε ένα ζεστό σπίτι για τον φίλο σου';

  @override
  String get companionProfile => 'Γνώρισε τον φίλο σου';

  @override
  String get companionNameHint => 'Διάλεξε όνομα με 1–24 χαρακτήρες';

  @override
  String get companionPet => 'Χάιδεψε τον φίλο σου';

  @override
  String get companionRoom => 'Το δωμάτιό σου';

  @override
  String get companionDecorate => 'Διακόσμηση';

  @override
  String get companionPlan => 'Μηνιαίο πλάνο εξόδων';

  @override
  String get companionPlanDescription =>
      'Όρισε συνολικό όριο εξόδων για αυτόν τον μήνα';

  @override
  String get companionRemaining => 'Υπόλοιπο πλάνου';

  @override
  String get companionBudgetBasis =>
      'Καταγεγραμμένα έξοδα έως σήμερα · Πρόβλεψη πάνω από το 110% του ορίου δείχνει ταχύτερο ρυθμό';

  @override
  String get companionTasks => 'Αποστολές';

  @override
  String get companionDaily => 'Έλεγξε τη σημερινή μέρα';

  @override
  String get companionDailyDescription =>
      'Έλεγξε τις σημερινές εγγραφές και επιβεβαίωσε ότι καταγράφηκαν όλα';

  @override
  String get companionNoActivity => 'Καμία συναλλαγή σήμερα';

  @override
  String get companionRecorded => 'Όλα καταγράφηκαν';

  @override
  String get companionWeekly => 'Εβδομαδιαία ανασκόπηση';

  @override
  String get companionWeeklyDescription =>
      'Δες έσοδα, έξοδα και τη μεγαλύτερη κατηγορία της προηγούμενης εβδομάδας';

  @override
  String get companionFirstPlan => 'Φτιάξε το πρώτο πλάνο';

  @override
  String get companionFirstPlanDescription =>
      'Το πρώτο μηνιαίο όριο δίνει έναν πόντο φροντίδας';

  @override
  String get companionRewardDescription =>
      'Κατάγραψε τα οικονομικά σου, φρόντισε το ζωάκι σου και ολοκλήρωσε αποστολές για καρδιές και νέα αντικείμενα για το σπίτι';

  @override
  String get companionCompleted => 'Ολοκληρώθηκε';

  @override
  String get companionEquip => 'Τοποθέτηση στο δωμάτιο';

  @override
  String get companionPreview => 'Προεπισκόπηση';

  @override
  String get companionRemove => 'Αφαίρεση από το δωμάτιο';

  @override
  String get companionBackup => 'Αντίγραφο του φίλου';

  @override
  String get companionBackupDescription =>
      'Φίλος, δωμάτιο, ανταμοιβές και όριο · Τα οικονομικά αποθηκεύονται χωριστά';

  @override
  String get companionBackupConfirm =>
      'Αντικατάσταση φίλου, δωματίου, ανταμοιβών και ορίου με αυτό το αντίγραφο; Τα οικονομικά διατηρούνται';

  @override
  String get companionWeekCategory => 'Μεγαλύτερη κατηγορία εξόδων';

  @override
  String get companionProgressError =>
      'Δεν φορτώθηκε ο φίλος · Δοκίμασε ξανά ή επανάφερε το αντίγραφό του';

  @override
  String companionCareMarks(int count) {
    return 'Πόντοι φροντίδας: $count';
  }

  @override
  String companionUnlockAt(int count) {
    return 'Απαιτούμενοι πόντοι: $count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Γάτα',
      'dog': 'Σκύλος',
      'other': 'Γάτα',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': 'Ας φτιάξουμε πλάνο και ας βρούμε μαζί τον ρυθμό σου',
      'calm': 'Τα καταγεγραμμένα έξοδα είναι εντός πλάνου',
      'concerned':
          'Τα έξοδα τρέχουν πιο γρήγορα από το πλάνο · Ας τα δούμε μαζί',
      'joyful': 'Λίγη φροντίδα, λίγη χαρά — μπράβο',
      'other': 'Ας φτιάξουμε πλάνο και ας βρούμε μαζί τον ρυθμό σου',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': 'Απλό κρεβάτι',
      'simpleRug': 'Απλό χαλάκι',
      'ball': 'Μπάλα',
      'stripedRug': 'Ριγέ χαλάκι',
      'fern': 'Φτέρη',
      'wovenBed': 'Ψάθινο κρεβάτι',
      'garland': 'Γιρλάντα',
      'plush': 'Λούτρινο κουνελάκι',
      'starWallpaper': 'Ταπετσαρία αστεριών',
      'cloudBed': 'Κρεβάτι σύννεφο',
      'moonLamp': 'Φωτιστικό φεγγάρι',
      'constellation': 'Αστερισμός',
      'bookStack': 'Στοίβα βιβλίων',
      'sunPillow': 'Μαξιλάρι ήλιος',
      'flowerVase': 'Βάζο με μαργαρίτες',
      'dreamMobile': 'Κρεμαστό ονείρων',
      'leafRug': 'Χαλί φύλλο',
      'patchworkBed': 'Κρεβατάκι πατσγουόρκ',
      'other': 'Απλό κρεβάτι',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return 'Επίπεδο $level';
  }

  @override
  String get companionClaimReward => 'Λήψη ανταμοιβής';

  @override
  String get companionNextRewards => 'Επόμενες ανταμοιβές';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Γουργουρ!',
      'dog': 'Γαβ! Γεια',
      'other': 'Γουργουρ!',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription =>
      'Κατάγραψε τα οικονομικά σου, φρόντισε το ζωάκι σου και ολοκλήρωσε αποστολές για καρδιές και νέα αντικείμενα για το σπίτι';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': 'Καταγεγραμμένα έξοδα: $target',
      'income': 'Καταγεγραμμένα έσοδα: $target',
      'recordDays': 'Ημέρες με νέες εγγραφές: $target',
      'dailyReviews': 'Ημερήσιοι οικονομικοί έλεγχοι: $target',
      'weeklyReviews': 'Εβδομαδιαίες ανασκοπήσεις: $target',
      'petDays': 'Ημέρες με χάδια: $target',
      'decorationDays': 'Ημέρες διακόσμησης: $target',
      'backupDays': 'Ημέρες αποθήκευσης προόδου: $target',
      'planMonths': 'Μήνες με πλάνο: $target',
      'other': 'Αποστολές: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'Πρωτότυπο Spine';

  @override
  String get companionSpineHint =>
      'Δοκιμαστική κουκουβάγια Spine: σύρε στη σκηνή για να γυρίσει ή άγγιξέ τη για να αντιδράσει';

  @override
  String get companionAnimationPause => 'Παύση κίνησης';

  @override
  String get companionAnimationResume => 'Συνέχιση κίνησης';
}
