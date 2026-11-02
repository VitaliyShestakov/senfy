// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get developmentAccessIsActive => '开发访问权限已激活';

  @override
  String get moreInsightIntoYourEveryday => '更好掌控 · 无广告';

  @override
  String get preferences => '首选项';

  @override
  String get language => '语言';

  @override
  String get appearance => '外观';

  @override
  String get light => '浅色';

  @override
  String get dark => '深色';

  @override
  String get system => '跟随系统';

  @override
  String get currency => '货币';

  @override
  String get categories => '分类';

  @override
  String get personalizeYourTracker => '个性化您的智能设备';

  @override
  String get yourData => '您的数据';

  @override
  String get backupCopyLabel => '备份';

  @override
  String get backupRestoreLabel => '恢复';

  @override
  String get backupStorageWarning => '删除应用前，请将备份转移到其他位置';

  @override
  String get backupStorageHelpTitle => '备份保存在哪里？';

  @override
  String get backupStorageIosTitle => '在 iOS 上';

  @override
  String get backupStorageIphoneLocation => '文件 → 我的 iPhone → Senfy';

  @override
  String get backupStorageAndroidTitle => '在 Android 上';

  @override
  String get backupStorageAndroidLocation => '保存备份时选择存储文件夹';

  @override
  String get backupStorageRemovalTitle => '请妥善保管备份';

  @override
  String get backupStorageRemovalHint =>
      '在 iPhone 上删除 Senfy 时，应用文件夹中的备份也会被删除\n\n删除应用前，请打开“文件”，将备份移至 iCloud Drive 或 Senfy 之外的其他文件夹';

  @override
  String settingsAppVersion(String version) {
    return '版本 $version';
  }

  @override
  String get saveBackup => '保存备份';

  @override
  String get keepACopyOutsideTheDatabase => '在数据库外保留一份副本';

  @override
  String get restoreBackup => '恢复数据';

  @override
  String get replaceDataFromASenfyFile => '用 Senfy 文件中的数据替换当前数据';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      '在 iPhone 上，保存的备份位于文件 → 在我的 iPhone → Senfy 中。在删除应用程序之前将它们复制到其他地方。在 Android 上，保存 时选择目的地';

  @override
  String get subscription => '订阅';

  @override
  String get demoModeNoCharges => '演示模式 · 免费';

  @override
  String get restorePurchases => '恢复购买';

  @override
  String get availableAfterStoreSetup => '商店设置后可用';

  @override
  String get demoModeRealPurchasesAreNotConnected => '演示模式：真实购买未连接';

  @override
  String get manageSubscription => '管理订阅';

  @override
  String get noActiveStoreSubscription => '无活跃商店订阅';

  @override
  String get thereIsNoStoreSubscriptionToManage => '演示模式下没有可管理的商店订阅';

  @override
  String get developmentTools => '开发工具';

  @override
  String get testPremiumAccess => '测试 Premium 权限';

  @override
  String get onlyVisibleInDebugBuildsDoesNot => '仅在调试版本中可见。不模拟真实购买，也不包含在备份中';

  @override
  String get free => '免费';

  @override
  String get premiumActive => 'Premium 主动';

  @override
  String get premiumExpired => 'Premium 已过期';

  @override
  String get madeForAMoreMindfulEverydayV1 => '为更用心的每一天而生';

  @override
  String get backupSaved => '备份已保存';

  @override
  String get savingCancelled => '保存取消';

  @override
  String get replaceYourData => '要替换当前数据吗？';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      '所有收支记录、分类、预算和设置都将被替换';

  @override
  String get backupRestoreSaveHint => '先保存当前数据的备份，方便以后恢复';

  @override
  String get cancel => '取消';

  @override
  String get replaceWithoutSaving => '不保存直接替换';

  @override
  String get saveAndRestore => '保存并恢复';

  @override
  String get backupRestored => '备份已恢复';

  @override
  String get newCategory => '新类别';

  @override
  String get expenses => '费用';

  @override
  String get income => '收入';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      'Free 包括 3 个活动自定义类别。存档类别保留在您的报告中';

  @override
  String get archived => '存档';

  @override
  String get builtIn => '内置';

  @override
  String get custom => '自定义';

  @override
  String get restoreCategory => '恢复类别';

  @override
  String get archiveCategory => '归档类别';

  @override
  String get editCategory => '编辑类别';

  @override
  String get name => '名称';

  @override
  String get expense => '支出';

  @override
  String get icon => '图标';

  @override
  String get color => '颜色';

  @override
  String get color2 => '颜色';

  @override
  String get enterACategoryName => '输入类别名称';

  @override
  String get saveCategory => '保存类别';

  @override
  String get changeCurrency => '更改货币';

  @override
  String get oneCurrencyAClearPicture => '一种货币。清晰图片';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      '所有交易和预算都将使用您提供的一种汇率进行转换。这不是历史汇率转换';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd => '选择您的交易和报告的货币';

  @override
  String get newCurrency => '新币';

  @override
  String get exchangeRate => '汇率';

  @override
  String get previewConversion => '预览转换';

  @override
  String get saveCurrency => '保存货币';

  @override
  String get beforeAfter => '之前 → 之后';

  @override
  String transactionsBudgets(String value1, String value2) {
    return '交易：$value1 · 预算：$value2';
  }

  @override
  String get budget => '预算';

  @override
  String get eachAmountIsRoundedToTheNew => '每个金额均四舍五入到新货币的最小单位。转换前必须保存备份';

  @override
  String get saveBackupConvert => '保存备份并转换';

  @override
  String get convertAllYourData => '转换您的所有数据吗？';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      '交易和预算将会改变。要稍后撤消此操作，请恢复备份。需要保存备份';

  @override
  String get currencyConvertedBackupSaved => '货币转换。备份已保存';

  @override
  String get backupCancelledNothingWasChanged => '备份已取消。没有任何改变';

  @override
  String get premiumCategoriesShortTitle => '不限数量的分类';

  @override
  String get analyticsPremiumTitle => '更好地掌控';

  @override
  String get analyticsPremiumTitleAccent => '您的财务';

  @override
  String get analyticsPremiumDescription => 'Premium 解锁详细报告和每月支出计划。您将得到以下结果：';

  @override
  String get analyticsComparisonTitle => '比较周期';

  @override
  String get analyticsComparisonDescription => '查看收入和支出如何按月、年和类别变化';

  @override
  String get analyticsTrendsTitle => '年度趋势';

  @override
  String get analyticsTrendsDescription => '在单个图表中找出您支出最高的月份';

  @override
  String get savedBudgets => '节省的预算';

  @override
  String get savedBudgetsReadOnly => '您的预算还在这里。创建和编辑预算需要 Premium';

  @override
  String get thisPeriodIsStillInProgress => '本期仍在进行中';

  @override
  String get aBiggerPicture => '更大的图片';

  @override
  String get compareMonthsAndYearsSpotChangesBy => '比较月份和年份，按类别发现变化，并探索您的年度趋势';

  @override
  String get yearAtAGlance => '年份一览';

  @override
  String get categoryBudgets => '类别预算';

  @override
  String get addBudgetShort => '添加';

  @override
  String get addBudget => '添加预算';

  @override
  String get previousMonth => '上个月';

  @override
  String get nextMonth => '下个月';

  @override
  String get spendWithAPlan => '计划消费';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS => '设置每月类别限制。在下次购买之前查看还剩下什么';

  @override
  String get aPlanStartsHere => '计划从这里开始';

  @override
  String get chooseACategoryAndAMonthlySpending => '选择类别和每月支出限额';

  @override
  String get createBudget => '创建预算';

  @override
  String get previousMonthCopiedExistingLimitsWereKept => '复制上个月。保留现有限制';

  @override
  String get copyPreviousMonth => '复制上个月';

  @override
  String get illustrationYourReportsUnlockWithPremium => '图·您的报告用Premium 解锁';

  @override
  String get explorePremium => '了解 Premium';

  @override
  String get comparedWithThePreviousPeriod => '期间对比';

  @override
  String get byCategory => '按类别';

  @override
  String get analyticsNoPreviousExpenses => '上一期间没有支出';

  @override
  String get analyticsNoPreviousIncome => '上一期间没有收入';

  @override
  String analyticsAmountIncreased(String amount) {
    return '增加 $amount';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return '减少 $amount';
  }

  @override
  String get analyticsAmountUnchanged => '无变化';

  @override
  String get noPreviousAmount => '没有先前金额';

  @override
  String overBudgetBy(String value1) {
    return '超出预算 $value1';
  }

  @override
  String left(String value1) {
    return '剩余 $value1';
  }

  @override
  String get monthlyBudget => '每月预算';

  @override
  String get category => '类别';

  @override
  String get spendingLimit => '消费限额';

  @override
  String get saveBudget => '节省预算';

  @override
  String get budgetActions => '预算操作';

  @override
  String get deleteBudget => '删除预算';

  @override
  String get overview => '概览';

  @override
  String get transactions => '交易';

  @override
  String get insights => '分析';

  @override
  String get settings => '设置';

  @override
  String get storedOnYourDevice => '存储在您的设备上';

  @override
  String get makeRoomForWhatMatters => '为重要的事情腾出空间';

  @override
  String get everyLittleDetailInOnePlace => '每一个小细节，都集中在一处';

  @override
  String get understandYourMoneyALittleBetter => '更好地了解你的钱';

  @override
  String get yourMoneyYourPreferences => '你的钱。您的偏好';

  @override
  String get recentTransactions => '近期交易';

  @override
  String get seeAll => '查看全部';

  @override
  String get aFreshStart => '一个新的开始';

  @override
  String get addYourFirstExpenseOrIncomeTo => '添加您的第一笔支出或收入，让您的资金一目了然';

  @override
  String get addTransaction => '添加交易';

  @override
  String get addExpense => '添加费用';

  @override
  String get history => '历史记录';

  @override
  String get searchNotes => '搜索笔记';

  @override
  String get all => '全部';

  @override
  String get allCategories => '所有类别';

  @override
  String get applyFilters => '应用';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已选择 $count 个类别',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => '清除类别';

  @override
  String get nothingHereYet => '这里还没有';

  @override
  String get tryAnotherPeriodOrFilterOrAdd => '尝试其他期间或过滤器，或添加交易';

  @override
  String get month => '月份';

  @override
  String get year => '年份';

  @override
  String get previousPeriod => '上期';

  @override
  String get chooseAYear => '选择年份';

  @override
  String get nextPeriod => '下一期';

  @override
  String get currentPeriod => '当前周期';

  @override
  String get remainingThisPeriod => '本期结余';

  @override
  String get whereItAllGoes => '支出分布';

  @override
  String get totalSpent => '总支出';

  @override
  String categories2(String value1) {
    return '$value1 类别';
  }

  @override
  String get yourFirstExpenseWillBringThisChart => '您的第一笔支出将使这张图表变得栩栩如生';

  @override
  String get newTransaction => '新交易';

  @override
  String get editTransaction => '编辑交易';

  @override
  String get amount => '金额';

  @override
  String get category2 => '类别';

  @override
  String get date => '日期';

  @override
  String get noteOptional => '注（可选）';

  @override
  String get saveTransaction => '保存交易';

  @override
  String get deleteTransaction => '删除交易';

  @override
  String get deleteAction => '删除';

  @override
  String get deleteTransactionConfirmation => '这笔交易将从历史记录中删除，该时段的汇总金额将重新计算';

  @override
  String get chooseACategory => '选择类别';

  @override
  String get transactionDeleted => '交易已删除';

  @override
  String get undo => '撤消';

  @override
  String get close => '关闭';

  @override
  String get makeSpaceForEveryPartOfYour => '为您生活的每个部分腾出空间';

  @override
  String get seeHowYourHabitsChangeOverTime => '查看您的习惯如何随时间变化';

  @override
  String get giveEveryCategoryALittleDirection => '给每个类别一个小方向';

  @override
  String get moreClarityMorePossibilities => '更清晰。更多可能性';

  @override
  String get unlimitedCustomCategories => '无限自定义类别';

  @override
  String get periodComparisonsYearlyTrends => '期间比较和年度趋势';

  @override
  String get monthlyCategoryBudgets => '每月类别预算';

  @override
  String get yearly => '每年';

  @override
  String get monthly => '每月';

  @override
  String get demo => '演示';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      '演示模式 · 无费用\n商店购买未连接。价格将在商店设置后出现';

  @override
  String get demoOnlyNoPaymentWasMadeAnd => '仅演示。未付款且未激活订阅';

  @override
  String get previewSubscription => '预览订阅';

  @override
  String get demoModeStoreRestorationIsNotConnected => '演示模式：存储恢复未连接';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      '无试用期。连接商店支付后即可进行真正的订阅管理';

  @override
  String get yourCurrency => '您的货币';

  @override
  String get letSGetStarted => '让我们开始吧';

  @override
  String get noRegistrationRequired => '无需注册';

  @override
  String get appName => 'Senfy';

  @override
  String get continueFree => '继续免费';

  @override
  String get categoryRequired => '选择类别';

  @override
  String get errorAmount => '输入金额';

  @override
  String get errorPrecision => '使用该货币支持的小数位数';

  @override
  String get errorRate => '输入正汇率（最多 12 位小数）';

  @override
  String get errorBackup => '此备份已损坏或使用不支持的格式';

  @override
  String get errorStaleConversion => '您的数据已更改。请再次预览转换结果';

  @override
  String get errorConversion => '请检查数据。转换后的金额必须大于零且不超出允许范围';

  @override
  String get errorBudgetExists => '所选月份已存在此类别的预算';

  @override
  String get errorBudgetChanged => '预算已更改，请重新打开后重试';

  @override
  String get errorGeneric => '无法完成此操作。您保存的数据是安全的。请再试一次';

  @override
  String get errorUndo => '更改货币后无法撤消。如果需要，恢复备份';

  @override
  String get uiKit => 'UI 套件';

  @override
  String get uiKitDescription => '共享组件和设计代币';

  @override
  String get primaryAction => '主要动作';

  @override
  String get secondaryAction => '辅助动作';

  @override
  String get inputExample => '输入示例';

  @override
  String get loadingData => '打开您的智能设备…';

  @override
  String get noActiveCategories => '恢复设置中的类别以添加交易';

  @override
  String iconColor(int number) {
    return '颜色 $number';
  }

  @override
  String get demoPurchaseResult => '仅演示。未付款且未激活订阅';

  @override
  String get demoRestoreResult => '演示模式：存储恢复未连接';

  @override
  String get backupSavedResult => '备份已保存';

  @override
  String get backupCancelledResult => '保存取消';

  @override
  String get backupRestoredResult => '备份已恢复';

  @override
  String get conversionSavedResult => '货币转换。备份已保存';

  @override
  String get conversionCancelledResult => '备份已取消。没有任何改变';

  @override
  String get copiedBudgetsTitle => '预算已复制';

  @override
  String get copiedBudgetsDescription => '已保留现有额度';

  @override
  String get copiedBudgetsResult => '复制上个月。保留现有限制';

  @override
  String get categoryExpenseGroceries => '杂货';

  @override
  String get categoryExpenseCafe => '咖啡馆和餐厅';

  @override
  String get categoryExpenseTransport => '运输';

  @override
  String get categoryExpenseHome => '居家与账单';

  @override
  String get categoryExpenseShopping => '购物';

  @override
  String get categoryExpenseHealth => '健康';

  @override
  String get categoryExpenseFun => '娱乐';

  @override
  String get categoryExpenseEducation => '教育';

  @override
  String get categoryExpenseTravel => '旅行';

  @override
  String get categoryExpenseOther => '其他';

  @override
  String get categoryIncomeSalary => '工资';

  @override
  String get categoryIncomeFreelance => '自由职业';

  @override
  String get categoryIncomeGift => '礼品';

  @override
  String get categoryIncomeInvestments => '投资';

  @override
  String get categoryIncomeOther => '其他收入';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个类别',
      zero: '暂无类别',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => '继续';

  @override
  String get senfyPremium => 'Senfy Premium';

  @override
  String get couldNotOpenYourData => '无法打开您的数据';

  @override
  String get yourDatabaseHasNotBeenResetRetry => '您的数据库尚未重置。重试打开它';

  @override
  String get retry => '重试';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return '预算·$category';
  }

  @override
  String get searchCategories => '搜索类别';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => '清除搜索';

  @override
  String get noMatchingCategories => '无匹配类别';

  @override
  String get tryAnotherCategoryQuery => '尝试其他名称或清除搜索';

  @override
  String get resetFilters => '复位';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 笔交易',
      zero: '暂无交易',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode => '测试模式·无实际费用';

  @override
  String get subscriptionUnknown => '订阅状态不可用';

  @override
  String get subscriptionNetwork => '无法连接到订阅服务 — 检查您的连接并重试';

  @override
  String get subscriptionConfiguration => '此版本的应用尚未配置购买功能';

  @override
  String get subscriptionUnavailable => '订阅计划不可用 - 请稍后重试';

  @override
  String get subscriptionNotAllowed => '商店无法完成购买 — 检查您的帐户和付款设置';

  @override
  String get subscriptionUnsupported => '订阅适用于 iOS 和 Android 应用';

  @override
  String get subscriptionBusy => '订阅操作已在进行中';

  @override
  String get subscriptionError => '无法完成订阅操作 — 请重试';

  @override
  String get subscriptionPurchased => 'Premium 权限已激活';

  @override
  String get subscriptionPurchaseThankYou =>
      '感谢您订阅！\n如果您对应用有任何意见或改进建议，欢迎随时联系支持团队';

  @override
  String get subscriptionRestored => 'Premium 权限已恢复';

  @override
  String get subscriptionNothingToRestore => '未发现有效的 Premium 购买';

  @override
  String get subscriptionPending => '付款正在等待批准 - Premium 将在确认后激活';

  @override
  String get subscriptionEntitlementMissing =>
      '购买已完成，但 Premium 权限尚未生效 — 请尝试恢复购买';

  @override
  String get subscriptionRestoreDescription => '恢复之前购买的权限';

  @override
  String subscriptionRenewsOn(String date) {
    return '续订日期：$date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return '访问权限有效期至 $date';
  }

  @override
  String get weekly => '每周';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageBulgarian => 'Български';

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
  String get historyFiltersTitle => '筛选';

  @override
  String get currentLanguage => '当前语言';

  @override
  String get searchLanguages => '搜索语言';

  @override
  String get noMatchingLanguages => '未找到语言';

  @override
  String get tryAnotherLanguageQuery => '请尝试其他名称或语言代码';

  @override
  String get chooseAMonth => '选择月份';

  @override
  String get pickerDone => '完成';

  @override
  String undoSecondsRemaining(int seconds) {
    return '还可在 $seconds 秒内撤销';
  }

  @override
  String get currentMonth => '本月';

  @override
  String get currentYear => '今年';

  @override
  String get returnToCurrentMonth => '回到本月';

  @override
  String get returnToCurrentYear => '回到今年';

  @override
  String get searchCurrencies => '货币代码或符号';

  @override
  String get noMatchingCurrencies => '未找到货币';

  @override
  String get tryAnotherCurrencyQuery => '请尝试其他货币代码或符号';

  @override
  String get premiumAdFreeTitle => '无广告';

  @override
  String get premiumAdFreeDescription => 'Premium 移除整个应用中的广告';

  @override
  String get addTransactionDiscoveryMessage => '支出还是收入？轻点几下就记好';

  @override
  String get onboardingQuickStartTitle => '三步添加第一笔记录';

  @override
  String onboardingStartStep(String buttonLabel) {
    return '点击下方的“$buttonLabel”';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return '在“$overviewLabel”页面，点击底部中间的 + 按钮';
  }

  @override
  String get onboardingSaveStep => '输入金额、选择类别并保存记录';

  @override
  String get discoveryOverviewMessage => '还剩多少，钱花在哪，一目了然';

  @override
  String get discoveryHistoryMessage => '搜索加筛选，每笔记录轻松找到';

  @override
  String get discoveryAnalyticsMessage => '用 Premium 跟踪开销，规划预算';

  @override
  String get discoverySettingsMessage => '按喜好设置 Senfy，别忘了备份数据';

  @override
  String get discoveryNext => '下一步';

  @override
  String get discoveryBack => '上一步';

  @override
  String get discoverySkip => '跳过';

  @override
  String get discoveryDone => '完成';

  @override
  String discoveryStepProgress(int current, int total) {
    return '第 $current 步，共 $total 步';
  }

  @override
  String categoryFilterCount(int count) {
    return '$count 个分类';
  }

  @override
  String get categoryArchiveTitle => '分类归档';

  @override
  String categoryArchiveCount(int count) {
    return '归档（$count）';
  }

  @override
  String get categoryArchiveDescription => '添加记录时不再显示这些分类，但历史记录和报表会保留';

  @override
  String get categoryArchiveEmpty => '暂无已归档分类';

  @override
  String get categoryArchiveEmptyDescription => '归档的此类分类会显示在这里';

  @override
  String get categoryListEmptyDescription => '点击 + 添加分类，或从归档中恢复分类';

  @override
  String get categoryArchivedResult => '分类已移至归档';

  @override
  String get categoryRestoredResult => '分类已恢复到列表';

  @override
  String get premiumUnlimitedCategoriesTitle => '自定义分类不限量';

  @override
  String get premiumUnlimitedCategoriesDescription => '按需创建任意数量的支出和收入分类';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    return '最多 $limit 个自定义分类';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return '已使用 $used 个，共 $limit 个';
  }

  @override
  String get customCategoryLimitDescription => '基础版中，支出和收入共用此限额，已归档分类不计入';

  @override
  String get expenseAdded => '支出已添加';

  @override
  String get incomeAdded => '收入已添加';

  @override
  String get keepTransaction => '保留';

  @override
  String get categoryAdded => '分类已添加';

  @override
  String get transactionUpdated => '交易已更新';

  @override
  String get transactionNoteLabel => '备注';

  @override
  String get optionalFieldHint => '选填';

  @override
  String get deleteAmountDigit => '删除最后一个字符';

  @override
  String get clearAmount => '长按清空金额';

  @override
  String transactionDateToday(String date) {
    return '今天，$date';
  }

  @override
  String get noAvailableCategories => '暂无可用分类';

  @override
  String get manageCategoriesHint => '请在设置中添加分类或恢复已归档的分类';

  @override
  String get saveNote => '保存备注';

  @override
  String get welcomeHeadline => '清楚掌握\n每一笔钱的去向';

  @override
  String get welcomeDescription => '收入、支出和结余，一目了然';

  @override
  String get welcomePrivacy => '收支记录保存在您的设备上';

  @override
  String get addTransactionNote => '添加备注';

  @override
  String get transactionActions => '交易操作';

  @override
  String get adsPrivacySubtitle => '隐私';

  @override
  String get adsPrivacyTitle => '广告偏好设置';

  @override
  String get adsPrivacyUnavailable => '无法打开广告偏好设置，请稍后重试';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get termsOfUse => '使用条款';

  @override
  String get legalSectionTitle => '法律信息';

  @override
  String get legalDocumentPendingTitle => '文件准备中';

  @override
  String get legalDocumentPendingBody => '公开文件将在发布前显示在此处，目前这是用于测试界面的临时页面';

  @override
  String get subscriptionBillingDisclosure => '订阅会自动续订，直到您在商店设置中取消，删除应用不会取消订阅';

  @override
  String get adsSectionTitle => '广告';

  @override
  String get adsPrivacyNotRequired => 'Google 目前不要求此设备显示隐私选项表单';

  @override
  String get externalLinkUnavailable => '无法打开链接，请稍后重试';

  @override
  String get currentSubscriptionPlan => '当前方案';

  @override
  String get upgradeToPremium => '升级到 Premium';

  @override
  String get contactSupport => '联系支持';

  @override
  String get cancelSubscription => '取消订阅';

  @override
  String get aboutApp => '关于应用';

  @override
  String get additionalSettings => '更多设置';

  @override
  String get supportMessageIntro => '告诉我们遇到的问题或希望改进的地方';

  @override
  String get supportMessageHint => '您的消息';

  @override
  String get supportReplyHint => '我们会通过此邮箱回复您的消息';

  @override
  String get supportMessageSend => '发送消息';

  @override
  String get supportMessageSending => '正在发送…';

  @override
  String get supportMessageAccepted => '消息已发送';

  @override
  String get supportMessageInvalid => '请输入不超过 2000 个字符的消息';

  @override
  String get supportConnectionFailed => '无法连接';

  @override
  String get supportConnectionHint => '请检查网络连接';

  @override
  String get supportConnectionRetry => '重试连接';

  @override
  String get supportConnectionChecking => '正在连接…';

  @override
  String get supportMessageNetwork => '无法确认是否发送成功，文本已保留，请重试';

  @override
  String get supportMessageRateLimited => '请求过于频繁，请稍后重试';

  @override
  String get supportMessageUnavailable => '支持服务暂时不可用，文本已保留，请稍后重试';

  @override
  String get supportEmailLabel => '回复邮箱';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => '请输入有效的电子邮箱地址';

  @override
  String get supportCooldownHint => '每 10 分钟可发送一条消息';

  @override
  String supportCooldownUntil(String time) {
    return '您可以在 $time 发送下一条消息';
  }
}
