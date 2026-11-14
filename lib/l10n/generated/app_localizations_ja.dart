// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get developmentAccessIsActive => '開発用アクセスが有効です';

  @override
  String get moreInsightIntoYourEveryday => 'しっかり管理 · 広告なし';

  @override
  String get preferences => '環境設定';

  @override
  String get language => '言語';

  @override
  String get appearance => '表示';

  @override
  String get light => 'ライト';

  @override
  String get dark => 'ダーク';

  @override
  String get system => 'システム';

  @override
  String get currency => '通貨';

  @override
  String get categories => 'カテゴリ';

  @override
  String get personalizeYourTracker => '自分に合った家計簿に';

  @override
  String get yourData => 'データ';

  @override
  String get backupCopyLabel => 'バックアップ';

  @override
  String get backupRestoreLabel => '復元';

  @override
  String get backupStorageWarning => 'アプリを削除する前にバックアップを別の場所へ移動してください';

  @override
  String get backupStorageHelpTitle => 'バックアップの保存場所は？';

  @override
  String get backupStorageIosTitle => 'iOSの場合';

  @override
  String get backupStorageIphoneLocation => 'ファイル → このiPhone内 → Senfy';

  @override
  String get backupStorageAndroidTitle => 'Androidの場合';

  @override
  String get backupStorageAndroidLocation => '保存時にフォルダを選択してください';

  @override
  String get backupStorageRemovalTitle => 'バックアップを安全に保管';

  @override
  String get backupStorageRemovalHint =>
      'iPhoneでSenfyを削除すると、アプリ内のバックアップも削除されます\n\n削除する前に「ファイル」を開き、バックアップをiCloud DriveなどSenfy以外のフォルダへ移動してください';

  @override
  String settingsAppVersion(String version) {
    return 'バージョン $version';
  }

  @override
  String get saveBackup => 'コピーを保存';

  @override
  String get keepACopyOutsideTheDatabase => 'データベースの外にコピーを保存';

  @override
  String get restoreBackup => 'データを復元';

  @override
  String get replaceDataFromASenfyFile => 'Senfyファイルのデータに置き換え';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      'iPhoneのバックアップは「ファイル → このiPhone内 → Senfy」にあります。アプリ削除前に別の場所へ移動してください。Androidでは保存先を選択します';

  @override
  String get subscription => 'サブスクリプション';

  @override
  String get demoModeNoCharges => 'デモモード · 請求なし';

  @override
  String get restorePurchases => '購入を復元';

  @override
  String get availableAfterStoreSetup => 'ストアの設定後に利用できます';

  @override
  String get demoModeRealPurchasesAreNotConnected => 'デモモード：実際の購入には接続されていません';

  @override
  String get manageSubscription => 'サブスクリプションを管理';

  @override
  String get noActiveStoreSubscription => '有効なストアのサブスクリプションはありません';

  @override
  String get thereIsNoStoreSubscriptionToManage =>
      'デモモードには管理するストアのサブスクリプションがありません';

  @override
  String get developmentTools => '開発ツール';

  @override
  String get testPremiumAccess => 'Premiumアクセスをテスト';

  @override
  String get developmentAccessNotice =>
      'DEV環境でのみ表示されます。実際の購入は再現されず、バックアップにも含まれません';

  @override
  String get free => '無料';

  @override
  String get premiumActive => 'Premium有効';

  @override
  String get premiumExpired => 'Premium期限切れ';

  @override
  String get madeForAMoreMindfulEverydayV1 => '毎日のお金と丁寧に向き合うために';

  @override
  String get backupSaved => 'バックアップを保存しました';

  @override
  String get savingCancelled => '保存をキャンセルしました';

  @override
  String get replaceYourData => 'データを置き換えますか？';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      'すべての取引、カテゴリ、予算、設定が置き換わります';

  @override
  String get backupRestoreSaveHint => '後で復元できるよう、現在のデータのコピーを保存してください';

  @override
  String get cancel => 'キャンセル';

  @override
  String get replaceWithoutSaving => '保存せずに置き換え';

  @override
  String get saveAndRestore => '保存して復元';

  @override
  String get backupRestored => 'バックアップを復元しました';

  @override
  String get newCategory => '新しいカテゴリ';

  @override
  String get expenses => '支出';

  @override
  String get income => '収入';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      '無料版は有効な独自カテゴリを3件まで利用できます。アーカイブ後もレポートに残ります';

  @override
  String get archived => 'アーカイブ済み';

  @override
  String get builtIn => '標準';

  @override
  String get custom => 'カスタム';

  @override
  String get restoreCategory => 'カテゴリを復元';

  @override
  String get archiveCategory => 'カテゴリをアーカイブ';

  @override
  String get editCategory => 'カテゴリを編集';

  @override
  String get name => '名前';

  @override
  String get expense => '支出';

  @override
  String get icon => 'アイコン';

  @override
  String get color => '色';

  @override
  String get color2 => '色';

  @override
  String get enterACategoryName => 'カテゴリ名を入力してください';

  @override
  String get saveCategory => 'カテゴリを保存';

  @override
  String get changeCurrency => '通貨を変更';

  @override
  String get oneCurrencyAClearPicture => 'ひとつの通貨で、すっきり把握';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      'すべての取引と予算を、指定したひとつのレートで換算します。取引当時のレートは使用しません';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd =>
      '取引とレポートに使用する通貨を選択してください';

  @override
  String get newCurrency => '新しい通貨';

  @override
  String get exchangeRate => '為替レート';

  @override
  String get previewConversion => '換算をプレビュー';

  @override
  String get saveCurrency => '通貨を保存';

  @override
  String get beforeAfter => '変更前 → 変更後';

  @override
  String transactionsBudgets(String value1, String value2) {
    return '取引：$value1 · 予算：$value2';
  }

  @override
  String get budget => '予算';

  @override
  String get eachAmountIsRoundedToTheNew =>
      '各金額を新しい通貨の最小単位に丸めます。換算前にバックアップの保存が必要です';

  @override
  String get saveBackupConvert => 'バックアップを保存して換算';

  @override
  String get convertAllYourData => 'すべてのデータを換算しますか？';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      '取引と予算の金額が変更されます。元に戻すにはバックアップから復元してください。バックアップの保存は必須です';

  @override
  String get currencyConvertedBackupSaved => '通貨を換算し、バックアップを保存しました';

  @override
  String get backupCancelledNothingWasChanged => 'バックアップをキャンセルしました。変更はありません';

  @override
  String get premiumCategoriesShortTitle => 'カテゴリ数の制限なし';

  @override
  String get analyticsPremiumTitle => 'もっとしっかり';

  @override
  String get analyticsPremiumTitleAccent => 'お金を管理';

  @override
  String get analyticsPremiumDescription => 'Premiumで詳細レポートと月ごとの支出計画が利用できます：';

  @override
  String get analyticsComparisonTitle => '期間を比較';

  @override
  String get analyticsComparisonDescription => '月・年・カテゴリごとに収入と支出の変化を確認';

  @override
  String get analyticsTrendsTitle => '年間の推移';

  @override
  String get analyticsTrendsDescription => '支出が多かった月をひとつのグラフで確認';

  @override
  String get savedBudgets => '保存済みの予算';

  @override
  String get savedBudgetsReadOnly => '予算は保存されています。作成と編集にはPremiumが必要です';

  @override
  String get thisPeriodIsStillInProgress => 'この期間はまだ終了していません';

  @override
  String get aBiggerPicture => '家計を広い視点で';

  @override
  String get compareMonthsAndYearsSpotChangesBy => '月や年を比較し、カテゴリ別の変化と年間の推移を確認';

  @override
  String get yearAtAGlance => '1年をひと目で';

  @override
  String get categoryBudgets => 'カテゴリ別予算';

  @override
  String get addBudgetShort => '追加';

  @override
  String get addBudget => '予算を追加';

  @override
  String get previousMonth => '前の月';

  @override
  String get nextMonth => '次の月';

  @override
  String get spendWithAPlan => '計画的な支出を';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS =>
      'カテゴリごとに月の上限を設定。次の買い物前に残額を確認できます';

  @override
  String get aPlanStartsHere => 'ここから計画を始めよう';

  @override
  String get chooseACategoryAndAMonthlySpending => 'カテゴリと月の支出上限を選択してください';

  @override
  String get createBudget => '予算を作成';

  @override
  String get previousMonthCopiedExistingLimitsWereKept =>
      '前月をコピーしました。既存の上限は維持されます';

  @override
  String get copyPreviousMonth => '前月をコピー';

  @override
  String get illustrationYourReportsUnlockWithPremium =>
      'イメージ · Premiumでレポートを利用できます';

  @override
  String get explorePremium => 'Premiumを開く';

  @override
  String get comparedWithThePreviousPeriod => '期間の比較';

  @override
  String get byCategory => 'カテゴリ別';

  @override
  String get analyticsNoPreviousExpenses => '前の期間に支出はありません';

  @override
  String get analyticsNoPreviousIncome => '前の期間に収入はありません';

  @override
  String analyticsAmountIncreased(String amount) {
    return '$amount増加';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return '$amount減少';
  }

  @override
  String get analyticsAmountUnchanged => '変化なし';

  @override
  String get noPreviousAmount => '前の金額なし';

  @override
  String overBudgetBy(String value1) {
    return '予算を$value1超過';
  }

  @override
  String left(String value1) {
    return '残り$value1';
  }

  @override
  String get monthlyBudget => '月の予算';

  @override
  String get category => 'カテゴリ';

  @override
  String get spendingLimit => '支出上限';

  @override
  String get saveBudget => '予算を保存';

  @override
  String get budgetActions => '予算の操作';

  @override
  String get deleteBudget => '予算を削除';

  @override
  String get overview => '概要';

  @override
  String get transactions => '取引';

  @override
  String get insights => '分析';

  @override
  String get settings => '設定';

  @override
  String get storedOnYourDevice => 'デバイスに保存';

  @override
  String get makeRoomForWhatMatters => '大切なことのために';

  @override
  String get everyLittleDetailInOnePlace => '細かな記録をひとつに';

  @override
  String get understandYourMoneyALittleBetter => 'お金の流れをもっと身近に';

  @override
  String get yourMoneyYourPreferences => 'あなたのお金を、あなたの設定で';

  @override
  String get recentTransactions => '最近の取引';

  @override
  String get seeAll => 'すべて表示';

  @override
  String get aFreshStart => '新しい一歩';

  @override
  String get addYourFirstExpenseOrIncomeTo => '最初の支出や収入を追加して、家計をひと目で確認しましょう';

  @override
  String get addTransaction => '取引を追加';

  @override
  String get addExpense => '支出を追加';

  @override
  String get history => '履歴';

  @override
  String get searchNotes => 'メモを検索';

  @override
  String get all => 'すべて';

  @override
  String get allCategories => 'すべてのカテゴリ';

  @override
  String get applyFilters => '適用';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のカテゴリを選択中',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => 'カテゴリ選択を解除';

  @override
  String get nothingHereYet => 'まだ記録がありません';

  @override
  String get tryAnotherPeriodOrFilterOrAdd => '期間やフィルターを変更するか、取引を追加してください';

  @override
  String get month => '月';

  @override
  String get year => '年';

  @override
  String get previousPeriod => '前の期間';

  @override
  String get chooseAYear => '年を選択';

  @override
  String get nextPeriod => '次の期間';

  @override
  String get currentPeriod => '現在の期間';

  @override
  String get remainingThisPeriod => 'この期間の残額';

  @override
  String get whereItAllGoes => 'お金の使い道';

  @override
  String get totalSpent => '支出合計';

  @override
  String categories2(String value1) {
    return '$value1カテゴリ';
  }

  @override
  String get yourFirstExpenseWillBringThisChart => '最初の支出を追加するとグラフが表示されます';

  @override
  String get newTransaction => '新しい取引';

  @override
  String get editTransaction => '取引を編集';

  @override
  String get amount => '金額';

  @override
  String get category2 => 'カテゴリ';

  @override
  String get date => '日付';

  @override
  String get noteOptional => 'メモ（任意）';

  @override
  String get saveTransaction => '取引を保存';

  @override
  String get deleteTransaction => '取引を削除';

  @override
  String get deleteAction => '削除';

  @override
  String get deleteTransactionConfirmation => '履歴から取引を削除し、期間の合計を再計算します';

  @override
  String get chooseACategory => 'カテゴリを選択してください';

  @override
  String get transactionDeleted => '取引を削除しました';

  @override
  String get undo => '元に戻す';

  @override
  String get close => '閉じる';

  @override
  String get makeSpaceForEveryPartOfYour => '暮らしのすべてを大切に';

  @override
  String get seeHowYourHabitsChangeOverTime => '習慣の変化を振り返る';

  @override
  String get giveEveryCategoryALittleDirection => 'カテゴリごとに支出を計画';

  @override
  String get moreClarityMorePossibilities => 'もっと明確に、もっと自由に';

  @override
  String get unlimitedCustomCategories => '独自カテゴリを無制限に作成';

  @override
  String get periodComparisonsYearlyTrends => '期間比較と年間の推移';

  @override
  String get monthlyCategoryBudgets => 'カテゴリ別の月間予算';

  @override
  String get yearly => '年ごと';

  @override
  String get monthly => '月ごと';

  @override
  String get demo => 'デモ';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      'デモモード · 請求なし\nストアでの購入には接続されていません。設定後に価格が表示されます';

  @override
  String get demoOnlyNoPaymentWasMadeAnd => 'デモのみです。支払いもサブスクリプションの有効化も行われていません';

  @override
  String get previewSubscription => 'サブスクリプションをプレビュー';

  @override
  String get demoModeStoreRestorationIsNotConnected =>
      'デモモード：ストアでの購入の復元には接続されていません';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      '無料体験はありません。ストア決済の接続後にサブスクリプションを管理できます';

  @override
  String get yourCurrency => '使用する通貨';

  @override
  String get letSGetStarted => 'はじめましょう';

  @override
  String get noRegistrationRequired => '登録不要';

  @override
  String get appName => 'Senfy';

  @override
  String get continueFree => '無料で続ける';

  @override
  String get categoryRequired => 'カテゴリを選択してください';

  @override
  String get errorAmount => '金額を入力してください';

  @override
  String get errorPrecision => 'この通貨で使用できる小数桁数を指定してください';

  @override
  String get errorRate => '正の為替レートを入力してください（小数点以下12桁まで）';

  @override
  String get errorBackup => 'バックアップが破損しているか、未対応の形式です';

  @override
  String get errorStaleConversion => 'データが変更されました。換算を再度プレビューしてください';

  @override
  String get errorConversion => 'データを確認してください。換算後の金額は正の値で、上限内に収める必要があります';

  @override
  String get errorBudgetExists => '選択した月には、このカテゴリの予算がすでにあります';

  @override
  String get errorBudgetChanged => '予算が変更されました。開き直して再試行してください';

  @override
  String get errorGeneric => '処理を完了できませんでした。保存済みデータは安全です。再試行してください';

  @override
  String get errorUndo => '通貨変更後は元に戻せません。必要に応じてバックアップから復元してください';

  @override
  String get uiKit => 'UIキット';

  @override
  String get uiKitDescription => '共通コンポーネントとデザイントークン';

  @override
  String get primaryAction => 'メインの操作';

  @override
  String get secondaryAction => '補助の操作';

  @override
  String get inputExample => '入力例';

  @override
  String get loadingData => '家計簿を開いています…';

  @override
  String get noActiveCategories => '取引を追加するには設定でカテゴリを復元してください';

  @override
  String iconColor(int number) {
    return '色 $number';
  }

  @override
  String get demoPurchaseResult => 'デモのみです。支払いもサブスクリプションの有効化も行われていません';

  @override
  String get demoRestoreResult => 'デモモード：ストアでの購入の復元には接続されていません';

  @override
  String get backupSavedResult => 'バックアップを保存しました';

  @override
  String get backupCancelledResult => '保存をキャンセルしました';

  @override
  String get backupRestoredResult => 'バックアップを復元しました';

  @override
  String get conversionSavedResult => '通貨を換算し、バックアップを保存しました';

  @override
  String get conversionCancelledResult => 'バックアップをキャンセルしました。変更はありません';

  @override
  String get copiedBudgetsTitle => '予算をコピーしました';

  @override
  String get copiedBudgetsDescription => '既存の上限を維持しました';

  @override
  String get copiedBudgetsResult => '前月をコピーしました。既存の上限は維持されます';

  @override
  String get categoryExpenseGroceries => '食料品';

  @override
  String get categoryExpenseCafe => 'カフェ・外食';

  @override
  String get categoryExpenseTransport => '交通';

  @override
  String get categoryExpenseHome => '住居・光熱費';

  @override
  String get categoryExpenseShopping => '買い物';

  @override
  String get categoryExpenseHealth => '健康';

  @override
  String get categoryExpenseFun => '娯楽';

  @override
  String get categoryExpenseEducation => '教育';

  @override
  String get categoryExpenseTravel => '旅行';

  @override
  String get categoryExpenseOther => 'その他';

  @override
  String get categoryIncomeSalary => '給与';

  @override
  String get categoryIncomeFreelance => 'フリーランス';

  @override
  String get categoryIncomeGift => '贈り物';

  @override
  String get categoryIncomeInvestments => '投資';

  @override
  String get categoryIncomeOther => 'その他の収入';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countカテゴリ',
      zero: 'カテゴリなし',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => '続ける';

  @override
  String get senfyPremium => 'Senfy Premium';

  @override
  String get couldNotOpenYourData => 'データを開けませんでした';

  @override
  String get yourDatabaseHasNotBeenResetRetry =>
      'データベースは初期化されていません。もう一度開いてください';

  @override
  String get retry => '再試行';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return '予算 · $category';
  }

  @override
  String get searchCategories => 'カテゴリを検索';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => '検索をクリア';

  @override
  String get noMatchingCategories => '該当するカテゴリがありません';

  @override
  String get tryAnotherCategoryQuery => '別の名前を入力するか検索をクリアしてください';

  @override
  String get resetFilters => 'リセット';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の取引',
      zero: '取引なし',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode => 'テストモード · 実際の請求なし';

  @override
  String get subscriptionUnknown => 'サブスクリプションの状態を取得できません';

  @override
  String get subscriptionNetwork => 'サブスクリプションサービスに接続できません。通信状態を確認して再試行してください';

  @override
  String get subscriptionConfiguration => 'このアプリのバージョンでは購入が設定されていません';

  @override
  String get subscriptionUnavailable => 'プランを取得できません。時間をおいて再試行してください';

  @override
  String get subscriptionNotAllowed => '購入を完了できません。アカウントと支払いの設定を確認してください';

  @override
  String get subscriptionUnsupported => 'サブスクリプションはiOS・Androidアプリで利用できます';

  @override
  String get subscriptionBusy => 'サブスクリプションの処理がすでに進行中です';

  @override
  String get subscriptionError => 'サブスクリプションの処理に失敗しました。再試行してください';

  @override
  String get subscriptionPurchased => 'Premiumが有効になりました';

  @override
  String get subscriptionPurchaseThankYou =>
      'ご登録ありがとうございます！\nアプリへのご意見や改善のアイデアは、いつでもサポートへお寄せください';

  @override
  String get subscriptionRestored => 'Premiumを復元しました';

  @override
  String get subscriptionNothingToRestore => '有効なPremiumの購入が見つかりません';

  @override
  String get subscriptionPending => '支払いの承認待ちです。確認後にPremiumが有効になります';

  @override
  String get subscriptionEntitlementMissing =>
      '購入は完了しましたがPremiumを利用できません。購入の復元をお試しください';

  @override
  String get subscriptionRestoreDescription => '以前の購入からアクセスを復元';

  @override
  String subscriptionRenewsOn(String date) {
    return '更新日：$date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return '利用期限：$date';
  }

  @override
  String get weekly => '週ごと';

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
  String get historyFiltersTitle => 'フィルター';

  @override
  String get currentLanguage => '現在の言語';

  @override
  String get searchLanguages => '言語を検索';

  @override
  String get noMatchingLanguages => '言語が見つかりません';

  @override
  String get tryAnotherLanguageQuery => '別の名前や言語コードを入力してください';

  @override
  String get chooseAMonth => '月を選択';

  @override
  String get pickerDone => '完了';

  @override
  String undoSecondsRemaining(int seconds) {
    return 'あと$seconds秒間、元に戻せます';
  }

  @override
  String get currentMonth => '今月';

  @override
  String get currentYear => '今年';

  @override
  String get returnToCurrentMonth => '今月に戻る';

  @override
  String get returnToCurrentYear => '今年に戻る';

  @override
  String get searchCurrencies => '通貨コードまたは記号';

  @override
  String get noMatchingCurrencies => '通貨が見つかりません';

  @override
  String get tryAnotherCurrencyQuery => '別の通貨コードや記号を入力してください';

  @override
  String get premiumAdFreeTitle => '広告なし';

  @override
  String get premiumAdFreeDescription => 'Premiumならアプリ全体で広告が表示されません';

  @override
  String get addTransactionDiscoveryMessage => '支出も収入も、数回のタップで記録';

  @override
  String get onboardingQuickStartTitle => '最初の取引を3ステップで';

  @override
  String onboardingStartStep(String buttonLabel) {
    return '下の「$buttonLabel」をタップ';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return '「$overviewLabel」画面の下部中央にある＋をタップ';
  }

  @override
  String get onboardingSaveStep => '金額を入力し、カテゴリを選んで取引を保存';

  @override
  String get discoveryOverviewMessage => '残額とお金の使い道を確認';

  @override
  String get discoveryHistoryMessage => '検索とフィルターで取引をすぐに確認';

  @override
  String get discoveryAnalyticsMessage => 'Premiumで支出を把握し、予算を計画';

  @override
  String get discoverySettingsMessage => 'Senfyを自分好みに設定してデータをバックアップ';

  @override
  String get discoveryNext => '次へ';

  @override
  String get discoveryBack => '戻る';

  @override
  String get discoverySkip => 'スキップ';

  @override
  String get discoveryDone => '完了';

  @override
  String discoveryStepProgress(int current, int total) {
    return '$total件中$current件目';
  }

  @override
  String categoryFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countカテゴリ',
    );
    return '$_temp0';
  }

  @override
  String get categoryArchiveTitle => 'カテゴリのアーカイブ';

  @override
  String categoryArchiveCount(int count) {
    return 'アーカイブ（$count）';
  }

  @override
  String get categoryArchiveDescription => '取引追加時には表示されませんが、履歴とレポートには残ります';

  @override
  String get categoryArchiveEmpty => 'アーカイブ済みのカテゴリはありません';

  @override
  String get categoryArchiveEmptyDescription => 'この種類のカテゴリをアーカイブすると、ここに表示されます';

  @override
  String get categoryListEmptyDescription => '＋でカテゴリを追加するか、アーカイブから復元してください';

  @override
  String get categoryArchivedResult => 'カテゴリをアーカイブしました';

  @override
  String get categoryRestoredResult => 'カテゴリを一覧に復元しました';

  @override
  String get premiumUnlimitedCategoriesTitle => '独自カテゴリを無制限に作成';

  @override
  String get premiumUnlimitedCategoriesDescription => '収入・支出のカテゴリを必要なだけ作成';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '独自カテゴリを$limit件まで作成',
    );
    return '$_temp0';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return '使用中：$used / $limit';
  }

  @override
  String get customCategoryLimitDescription =>
      '無料版は収入・支出のカテゴリを合計で制限します。アーカイブ済みは数えません';

  @override
  String get expenseAdded => '支出を追加しました';

  @override
  String get incomeAdded => '収入を追加しました';

  @override
  String get keepTransaction => '残す';

  @override
  String get categoryAdded => 'カテゴリを追加しました';

  @override
  String get transactionUpdated => '取引を更新しました';

  @override
  String get transactionNoteLabel => 'メモ';

  @override
  String get optionalFieldHint => '任意';

  @override
  String get deleteAmountDigit => '最後の文字を削除';

  @override
  String get clearAmount => '長押しで金額をクリア';

  @override
  String transactionDateToday(String date) {
    return '今日、$date';
  }

  @override
  String get noAvailableCategories => '利用できるカテゴリがありません';

  @override
  String get manageCategoriesHint => '設定でカテゴリを追加するか、アーカイブから復元してください';

  @override
  String get saveNote => 'メモを保存';

  @override
  String get welcomeHeadline => 'お金の行き先を\n知ろう';

  @override
  String get welcomeDescription => '収入・支出・収支をひとつに';

  @override
  String get welcomePrivacy => '記録はデバイスに保存されます';

  @override
  String get addTransactionNote => 'メモを追加';

  @override
  String get transactionActions => '取引の操作';

  @override
  String get adsPrivacySubtitle => 'プライバシー';

  @override
  String get adsPrivacyTitle => '広告設定';

  @override
  String get adsPrivacyUnavailable => '広告設定を開けません。時間をおいて再試行してください';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get termsOfUse => '利用規約';

  @override
  String get legalSectionTitle => '法的情報';

  @override
  String get legalDocumentPendingTitle => '文書を準備中';

  @override
  String get legalDocumentPendingBody => '公開文書はリリース前にここへ掲載されます。現在は画面確認用の仮表示です';

  @override
  String get subscriptionBillingDisclosure =>
      'ストアの設定で解約するまで自動更新されます。アプリを削除しても解約されません';

  @override
  String get adsSectionTitle => '広告';

  @override
  String get adsPrivacyNotRequired => 'このデバイスでは現在、Googleのプライバシー設定フォームは不要です';

  @override
  String get externalLinkUnavailable => 'リンクを開けません。時間をおいて再試行してください';

  @override
  String get currentSubscriptionPlan => '現在のプラン';

  @override
  String get upgradeToPremium => 'Premiumにアップグレード';

  @override
  String get contactSupport => 'サポートに連絡';

  @override
  String get cancelSubscription => 'サブスクリプションを解約';

  @override
  String get aboutApp => 'アプリについて';

  @override
  String get additionalSettings => 'その他';

  @override
  String get supportMessageIntro => '問題の内容や改善のご希望をお知らせください';

  @override
  String get supportMessageHint => 'メッセージ';

  @override
  String get supportReplyHint => 'このメールアドレスに返信します';

  @override
  String get supportMessageSend => 'メッセージを送信';

  @override
  String get supportMessageSending => '送信中…';

  @override
  String get supportMessageAccepted => 'メッセージを送信しました';

  @override
  String get supportMessageInvalid => '2000文字以内でメッセージを入力してください';

  @override
  String get supportConnectionFailed => '接続できませんでした';

  @override
  String get supportConnectionHint => 'インターネット接続を確認してください';

  @override
  String get supportConnectionRetry => 'もう一度試す';

  @override
  String get supportConnectionChecking => '接続中…';

  @override
  String get supportMessageNetwork => '送信を確認できません。入力内容は残っています。再試行してください';

  @override
  String get supportMessageRateLimited => 'リクエストが多すぎます。少し待ってから再試行してください';

  @override
  String get supportMessageUnavailable =>
      '現在サポートを利用できません。入力内容は残っています。後で再試行してください';

  @override
  String get supportEmailLabel => '返信先メールアドレス';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => '有効なメールアドレスを入力してください';

  @override
  String get supportCooldownHint => 'メッセージは10分に1回送信できます';

  @override
  String supportCooldownUntil(String time) {
    return '次のメッセージは$timeに送信できます';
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
  String get reviewAccessCode => 'アクセスコード';

  @override
  String get reviewAccessActivate => '有効にする';

  @override
  String get reviewAccessCheck => 'アクセスを確認';

  @override
  String get reviewAccessDisconnect => 'デモアクセスを解除';

  @override
  String get reviewAccessMissing => 'Premiumへのアクセスはまだ付与されていません。後でもう一度確認してください';

  @override
  String get reviewAccessGranted => 'Premiumへのアクセスを有効にしました';

  @override
  String get reviewAccessDisconnected => 'アクセスを解除しました';

  @override
  String get reviewAccessInvalidCode => '有効なアクセスコードを入力してください';

  @override
  String get reviewAccessUnavailable => '現在アクセスコードは利用できません';

  @override
  String get reviewAccessAlreadyPremium => 'Premiumはすでに有効です。アクセスコードは不要です';

  @override
  String get companionHome => 'ホーム';

  @override
  String get companionIntroTitle => 'お金の管理に小さな仲間を';

  @override
  String get companionIntroDescription => '収支を記録し、よい習慣を育てて、仲間の居心地のよい部屋を作ろう';

  @override
  String get companionProfile => '仲間と出会う';

  @override
  String get companionNameHint => '1〜24文字の名前を入力';

  @override
  String get companionPet => '仲間をなでる';

  @override
  String get companionRoom => 'あなたの部屋';

  @override
  String get companionDecorate => '模様替え';

  @override
  String get companionPlan => '月の支出プラン';

  @override
  String get companionPlanDescription => '今月の支出総額の上限を設定';

  @override
  String get companionRemaining => 'プランの残り';

  @override
  String get companionBudgetBasis =>
      '今日までに記録した支出が対象 · 月末予測が上限の110%を超えると速いペースと表示';

  @override
  String get companionTasks => 'ミッション';

  @override
  String get companionDaily => '今日の振り返り';

  @override
  String get companionDailyDescription => '今日の記録を確認し、すべて記録済みと確認しよう';

  @override
  String get companionNoActivity => '今日は取引なし';

  @override
  String get companionRecorded => 'すべて記録済み';

  @override
  String get companionWeekly => '週の振り返り';

  @override
  String get companionWeeklyDescription => '先週の収入、支出、最も多く使ったカテゴリを確認';

  @override
  String get companionFirstPlan => '初めてのプラン作成';

  @override
  String get companionFirstPlanDescription => '初めて月の上限を設定するとお世話ポイントを1つ獲得';

  @override
  String get companionRewardDescription =>
      '家計を記録してペットをお世話し、ミッションを達成してハートやお部屋のアイテムを集めよう';

  @override
  String get companionCompleted => '完了';

  @override
  String get companionEquip => '部屋に置く';

  @override
  String get companionPreview => 'プレビュー';

  @override
  String get companionRemove => '部屋から外す';

  @override
  String get companionBackup => '仲間のバックアップ';

  @override
  String get companionBackupDescription => '仲間、部屋、報酬、月の上限 · 家計データは別に保存';

  @override
  String get companionBackupConfirm =>
      '仲間、部屋、報酬、月の上限をこのコピーで置き換えますか？家計データはそのまま残ります';

  @override
  String get companionWeekCategory => '最大の支出カテゴリ';

  @override
  String get companionProgressError =>
      '仲間を読み込めませんでした · 再試行するか仲間のバックアップを復元してください';

  @override
  String companionCareMarks(int count) {
    return 'お世話ポイント：$count';
  }

  @override
  String companionUnlockAt(int count) {
    return '必要なポイント：$count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': '猫',
      'dog': '犬',
      'other': '猫',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': 'プランを立てて、一緒に自分のペースを見つけよう',
      'calm': '記録した支出はプランの範囲内だよ',
      'concerned': 'プランより支出が速いね · 一緒に見てみよう',
      'joyful': '少しのお世話で、うれしい気持ち — よくできたね',
      'other': 'プランを立てて、一緒に自分のペースを見つけよう',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': 'シンプルなベッド',
      'simpleRug': 'シンプルなラグ',
      'ball': 'ボール',
      'stripedRug': 'しましまラグ',
      'fern': 'シダ',
      'wovenBed': '編みかごベッド',
      'garland': 'ガーランド',
      'plush': 'うさぎのぬいぐるみ',
      'starWallpaper': '星の壁紙',
      'cloudBed': '雲のベッド',
      'moonLamp': '月のランプ',
      'constellation': '星座の飾り',
      'bookStack': '本の山',
      'sunPillow': '太陽クッション',
      'flowerVase': 'デイジーの花瓶',
      'dreamMobile': '夢のモビール',
      'leafRug': '葉っぱのラグ',
      'patchworkBed': 'パッチワークベッド',
      'other': 'シンプルなベッド',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return 'レベル $level';
  }

  @override
  String get companionClaimReward => '報酬を受け取る';

  @override
  String get companionNextRewards => '次の報酬';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'ゴロゴロ！',
      'dog': 'ワン！こんにちは',
      'other': 'ゴロゴロ！',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription =>
      '家計を記録してペットをお世話し、ミッションを達成してハートやお部屋のアイテムを集めよう';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': '記録した支出: $target',
      'income': '記録した収入: $target',
      'recordDays': '新しい記録を付けた日数: $target',
      'dailyReviews': '毎日の家計確認: $target',
      'weeklyReviews': '週間の振り返り: $target',
      'petDays': 'ペットをなでた日数: $target',
      'decorationDays': '模様替えした日数: $target',
      'backupDays': '進捗を保存した日数: $target',
      'planMonths': '予算を立てた月数: $target',
      'other': 'ミッション: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'Spineプロトタイプ';

  @override
  String get companionSpineHint =>
      'Spineのデモのフクロウです：画面上で指を動かすと向きを変え、タップすると反応します';

  @override
  String get companionAnimationPause => 'アニメーションを一時停止';

  @override
  String get companionAnimationResume => 'アニメーションを再開';
}
