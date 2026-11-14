// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get developmentAccessIsActive => 'L\'accès au développement est actif';

  @override
  String get moreInsightIntoYourEveryday => 'Plus de contrôle · Sans publicité';

  @override
  String get preferences => 'Préférences';

  @override
  String get language => 'Langue';

  @override
  String get appearance => 'Apparence';

  @override
  String get light => 'Clair';

  @override
  String get dark => 'Sombre';

  @override
  String get system => 'Système';

  @override
  String get currency => 'Devise';

  @override
  String get categories => 'Catégories';

  @override
  String get personalizeYourTracker => 'Personnalisez votre tracker';

  @override
  String get yourData => 'Vos données';

  @override
  String get backupCopyLabel => 'Sauvegarde';

  @override
  String get backupRestoreLabel => 'Restauration';

  @override
  String get backupStorageWarning =>
      'Avant de supprimer l’application, déplacez la sauvegarde ailleurs';

  @override
  String get backupStorageHelpTitle => 'Où est stockée la sauvegarde ?';

  @override
  String get backupStorageIosTitle => 'Sous iOS';

  @override
  String get backupStorageIphoneLocation => 'Fichiers → Sur mon iPhone → Senfy';

  @override
  String get backupStorageAndroidTitle => 'Sur Android';

  @override
  String get backupStorageAndroidLocation =>
      'Choisissez un dossier lors de l’enregistrement de la sauvegarde';

  @override
  String get backupStorageRemovalTitle => 'Protégez votre sauvegarde';

  @override
  String get backupStorageRemovalHint =>
      'Sur iPhone, supprimer Senfy supprime aussi les sauvegardes dans le dossier de l’application\n\nAvant de supprimer l’application, ouvrez Fichiers et déplacez votre sauvegarde vers iCloud Drive ou un autre dossier en dehors de Senfy';

  @override
  String settingsAppVersion(String version) {
    return 'Version $version';
  }

  @override
  String get saveBackup => 'Enregistrer une copie';

  @override
  String get keepACopyOutsideTheDatabase =>
      'Conserver une copie en dehors de la base de données';

  @override
  String get restoreBackup => 'Restaurer les données';

  @override
  String get replaceDataFromASenfyFile =>
      'Remplacer les données d\'un fichier Senfy';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      'Sur iPhone, les sauvegardes enregistrées se trouvent dans Fichiers → Sur mon iPhone → Senfy. Copiez-les ailleurs avant de supprimer l\'application. Sur Android, choisissez une destination lors de l\'enregistrement de';

  @override
  String get subscription => 'Abonnement';

  @override
  String get demoModeNoCharges => 'Mode démo · Sans frais';

  @override
  String get restorePurchases => 'Restaurer les achats';

  @override
  String get availableAfterStoreSetup =>
      'Disponible après la configuration du magasin';

  @override
  String get demoModeRealPurchasesAreNotConnected =>
      'Mode démo : les achats réels ne sont pas connectés';

  @override
  String get manageSubscription => 'Gérer l\'abonnement';

  @override
  String get noActiveStoreSubscription =>
      'Aucun abonnement actif dans la boutique';

  @override
  String get thereIsNoStoreSubscriptionToManage =>
      'En mode démo, aucun abonnement de la boutique n’est à gérer';

  @override
  String get developmentTools => 'Outils de développement';

  @override
  String get testPremiumAccess => 'Accès Premium de test';

  @override
  String get developmentAccessNotice =>
      'Visible uniquement dans l’environnement DEV. Ne simule pas un achat réel et n\'est pas inclus dans les sauvegardes';

  @override
  String get free => 'Gratuit';

  @override
  String get premiumActive => 'Premium actif';

  @override
  String get premiumExpired => 'Premium expiré';

  @override
  String get madeForAMoreMindfulEverydayV1 =>
      'Conçu pour un quotidien plus attentif';

  @override
  String get backupSaved => 'Sauvegarde enregistrée';

  @override
  String get savingCancelled => 'Sauvegarde annulée';

  @override
  String get replaceYourData => 'Remplacer vos données ?';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      'Les opérations, catégories, budgets et paramètres seront tous remplacés';

  @override
  String get backupRestoreSaveHint =>
      'Sauvegardez vos données actuelles pour pouvoir les restaurer plus tard';

  @override
  String get cancel => 'Annuler';

  @override
  String get replaceWithoutSaving => 'Remplacer sans enregistrer';

  @override
  String get saveAndRestore => 'Enregistrer et restaurer';

  @override
  String get backupRestored => 'Sauvegarde restaurée';

  @override
  String get newCategory => 'Nouvelle catégorie';

  @override
  String get expenses => 'Dépenses';

  @override
  String get income => 'Revenus';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      'Free comprend 3 catégories personnalisées actives. Les catégories archivées restent dans vos rapports';

  @override
  String get archived => 'Archivé';

  @override
  String get builtIn => 'intégré';

  @override
  String get custom => 'Personnalisée';

  @override
  String get restoreCategory => 'Restaurer la catégorie';

  @override
  String get archiveCategory => 'Archiver la catégorie';

  @override
  String get editCategory => 'Modifier la catégorie';

  @override
  String get name => 'Nom';

  @override
  String get expense => 'Dépense';

  @override
  String get icon => 'ICÔNE';

  @override
  String get color => 'COULEUR';

  @override
  String get color2 => 'Couleur';

  @override
  String get enterACategoryName => 'Entrez un nom de catégorie';

  @override
  String get saveCategory => 'Enregistrer la catégorie';

  @override
  String get changeCurrency => 'Changer la devise';

  @override
  String get oneCurrencyAClearPicture => 'Une devise. Une image claire';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      'Toutes les transactions et tous les budgets seront convertis en utilisant le taux que vous fournissez. Il ne s\'agit pas d\'une conversion à taux historique';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd =>
      'Choisissez la devise de vos transactions et rapports';

  @override
  String get newCurrency => 'Nouvelle devise';

  @override
  String get exchangeRate => 'Taux de change';

  @override
  String get previewConversion => 'Aperçu de la conversion';

  @override
  String get saveCurrency => 'Enregistrer la devise';

  @override
  String get beforeAfter => 'Avant → Après';

  @override
  String transactionsBudgets(String value1, String value2) {
    return 'Opérations : $value1 · Budgets : $value2';
  }

  @override
  String get budget => 'Budget';

  @override
  String get eachAmountIsRoundedToTheNew =>
      'Chaque montant est arrondi à la plus petite unité de la nouvelle devise. Une sauvegarde doit être enregistrée avant la conversion';

  @override
  String get saveBackupConvert => 'Enregistrer la sauvegarde et convertir';

  @override
  String get convertAllYourData => 'Convertir toutes vos données ?';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      'Les transactions et les budgets vont changer. Pour annuler cela plus tard, restaurez la sauvegarde. L\'enregistrement d\'une sauvegarde est requis';

  @override
  String get currencyConvertedBackupSaved =>
      'Devise convertie. Sauvegarde enregistrée';

  @override
  String get backupCancelledNothingWasChanged =>
      'Sauvegarde annulée. Rien n\'a été changé';

  @override
  String get premiumCategoriesShortTitle => 'Catégories illimitées';

  @override
  String get analyticsPremiumTitle => 'Plus de contrôle';

  @override
  String get analyticsPremiumTitleAccent => 'sur vos finances';

  @override
  String get analyticsPremiumDescription =>
      'Premium déverrouille des rapports détaillés et des plans de dépenses mensuels. Voici ce que vous obtiendrez :';

  @override
  String get analyticsComparisonTitle => 'Comparer les périodes';

  @override
  String get analyticsComparisonDescription =>
      'Découvrez l\'évolution des revenus et des dépenses par mois, année et catégorie';

  @override
  String get analyticsTrendsTitle => 'Tendances annuelles';

  @override
  String get analyticsTrendsDescription =>
      'Repérez vos mois les plus dépensés dans un seul graphique';

  @override
  String get savedBudgets => 'Budgets économisés';

  @override
  String get savedBudgetsReadOnly =>
      'Vos budgets sont toujours là. La création et la modification de budgets nécessitent Premium';

  @override
  String get thisPeriodIsStillInProgress =>
      'Cette période est toujours en cours';

  @override
  String get aBiggerPicture => 'Une vue plus grande';

  @override
  String get compareMonthsAndYearsSpotChangesBy =>
      'Comparez les mois et les années, repérez les changements par catégorie et explorez vos tendances annuelles';

  @override
  String get yearAtAGlance => 'Aperçu de l\'année';

  @override
  String get categoryBudgets => 'Budgets des catégories';

  @override
  String get addBudgetShort => 'Ajouter';

  @override
  String get addBudget => 'Ajouter un budget';

  @override
  String get previousMonth => 'Mois précédent';

  @override
  String get nextMonth => 'Le mois prochain';

  @override
  String get spendWithAPlan => 'Dépenser avec un plan';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS =>
      'Définir les limites mensuelles des catégories. Voyez ce qui reste avant votre prochain achat';

  @override
  String get aPlanStartsHere => 'Un plan commence ici';

  @override
  String get chooseACategoryAndAMonthlySpending =>
      'Choisissez une catégorie et une limite de dépenses mensuelle';

  @override
  String get createBudget => 'Créer un budget';

  @override
  String get previousMonthCopiedExistingLimitsWereKept =>
      'Mois précédent copié. Les limites existantes ont été conservées';

  @override
  String get copyPreviousMonth => 'Copier le mois précédent';

  @override
  String get illustrationYourReportsUnlockWithPremium =>
      'Illustration · Vos rapports se déverrouillent avec Premium';

  @override
  String get explorePremium => 'Découvrir Premium';

  @override
  String get comparedWithThePreviousPeriod => 'Comparaison des périodes';

  @override
  String get byCategory => 'Par catégorie';

  @override
  String get analyticsNoPreviousExpenses =>
      'Aucune dépense sur la période précédente';

  @override
  String get analyticsNoPreviousIncome =>
      'Aucun revenu sur la période précédente';

  @override
  String analyticsAmountIncreased(String amount) {
    return '$amount de plus';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return '$amount de moins';
  }

  @override
  String get analyticsAmountUnchanged => 'Aucun changement';

  @override
  String get noPreviousAmount => 'Aucun montant précédent';

  @override
  String overBudgetBy(String value1) {
    return 'Dépassement de $value1';
  }

  @override
  String left(String value1) {
    return 'Reste : $value1';
  }

  @override
  String get monthlyBudget => 'Budget mensuel';

  @override
  String get category => 'Catégorie';

  @override
  String get spendingLimit => 'Limite de dépenses';

  @override
  String get saveBudget => 'Économisez le budget';

  @override
  String get budgetActions => 'Actions du budget';

  @override
  String get deleteBudget => 'Supprimer le budget';

  @override
  String get overview => 'Accueil';

  @override
  String get transactions => 'Transactions';

  @override
  String get insights => 'Analyses';

  @override
  String get settings => 'Réglages';

  @override
  String get storedOnYourDevice => 'Stocké sur votre appareil';

  @override
  String get makeRoomForWhatMatters => 'Faites de la place pour ce qui compte';

  @override
  String get everyLittleDetailInOnePlace =>
      'Chaque petit détail, au même endroit';

  @override
  String get understandYourMoneyALittleBetter =>
      'Comprendre un peu mieux votre argent';

  @override
  String get yourMoneyYourPreferences => 'Votre argent. Vos préférences';

  @override
  String get recentTransactions => 'Transactions récentes';

  @override
  String get seeAll => 'Tout voir';

  @override
  String get aFreshStart => 'Un nouveau départ';

  @override
  String get addYourFirstExpenseOrIncomeTo =>
      'Ajoutez votre première dépense ou revenu pour voir votre argent en un coup d\'œil';

  @override
  String get addTransaction => 'Ajouter une transaction';

  @override
  String get addExpense => 'Ajouter une dépense';

  @override
  String get history => 'Historique';

  @override
  String get searchNotes => 'Notes de recherche';

  @override
  String get all => 'Tous les';

  @override
  String get allCategories => 'Toutes les catégories';

  @override
  String get applyFilters => 'Appliquer';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count catégories sélectionnées',
      one: '$count catégorie sélectionnée',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => 'Effacer les catégories';

  @override
  String get nothingHereYet => 'Rien ici pour l\'instant';

  @override
  String get tryAnotherPeriodOrFilterOrAdd =>
      'Essayez une autre période ou un autre filtre, ou ajoutez une transaction';

  @override
  String get month => 'Mois';

  @override
  String get year => 'Année';

  @override
  String get previousPeriod => 'Période précédente';

  @override
  String get chooseAYear => 'Choisissez une année';

  @override
  String get nextPeriod => 'Période suivante';

  @override
  String get currentPeriod => 'Période actuelle';

  @override
  String get remainingThisPeriod => 'Solde de la période';

  @override
  String get whereItAllGoes => 'Répartition des dépenses';

  @override
  String get totalSpent => 'TOTAL DÉPENSÉ';

  @override
  String categories2(String value1) {
    return 'Catégories $value1';
  }

  @override
  String get yourFirstExpenseWillBringThisChart =>
      'Votre première dépense donnera vie à ce tableau';

  @override
  String get newTransaction => 'Nouvelle transaction';

  @override
  String get editTransaction => 'Modifier la transaction';

  @override
  String get amount => 'Montant';

  @override
  String get category2 => 'CATÉGORIE';

  @override
  String get date => 'Date';

  @override
  String get noteOptional => 'Remarque (facultatif)';

  @override
  String get saveTransaction => 'Enregistrer la transaction';

  @override
  String get deleteTransaction => 'Supprimer la transaction';

  @override
  String get deleteAction => 'Supprimer';

  @override
  String get deleteTransactionConfirmation =>
      'L’opération sera supprimée de l’historique et les totaux de la période seront recalculés';

  @override
  String get chooseACategory => 'Choisissez une catégorie';

  @override
  String get transactionDeleted => 'Transaction supprimée';

  @override
  String get undo => 'Annuler';

  @override
  String get close => 'Fermer';

  @override
  String get makeSpaceForEveryPartOfYour =>
      'Faites de la place pour chaque partie de votre vie';

  @override
  String get seeHowYourHabitsChangeOverTime =>
      'Découvrez comment vos habitudes évoluent au fil du temps';

  @override
  String get giveEveryCategoryALittleDirection =>
      'Donnez une petite direction à chaque catégorie';

  @override
  String get moreClarityMorePossibilities =>
      'Plus de clarté. Plus de possibilités';

  @override
  String get unlimitedCustomCategories =>
      'Catégories personnalisées illimitées';

  @override
  String get periodComparisonsYearlyTrends =>
      'Comparaisons de périodes et tendances annuelles';

  @override
  String get monthlyCategoryBudgets => 'Budgets mensuels des catégories';

  @override
  String get yearly => 'Annuel';

  @override
  String get monthly => 'Mensuel';

  @override
  String get demo => 'Démo';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      'MODE DÉMO · Sans frais Les achats en magasin\nne sont pas connectés. Les prix apparaîtront après la configuration du magasin';

  @override
  String get demoOnlyNoPaymentWasMadeAnd =>
      'Démo uniquement. Aucun paiement n\'a été effectué et aucun abonnement n\'a été activé';

  @override
  String get previewSubscription => 'Aperçu de l’abonnement';

  @override
  String get demoModeStoreRestorationIsNotConnected =>
      'Mode démo : la restauration du magasin n\'est pas connectée';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      'Aucune période d’essai. La véritable gestion des abonnements sera disponible lorsque les paiements en magasin seront connectés';

  @override
  String get yourCurrency => 'Votre devise';

  @override
  String get letSGetStarted => 'Commençons';

  @override
  String get noRegistrationRequired => 'Sans inscription';

  @override
  String get appName => 'Senfy';

  @override
  String get continueFree => 'Continuer gratuitement';

  @override
  String get categoryRequired => 'Choisissez une catégorie';

  @override
  String get errorAmount => 'Entrez un montant';

  @override
  String get errorPrecision =>
      'Utiliser le nombre de décimales pris en charge par cette devise';

  @override
  String get errorRate =>
      'Saisissez un taux de change positif (jusqu\'à 12 décimales)';

  @override
  String get errorBackup =>
      'Cette sauvegarde est endommagée ou utilise un format non pris en charge';

  @override
  String get errorStaleConversion =>
      'Vos données ont changé. Veuillez prévisualiser à nouveau la conversion';

  @override
  String get errorConversion =>
      'Vérifiez vos données. Les montants convertis doivent rester au-dessus de zéro et dans la plage';

  @override
  String get errorBudgetExists =>
      'Un budget existe déjà pour cette catégorie au mois sélectionné';

  @override
  String get errorBudgetChanged => 'Le budget a changé — ouvrez-le à nouveau';

  @override
  String get errorGeneric =>
      'Impossible de terminer cette action. Vos données enregistrées sont en sécurité. Veuillez réessayer';

  @override
  String get errorUndo =>
      'Annulation impossible après un changement de devise. Restaurer une sauvegarde si nécessaire';

  @override
  String get uiKit => 'Kit d\'interface utilisateur';

  @override
  String get uiKitDescription => 'Composants partagés et jetons de conception';

  @override
  String get primaryAction => 'Action primaire';

  @override
  String get secondaryAction => 'Action secondaire';

  @override
  String get inputExample => 'Exemple d\'entrée';

  @override
  String get loadingData => 'Ouverture de votre tracker…';

  @override
  String get noActiveCategories =>
      'Restaurer une catégorie dans Paramètres pour ajouter une transaction';

  @override
  String iconColor(int number) {
    return 'Couleur $number';
  }

  @override
  String get demoPurchaseResult =>
      'Démo uniquement. Aucun paiement n\'a été effectué et aucun abonnement n\'a été activé';

  @override
  String get demoRestoreResult =>
      'Mode démo : la restauration du magasin n\'est pas connectée';

  @override
  String get backupSavedResult => 'Sauvegarde enregistrée';

  @override
  String get backupCancelledResult => 'Sauvegarde annulée';

  @override
  String get backupRestoredResult => 'Sauvegarde restaurée';

  @override
  String get conversionSavedResult =>
      'Devise convertie. Sauvegarde enregistrée';

  @override
  String get conversionCancelledResult =>
      'Sauvegarde annulée. Rien n\'a été changé';

  @override
  String get copiedBudgetsTitle => 'Budgets copiés';

  @override
  String get copiedBudgetsDescription =>
      'Les limites existantes sont conservées';

  @override
  String get copiedBudgetsResult =>
      'Mois précédent copié. Les limites existantes ont été conservées';

  @override
  String get categoryExpenseGroceries => 'Épicerie';

  @override
  String get categoryExpenseCafe => 'Cafés et restaurants';

  @override
  String get categoryExpenseTransport => 'Transport';

  @override
  String get categoryExpenseHome => 'Logement et factures';

  @override
  String get categoryExpenseShopping => 'Shopping';

  @override
  String get categoryExpenseHealth => 'Santé';

  @override
  String get categoryExpenseFun => 'Divertissement';

  @override
  String get categoryExpenseEducation => 'Éducation';

  @override
  String get categoryExpenseTravel => 'Voyage';

  @override
  String get categoryExpenseOther => 'Autre';

  @override
  String get categoryIncomeSalary => 'Salaire';

  @override
  String get categoryIncomeFreelance => 'Travail indépendant';

  @override
  String get categoryIncomeGift => 'Cadeaux';

  @override
  String get categoryIncomeInvestments => 'Investissements';

  @override
  String get categoryIncomeOther => 'Autres revenus';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count catégories',
      one: '$count catégorie',
      zero: 'Aucune catégorie',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => 'Continuer';

  @override
  String get senfyPremium => 'Senfy Premium';

  @override
  String get couldNotOpenYourData => 'Impossible d\'ouvrir vos données';

  @override
  String get yourDatabaseHasNotBeenResetRetry =>
      'Votre base de données n\'a pas été réinitialisée. Réessayez de l\'ouvrir';

  @override
  String get retry => 'Réessayer';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return 'Budget · $category';
  }

  @override
  String get searchCategories => 'Catégories de recherche';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => 'Effacer la recherche';

  @override
  String get noMatchingCategories => 'Aucune catégorie correspondante';

  @override
  String get tryAnotherCategoryQuery =>
      'Essayez un autre nom ou effacez la recherche';

  @override
  String get resetFilters => 'Réinitialiser';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opérations',
      one: '$count opération',
      zero: 'Aucune opération',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode => 'Mode test · Pas de frais réels';

  @override
  String get subscriptionUnknown => 'Statut d\'abonnement indisponible';

  @override
  String get subscriptionNetwork =>
      'Impossible de se connecter au service d\'abonnement — vérifiez votre connexion et réessayez';

  @override
  String get subscriptionConfiguration =>
      'Les achats ne sont pas configurés pour cette version de l\'application';

  @override
  String get subscriptionUnavailable =>
      'Les offres d’abonnement sont indisponibles — réessayez plus tard';

  @override
  String get subscriptionNotAllowed =>
      'La boutique n’a pas pu finaliser l’achat — vérifiez votre compte et vos réglages de paiement';

  @override
  String get subscriptionUnsupported =>
      'Les abonnements sont disponibles dans les applications iOS et Android';

  @override
  String get subscriptionBusy =>
      'Une opération liée à l’abonnement est déjà en cours';

  @override
  String get subscriptionError =>
      'Impossible de terminer cette opération — réessayez';

  @override
  String get subscriptionPurchased => 'Accès Premium activé';

  @override
  String get subscriptionPurchaseThankYou =>
      'Merci pour votre abonnement !\nVous pouvez toujours contacter notre assistance pour partager vos remarques sur l’application ou vos idées d’amélioration';

  @override
  String get subscriptionRestored => 'Accès Premium restauré';

  @override
  String get subscriptionNothingToRestore =>
      'Aucun achat Premium actif n\'a été trouvé';

  @override
  String get subscriptionPending =>
      'Le paiement est en attente d\'approbation — Premium s\'activera après confirmation';

  @override
  String get subscriptionEntitlementMissing =>
      'L\'achat est terminé, mais l\'accès à Premium n\'est pas disponible — essayez de restaurer les achats';

  @override
  String get subscriptionRestoreDescription =>
      'Récupérer l’accès associé aux achats précédents';

  @override
  String subscriptionRenewsOn(String date) {
    return 'Renouvellement le $date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return 'Accès jusqu\'à $date';
  }

  @override
  String get weekly => 'Hebdomadaire';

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
  String get historyFiltersTitle => 'Filtres';

  @override
  String get currentLanguage => 'Langue actuelle';

  @override
  String get searchLanguages => 'Rechercher une langue';

  @override
  String get noMatchingLanguages => 'Aucune langue trouvée';

  @override
  String get tryAnotherLanguageQuery =>
      'Essayez un autre nom ou code de langue';

  @override
  String get chooseAMonth => 'Choisir un mois';

  @override
  String get pickerDone => 'Valider';

  @override
  String undoSecondsRemaining(int seconds) {
    return 'Annulation possible pendant $seconds s';
  }

  @override
  String get currentMonth => 'Mois en cours';

  @override
  String get currentYear => 'Année en cours';

  @override
  String get returnToCurrentMonth => 'Revenir au mois en cours';

  @override
  String get returnToCurrentYear => 'Revenir à l’année en cours';

  @override
  String get searchCurrencies => 'Code ou symbole de devise';

  @override
  String get noMatchingCurrencies => 'Aucune devise trouvée';

  @override
  String get tryAnotherCurrencyQuery =>
      'Essayez un autre code ou symbole de devise';

  @override
  String get premiumAdFreeTitle => 'Sans publicité';

  @override
  String get premiumAdFreeDescription =>
      'Premium supprime les publicités dans toute l’application';

  @override
  String get addTransactionDiscoveryMessage =>
      'Une dépense ou un revenu ? Notez-le en quelques gestes';

  @override
  String get onboardingQuickStartTitle =>
      'Votre première opération en 3 étapes';

  @override
  String onboardingStartStep(String buttonLabel) {
    return 'Appuyez sur « $buttonLabel » ci-dessous';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return 'Sur l’écran « $overviewLabel », appuyez sur + en bas au centre';
  }

  @override
  String get onboardingSaveStep =>
      'Saisissez un montant, choisissez une catégorie et enregistrez l’opération';

  @override
  String get discoveryOverviewMessage =>
      'Voyez ce qu’il reste et où va votre argent';

  @override
  String get discoveryHistoryMessage =>
      'Toutes vos opérations à portée de main, avec recherche et filtres';

  @override
  String get discoveryAnalyticsMessage =>
      'Suivez vos dépenses et préparez vos budgets avec Premium';

  @override
  String get discoverySettingsMessage =>
      'Personnalisez Senfy et sauvegardez vos données';

  @override
  String get discoveryNext => 'Suivant';

  @override
  String get discoveryBack => 'Retour';

  @override
  String get discoverySkip => 'Passer';

  @override
  String get discoveryDone => 'Terminer';

  @override
  String discoveryStepProgress(int current, int total) {
    return '$current sur $total';
  }

  @override
  String categoryFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count catégories',
      one: '$count catégorie',
    );
    return '$_temp0';
  }

  @override
  String get categoryArchiveTitle => 'Archives des catégories';

  @override
  String categoryArchiveCount(int count) {
    return 'Archives ($count)';
  }

  @override
  String get categoryArchiveDescription =>
      'Ces catégories sont masquées lors de l’ajout d’opérations, mais restent dans l’historique et les rapports';

  @override
  String get categoryArchiveEmpty => 'Aucune catégorie archivée';

  @override
  String get categoryArchiveEmptyDescription =>
      'Les catégories de ce type apparaîtront ici une fois archivées';

  @override
  String get categoryListEmptyDescription =>
      'Ajoutez une catégorie avec + ou restaurez-en une depuis les archives';

  @override
  String get categoryArchivedResult => 'Catégorie déplacée vers les archives';

  @override
  String get categoryRestoredResult => 'Catégorie rétablie dans la liste';

  @override
  String get premiumUnlimitedCategoriesTitle =>
      'Catégories personnalisées illimitées';

  @override
  String get premiumUnlimitedCategoriesDescription =>
      'Créez autant de catégories de dépenses et de revenus que nécessaire';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Jusqu’à $limit catégories personnalisées',
      one: 'Jusqu’à $limit catégorie personnalisée',
    );
    return '$_temp0';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return 'Utilisées : $used sur $limit';
  }

  @override
  String get customCategoryLimitDescription =>
      'Version de base : limite commune aux dépenses et revenus, hors catégories archivées';

  @override
  String get expenseAdded => 'Dépense ajoutée';

  @override
  String get incomeAdded => 'Revenu ajouté';

  @override
  String get keepTransaction => 'Conserver';

  @override
  String get categoryAdded => 'Catégorie ajoutée';

  @override
  String get transactionUpdated => 'Opération modifiée';

  @override
  String get transactionNoteLabel => 'Commentaire';

  @override
  String get optionalFieldHint => 'Facultatif';

  @override
  String get deleteAmountDigit => 'Supprimer le dernier caractère';

  @override
  String get clearAmount => 'Maintenez pour effacer le montant';

  @override
  String transactionDateToday(String date) {
    return 'Aujourd’hui, $date';
  }

  @override
  String get noAvailableCategories => 'Aucune catégorie disponible';

  @override
  String get manageCategoriesHint =>
      'Ajoutez une catégorie ou restaurez une catégorie archivée dans les réglages';

  @override
  String get saveNote => 'Enregistrer le commentaire';

  @override
  String get welcomeHeadline => 'Sachez où\nva votre argent';

  @override
  String get welcomeDescription => 'Revenus, dépenses et solde au même endroit';

  @override
  String get welcomePrivacy =>
      'Vos opérations sont stockées sur votre appareil';

  @override
  String get addTransactionNote => 'Ajouter une note';

  @override
  String get transactionActions => 'Actions sur l’opération';

  @override
  String get adsPrivacySubtitle => 'Confidentialité';

  @override
  String get adsPrivacyTitle => 'Préférences publicitaires';

  @override
  String get adsPrivacyUnavailable =>
      'Impossible d’ouvrir les préférences publicitaires. Réessayez plus tard';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get termsOfUse => 'Conditions d’utilisation';

  @override
  String get legalSectionTitle => 'Informations légales';

  @override
  String get legalDocumentPendingTitle => 'Document en préparation';

  @override
  String get legalDocumentPendingBody =>
      'Le document public sera disponible ici avant la sortie. Ceci est un écran provisoire pour tester l’interface';

  @override
  String get subscriptionBillingDisclosure =>
      'L’abonnement se renouvelle automatiquement jusqu’à sa résiliation dans les réglages de la boutique. Supprimer l’application ne résilie pas l’abonnement';

  @override
  String get adsSectionTitle => 'Publicité';

  @override
  String get adsPrivacyNotRequired =>
      'Google n’exige actuellement aucun formulaire d’options de confidentialité pour cet appareil';

  @override
  String get externalLinkUnavailable =>
      'Impossible d’ouvrir le lien. Réessayez plus tard';

  @override
  String get currentSubscriptionPlan => 'Offre actuelle';

  @override
  String get upgradeToPremium => 'Passer à Premium';

  @override
  String get contactSupport => 'Contacter l’assistance';

  @override
  String get cancelSubscription => 'Résilier l’abonnement';

  @override
  String get aboutApp => 'À propos de l’application';

  @override
  String get additionalSettings => 'Autres options';

  @override
  String get supportMessageIntro =>
      'Dites-nous ce qui s’est passé ou ce que nous pourrions améliorer';

  @override
  String get supportMessageHint => 'Votre message';

  @override
  String get supportReplyHint =>
      'Nous utiliserons cette adresse pour vous répondre';

  @override
  String get supportMessageSend => 'Envoyer';

  @override
  String get supportMessageSending => 'Envoi…';

  @override
  String get supportMessageAccepted => 'Message envoyé';

  @override
  String get supportMessageInvalid =>
      'Saisissez un message de 2000 caractères maximum';

  @override
  String get supportConnectionFailed => 'Connexion impossible';

  @override
  String get supportConnectionHint => 'Vérifiez votre connexion internet';

  @override
  String get supportConnectionRetry => 'Réessayer';

  @override
  String get supportConnectionChecking => 'Connexion…';

  @override
  String get supportMessageNetwork =>
      'L’envoi n’a pas pu être confirmé. Votre texte est conservé — réessayez';

  @override
  String get supportMessageRateLimited =>
      'Trop de demandes. Réessayez un peu plus tard';

  @override
  String get supportMessageUnavailable =>
      'L’assistance est indisponible. Votre texte est conservé — réessayez plus tard';

  @override
  String get supportEmailLabel => 'E-mail de réponse';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => 'Saisissez une adresse e-mail valide';

  @override
  String get supportCooldownHint =>
      'Vous pouvez envoyer un message toutes les 10 minutes';

  @override
  String supportCooldownUntil(String time) {
    return 'Vous pourrez envoyer un autre message à $time';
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
  String get reviewAccessCode => 'Code d’accès';

  @override
  String get reviewAccessActivate => 'Activer';

  @override
  String get reviewAccessCheck => 'Vérifier l’accès';

  @override
  String get reviewAccessDisconnect => 'Désactiver l’accès';

  @override
  String get reviewAccessMissing =>
      'L’accès à Premium n’a pas encore été accordé — réessayez plus tard';

  @override
  String get reviewAccessGranted => 'Accès à Premium activé';

  @override
  String get reviewAccessDisconnected => 'Accès désactivé';

  @override
  String get reviewAccessInvalidCode => 'Saisissez un code d’accès valide';

  @override
  String get reviewAccessUnavailable =>
      'Les codes d’accès sont indisponibles pour le moment';

  @override
  String get reviewAccessAlreadyPremium =>
      'Premium est déjà actif — aucun code d’accès n’est nécessaire';

  @override
  String get companionHome => 'Maison';

  @override
  String get companionIntroTitle => 'Un petit ami pour vos finances';

  @override
  String get companionIntroDescription =>
      'Suivez votre argent, créez de bonnes habitudes et aménagez un foyer douillet pour votre compagnon';

  @override
  String get companionProfile => 'Rencontrer votre compagnon';

  @override
  String get companionNameHint => 'Choisissez un nom de 1 à 24 caractères';

  @override
  String get companionPet => 'Caresser votre compagnon';

  @override
  String get companionRoom => 'Votre chambre';

  @override
  String get companionDecorate => 'Aménager';

  @override
  String get companionPlan => 'Plan de dépenses mensuel';

  @override
  String get companionPlanDescription =>
      'Fixez une limite globale de dépenses pour ce mois';

  @override
  String get companionRemaining => 'Reste dans le plan';

  @override
  String get companionBudgetBasis =>
      'Dépenses saisies jusqu’à aujourd’hui · Une prévision supérieure à 110% de la limite indique un rythme plus élevé';

  @override
  String get companionTasks => 'Missions';

  @override
  String get companionDaily => 'Faire le point aujourd’hui';

  @override
  String get companionDailyDescription =>
      'Vérifiez les opérations du jour et confirmez que tout est saisi';

  @override
  String get companionNoActivity => 'Aucune opération aujourd’hui';

  @override
  String get companionRecorded => 'Tout est saisi';

  @override
  String get companionWeekly => 'Bilan de la semaine';

  @override
  String get companionWeeklyDescription =>
      'Consultez les revenus, dépenses et la principale catégorie de la semaine passée';

  @override
  String get companionFirstPlan => 'Créer votre premier plan';

  @override
  String get companionFirstPlanDescription =>
      'Votre première limite mensuelle rapporte un point d’attention';

  @override
  String get companionRewardDescription =>
      'Note tes finances, prends soin de ton compagnon et accomplis des missions pour gagner des cœurs et débloquer des objets pour la maison';

  @override
  String get companionCompleted => 'Terminé';

  @override
  String get companionEquip => 'Placer dans la chambre';

  @override
  String get companionPreview => 'Aperçu';

  @override
  String get companionRemove => 'Retirer de la chambre';

  @override
  String get companionBackup => 'Sauvegarde du compagnon';

  @override
  String get companionBackupDescription =>
      'Compagnon, chambre, récompenses et limite mensuelle · Les finances sont sauvegardées séparément';

  @override
  String get companionBackupConfirm =>
      'Remplacer le compagnon, la chambre, les récompenses et la limite par cette copie ? Les finances sont conservées';

  @override
  String get companionWeekCategory => 'Principale catégorie de dépenses';

  @override
  String get companionProgressError =>
      'Impossible de charger le compagnon · Réessayez ou restaurez sa sauvegarde';

  @override
  String companionCareMarks(int count) {
    return 'Points d’attention : $count';
  }

  @override
  String companionUnlockAt(int count) {
    return 'Points nécessaires : $count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Chat',
      'dog': 'Chien',
      'other': 'Chat',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': 'Créons un plan pour trouver votre rythme ensemble',
      'calm': 'Vos dépenses saisies respectent le plan',
      'concerned':
          'Les dépenses avancent plus vite que prévu · Regardons ensemble',
      'joyful': 'Un peu d’attention, un peu de joie — bravo',
      'other': 'Créons un plan pour trouver votre rythme ensemble',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': 'Lit simple',
      'simpleRug': 'Tapis simple',
      'ball': 'Balle',
      'stripedRug': 'Tapis rayé',
      'fern': 'Fougère',
      'wovenBed': 'Lit en osier',
      'garland': 'Guirlande',
      'plush': 'Lapin en peluche',
      'starWallpaper': 'Papier peint étoilé',
      'cloudBed': 'Lit nuage',
      'moonLamp': 'Lampe lune',
      'constellation': 'Constellation',
      'bookStack': 'Pile de livres',
      'sunPillow': 'Coussin soleil',
      'flowerVase': 'Vase de marguerites',
      'dreamMobile': 'Mobile de rêve',
      'leafRug': 'Tapis feuille',
      'patchworkBed': 'Panier en patchwork',
      'other': 'Lit simple',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return 'Niveau $level';
  }

  @override
  String get companionClaimReward => 'Récupérer la récompense';

  @override
  String get companionNextRewards => 'Prochaines récompenses';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Ronron !',
      'dog': 'Ouaf ! Bonjour',
      'other': 'Ronron !',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription =>
      'Note tes finances, prends soin de ton compagnon et accomplis des missions pour gagner des cœurs et débloquer des objets pour la maison';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': 'Dépenses enregistrées: $target',
      'income': 'Revenus enregistrés: $target',
      'recordDays': 'Jours avec de nouvelles écritures: $target',
      'dailyReviews': 'Bilans financiers quotidiens: $target',
      'weeklyReviews': 'Bilans hebdomadaires: $target',
      'petDays': 'Jours de caresses: $target',
      'decorationDays': 'Jours de décoration: $target',
      'backupDays': 'Jours de sauvegarde des progrès: $target',
      'planMonths': 'Mois avec un plan: $target',
      'other': 'Missions: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'Prototype Spine';

  @override
  String get companionSpineHint =>
      'Hibou de démonstration Spine : glisse sur la scène pour le faire tourner ou touche-le pour voir sa réaction';

  @override
  String get companionAnimationPause => 'Mettre en pause';

  @override
  String get companionAnimationResume => 'Reprendre l’animation';
}
