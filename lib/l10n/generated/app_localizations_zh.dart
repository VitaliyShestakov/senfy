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
  String get developmentAccessNotice => '仅在DEV环境中可见。不模拟真实购买，也不包含在备份中';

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
  String get reviewAccessCode => '访问码';

  @override
  String get reviewAccessActivate => '激活';

  @override
  String get reviewAccessCheck => '检查访问权限';

  @override
  String get reviewAccessDisconnect => '关闭演示访问';

  @override
  String get reviewAccessMissing => '尚未授予 Premium 访问权限，请稍后再次检查';

  @override
  String get reviewAccessGranted => 'Premium 访问权限已激活';

  @override
  String get reviewAccessDisconnected => '访问权限已关闭';

  @override
  String get reviewAccessInvalidCode => '请输入有效的访问码';

  @override
  String get reviewAccessUnavailable => '访问码暂时不可用';

  @override
  String get reviewAccessAlreadyPremium => 'Premium 已激活，无需访问码';

  @override
  String get companionHome => '家';

  @override
  String get companionIntroTitle => '陪你理财的小伙伴';

  @override
  String get companionIntroDescription => '记录收支，培养好习惯，为小伙伴布置温暖的家';

  @override
  String get companionProfile => '认识你的伙伴';

  @override
  String get companionNameHint => '请输入1至24个字符的名字';

  @override
  String get companionPet => '摸摸小伙伴';

  @override
  String get companionRoom => '你的房间';

  @override
  String get companionDecorate => '布置房间';

  @override
  String get companionPlan => '每月支出计划';

  @override
  String get companionPlanDescription => '设置本月的总支出上限';

  @override
  String get companionRemaining => '计划剩余金额';

  @override
  String get companionBudgetBasis => '根据截至今天的已记支出 · 月末预测超过上限的110%表示支出偏快';

  @override
  String get companionTasks => '任务';

  @override
  String get companionDaily => '回顾今天';

  @override
  String get companionDailyDescription => '检查今天的记录并确认已全部记账';

  @override
  String get companionNoActivity => '今天没有交易';

  @override
  String get companionRecorded => '已全部记录';

  @override
  String get companionWeekly => '每周回顾';

  @override
  String get companionWeeklyDescription => '回顾上周的收入、支出和最大支出类别';

  @override
  String get companionFirstPlan => '制定首个计划';

  @override
  String get companionFirstPlanDescription => '首次设置月度上限可获得一个关爱点';

  @override
  String get companionRewardDescription => '记录财务、照顾宠物并完成任务，赢取爱心，解锁家居物品';

  @override
  String get companionCompleted => '已完成';

  @override
  String get companionEquip => '放入房间';

  @override
  String get companionPreview => '预览';

  @override
  String get companionRemove => '从房间移除';

  @override
  String get companionBackup => '伙伴备份';

  @override
  String get companionBackupDescription => '伙伴、房间、奖励和月度上限 · 财务记录单独备份';

  @override
  String get companionBackupConfirm => '用此备份替换伙伴、房间、奖励和月度上限？财务记录保持不变';

  @override
  String get companionWeekCategory => '最大支出类别';

  @override
  String get companionProgressError => '无法加载伙伴 · 请重试或恢复伙伴备份';

  @override
  String companionCareMarks(int count) {
    return '关爱点：$count';
  }

  @override
  String companionUnlockAt(int count) {
    return '所需关爱点：$count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': '猫咪',
      'dog': '小狗',
      'other': '猫咪',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': '一起制定计划，找到合适的节奏',
      'calm': '已记录的支出符合计划',
      'concerned': '支出节奏超出计划 · 一起看看吧',
      'joyful': '一点关爱，一点快乐——做得好',
      'other': '一起制定计划，找到合适的节奏',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': '简易小窝',
      'simpleRug': '简易地毯',
      'ball': '小球',
      'stripedRug': '条纹地毯',
      'fern': '蕨类盆栽',
      'wovenBed': '藤编小窝',
      'garland': '彩旗挂饰',
      'plush': '毛绒兔子',
      'starWallpaper': '星星壁纸',
      'cloudBed': '云朵小窝',
      'moonLamp': '月亮灯',
      'constellation': '星座挂画',
      'bookStack': '一摞书',
      'sunPillow': '太阳抱枕',
      'flowerVase': '雏菊花瓶',
      'dreamMobile': '梦幻挂饰',
      'leafRug': '叶子地毯',
      'patchworkBed': '拼布宠物床',
      'other': '简易小窝',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return '等级 $level';
  }

  @override
  String get companionClaimReward => '领取奖励';

  @override
  String get companionNextRewards => '下一批奖励';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': '呼噜！',
      'dog': '汪！你好',
      'other': '呼噜！',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription => '记录财务、照顾宠物并完成任务，赢取爱心，解锁家居物品';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': '记录支出: $target',
      'income': '记录收入: $target',
      'recordDays': '新增记录天数: $target',
      'dailyReviews': '每日财务检查: $target',
      'weeklyReviews': '每周回顾: $target',
      'petDays': '抚摸宠物天数: $target',
      'decorationDays': '装饰家园天数: $target',
      'backupDays': '保存进度天数: $target',
      'planMonths': '制定计划月数: $target',
      'other': '任务: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'Spine 原型';

  @override
  String get companionSpineHint => 'Spine 演示猫头鹰：在场景上滑动手指，它会转身；轻触即可查看反应';

  @override
  String get companionAnimationPause => '暂停动画';

  @override
  String get companionAnimationResume => '继续动画';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get developmentAccessIsActive => '開發訪問權限已激活';

  @override
  String get moreInsightIntoYourEveryday => '掌握收支 · 無廣告';

  @override
  String get preferences => '偏好設定';

  @override
  String get language => '語言';

  @override
  String get appearance => '外觀';

  @override
  String get light => '淺色';

  @override
  String get dark => '深色';

  @override
  String get system => '跟隨系統';

  @override
  String get currency => '幣別';

  @override
  String get categories => '分類';

  @override
  String get personalizeYourTracker => '個性化您的智能設備';

  @override
  String get yourData => '您的資料';

  @override
  String get backupCopyLabel => '備份';

  @override
  String get backupRestoreLabel => '恢復';

  @override
  String get backupStorageWarning => '刪除應用程式前，請將備份轉移到其他位置';

  @override
  String get backupStorageHelpTitle => '備份儲存在哪裡？';

  @override
  String get backupStorageIosTitle => '在 iOS 上';

  @override
  String get backupStorageIphoneLocation => '檔案 → 我的 iPhone → Senfy';

  @override
  String get backupStorageAndroidTitle => '在 Android 上';

  @override
  String get backupStorageAndroidLocation => '儲存備份時選擇資料夾';

  @override
  String get backupStorageRemovalTitle => '請妥善保管備份';

  @override
  String get backupStorageRemovalHint =>
      '在 iPhone 上刪除 Senfy 時，應用程式資料夾中的備份也會被刪除\n\n刪除應用程式前，請開啟「檔案」，將備份移至 iCloud Drive 或 Senfy 之外的資料夾';

  @override
  String settingsAppVersion(String version) {
    return '版本 $version';
  }

  @override
  String get saveBackup => '儲存備份';

  @override
  String get keepACopyOutsideTheDatabase => '在資料庫外保留一份副本';

  @override
  String get restoreBackup => '恢複資料';

  @override
  String get replaceDataFromASenfyFile => '用 Senfy 文件中的資料替換目前資料';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      '在 iPhone 上，備份儲存在「檔案」→「我的 iPhone」→「Senfy」。刪除應用程式前，請先將備份移至其他位置。在 Android 上，儲存時可選擇目的地';

  @override
  String get subscription => '訂閱';

  @override
  String get demoModeNoCharges => '演示模式 · 免費';

  @override
  String get restorePurchases => '恢復購買';

  @override
  String get availableAfterStoreSetup => '商店設定後可用';

  @override
  String get demoModeRealPurchasesAreNotConnected => '演示模式：真實購買未連接';

  @override
  String get manageSubscription => '管理訂閱';

  @override
  String get noActiveStoreSubscription => '無活躍商店訂閱';

  @override
  String get thereIsNoStoreSubscriptionToManage => '演示模式下沒有可管理的商店訂閱';

  @override
  String get developmentTools => '開發工具';

  @override
  String get testPremiumAccess => '測試 Premium 權限';

  @override
  String get developmentAccessNotice => '僅在DEV環境中可見。不模擬真實購買，也不包含在備份中';

  @override
  String get free => '免費';

  @override
  String get premiumActive => 'Premium 主動';

  @override
  String get premiumExpired => 'Premium 已過期';

  @override
  String get madeForAMoreMindfulEverydayV1 => '為更用心的每一天而生';

  @override
  String get backupSaved => '備份已儲存';

  @override
  String get savingCancelled => '儲存取消';

  @override
  String get replaceYourData => '要替換目前資料嗎？';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      '所有收支記錄、分類、預算和設定都將被替換';

  @override
  String get backupRestoreSaveHint => '先儲存目前資料的備份，方便以後恢復';

  @override
  String get cancel => '取消';

  @override
  String get replaceWithoutSaving => '不儲存直接替換';

  @override
  String get saveAndRestore => '儲存並恢復';

  @override
  String get backupRestored => '備份已恢復';

  @override
  String get newCategory => '新類別';

  @override
  String get expenses => '費用';

  @override
  String get income => '收入';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      'Free 包括 3 個活動自訂類別。存檔類別保留在您的報告中';

  @override
  String get archived => '存檔';

  @override
  String get builtIn => '內置';

  @override
  String get custom => '自訂';

  @override
  String get restoreCategory => '恢復類別';

  @override
  String get archiveCategory => '歸檔類別';

  @override
  String get editCategory => '編輯類別';

  @override
  String get name => '名稱';

  @override
  String get expense => '支出';

  @override
  String get icon => '圖示';

  @override
  String get color => '顏色';

  @override
  String get color2 => '顏色';

  @override
  String get enterACategoryName => '輸入類別名稱';

  @override
  String get saveCategory => '儲存類別';

  @override
  String get changeCurrency => '變更記帳幣別';

  @override
  String get oneCurrencyAClearPicture => '一種貨幣。清晰圖片';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      '所有交易和預算都將使用您提供的一種匯率進行轉換。這不是歷史匯率轉換';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd => '選擇您的交易和報告的貨幣';

  @override
  String get newCurrency => '新幣';

  @override
  String get exchangeRate => '匯率';

  @override
  String get previewConversion => '預覽轉換';

  @override
  String get saveCurrency => '儲存貨幣';

  @override
  String get beforeAfter => '之前 → 之後';

  @override
  String transactionsBudgets(String value1, String value2) {
    return '交易：$value1 · 預算：$value2';
  }

  @override
  String get budget => '預算';

  @override
  String get eachAmountIsRoundedToTheNew => '每個金額均四捨五入到新貨幣的最小單位。轉換前必須儲存備份';

  @override
  String get saveBackupConvert => '儲存備份並轉換';

  @override
  String get convertAllYourData => '轉換您的所有資料嗎？';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      '交易和預算將會改變。要稍後撤消此操作，請恢復備份。需要儲存備份';

  @override
  String get currencyConvertedBackupSaved => '貨幣轉換。備份已儲存';

  @override
  String get backupCancelledNothingWasChanged => '備份已取消。沒有任何改變';

  @override
  String get premiumCategoriesShortTitle => '不限數量的分類';

  @override
  String get analyticsPremiumTitle => '更好地掌控';

  @override
  String get analyticsPremiumTitleAccent => '您的財務';

  @override
  String get analyticsPremiumDescription => 'Premium 解鎖詳細報告和每月支出計劃。您將得到以下結果：';

  @override
  String get analyticsComparisonTitle => '比較週期';

  @override
  String get analyticsComparisonDescription => '查看收入和支出如何按月、年和類別變化';

  @override
  String get analyticsTrendsTitle => '年度趨勢';

  @override
  String get analyticsTrendsDescription => '在單個圖表中找出您支出最高的月份';

  @override
  String get savedBudgets => '節省的預算';

  @override
  String get savedBudgetsReadOnly => '您的預算還在這裡。創建和編輯預算需要 Premium';

  @override
  String get thisPeriodIsStillInProgress => '本期仍在進行中';

  @override
  String get aBiggerPicture => '更大的圖片';

  @override
  String get compareMonthsAndYearsSpotChangesBy => '比較月份和年份，按類別發現變化，並探索您的年度趨勢';

  @override
  String get yearAtAGlance => '年份一覽';

  @override
  String get categoryBudgets => '類別預算';

  @override
  String get addBudgetShort => '添加';

  @override
  String get addBudget => '添加預算';

  @override
  String get previousMonth => '上個月';

  @override
  String get nextMonth => '下個月';

  @override
  String get spendWithAPlan => '計劃消費';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS => '設定每月類別限制。在下次購買之前查看還剩下什麼';

  @override
  String get aPlanStartsHere => '計劃從這裡開始';

  @override
  String get chooseACategoryAndAMonthlySpending => '選擇類別和每月支出限額';

  @override
  String get createBudget => '創建預算';

  @override
  String get previousMonthCopiedExistingLimitsWereKept => '複製上個月。保留現有限制';

  @override
  String get copyPreviousMonth => '複製上個月';

  @override
  String get illustrationYourReportsUnlockWithPremium => '圖·您的報告用Premium 解鎖';

  @override
  String get explorePremium => '瞭解 Premium';

  @override
  String get comparedWithThePreviousPeriod => '期間對比';

  @override
  String get byCategory => '按類別';

  @override
  String get analyticsNoPreviousExpenses => '上一期間沒有支出';

  @override
  String get analyticsNoPreviousIncome => '上一期間沒有收入';

  @override
  String analyticsAmountIncreased(String amount) {
    return '增加 $amount';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return '減少 $amount';
  }

  @override
  String get analyticsAmountUnchanged => '無變化';

  @override
  String get noPreviousAmount => '沒有先前金額';

  @override
  String overBudgetBy(String value1) {
    return '超出預算 $value1';
  }

  @override
  String left(String value1) {
    return '剩餘 $value1';
  }

  @override
  String get monthlyBudget => '每月預算';

  @override
  String get category => '類別';

  @override
  String get spendingLimit => '消費限額';

  @override
  String get saveBudget => '節省預算';

  @override
  String get budgetActions => '預算操作';

  @override
  String get deleteBudget => '刪除預算';

  @override
  String get overview => '概覽';

  @override
  String get transactions => '交易';

  @override
  String get insights => '分析';

  @override
  String get settings => '設定';

  @override
  String get storedOnYourDevice => '存儲在您的設備上';

  @override
  String get makeRoomForWhatMatters => '為重要的事情騰出空間';

  @override
  String get everyLittleDetailInOnePlace => '每一個小細節，都集中在一處';

  @override
  String get understandYourMoneyALittleBetter => '更好地瞭解你的錢';

  @override
  String get yourMoneyYourPreferences => '你的錢。您的偏好';

  @override
  String get recentTransactions => '近期交易';

  @override
  String get seeAll => '查看全部';

  @override
  String get aFreshStart => '一個新的開始';

  @override
  String get addYourFirstExpenseOrIncomeTo => '添加您的第一筆支出或收入，讓您的資金一目瞭然';

  @override
  String get addTransaction => '添加交易';

  @override
  String get addExpense => '添加費用';

  @override
  String get history => '歷史記錄';

  @override
  String get searchNotes => '搜索筆記';

  @override
  String get all => '全部';

  @override
  String get allCategories => '所有類別';

  @override
  String get applyFilters => '應用程式';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已選擇 $count 個類別',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => '清除類別';

  @override
  String get nothingHereYet => '這裡還沒有';

  @override
  String get tryAnotherPeriodOrFilterOrAdd => '嘗試其他期間或過濾器，或添加交易';

  @override
  String get month => '月份';

  @override
  String get year => '年份';

  @override
  String get previousPeriod => '上期';

  @override
  String get chooseAYear => '選擇年份';

  @override
  String get nextPeriod => '下一期';

  @override
  String get currentPeriod => '目前週期';

  @override
  String get remainingThisPeriod => '本期結餘';

  @override
  String get whereItAllGoes => '支出分布';

  @override
  String get totalSpent => '總支出';

  @override
  String categories2(String value1) {
    return '$value1 類別';
  }

  @override
  String get yourFirstExpenseWillBringThisChart => '您的第一筆支出將使這張圖表變得栩栩如生';

  @override
  String get newTransaction => '新交易';

  @override
  String get editTransaction => '編輯交易';

  @override
  String get amount => '金額';

  @override
  String get category2 => '類別';

  @override
  String get date => '日期';

  @override
  String get noteOptional => '注（可選）';

  @override
  String get saveTransaction => '儲存交易';

  @override
  String get deleteTransaction => '刪除交易';

  @override
  String get deleteAction => '刪除';

  @override
  String get deleteTransactionConfirmation => '這筆交易將從歷史記錄中刪除，該時段的匯總金額將重新計算';

  @override
  String get chooseACategory => '選擇類別';

  @override
  String get transactionDeleted => '交易已刪除';

  @override
  String get undo => '撤消';

  @override
  String get close => '關閉';

  @override
  String get makeSpaceForEveryPartOfYour => '為您生活的每個部分騰出空間';

  @override
  String get seeHowYourHabitsChangeOverTime => '查看您的習慣如何隨時間變化';

  @override
  String get giveEveryCategoryALittleDirection => '給每個類別一個小方向';

  @override
  String get moreClarityMorePossibilities => '更清晰。更多可能性';

  @override
  String get unlimitedCustomCategories => '無限自訂類別';

  @override
  String get periodComparisonsYearlyTrends => '期間比較和年度趨勢';

  @override
  String get monthlyCategoryBudgets => '每月類別預算';

  @override
  String get yearly => '每年';

  @override
  String get monthly => '每月';

  @override
  String get demo => '演示';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      '演示模式 · 無費用\n商店購買未連接。價格將在商店設定後出現';

  @override
  String get demoOnlyNoPaymentWasMadeAnd => '僅演示。未付款且未激活訂閱';

  @override
  String get previewSubscription => '預覽訂閱';

  @override
  String get demoModeStoreRestorationIsNotConnected => '演示模式：存儲恢復未連接';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      '無試用期。連接商店支付後即可進行真正的訂閱管理';

  @override
  String get yourCurrency => '你的記帳幣別';

  @override
  String get letSGetStarted => '讓我們開始吧';

  @override
  String get noRegistrationRequired => '無需註冊';

  @override
  String get appName => 'Senfy';

  @override
  String get continueFree => '繼續免費';

  @override
  String get categoryRequired => '選擇類別';

  @override
  String get errorAmount => '輸入金額';

  @override
  String get errorPrecision => '使用該貨幣支持的小數位數';

  @override
  String get errorRate => '輸入正匯率（最多 12 位小數）';

  @override
  String get errorBackup => '此備份已損壞或使用不支持的格式';

  @override
  String get errorStaleConversion => '您的資料已更改。請再次預覽轉換結果';

  @override
  String get errorConversion => '請檢查資料。轉換後的金額必須大於零且不超出允許範圍';

  @override
  String get errorBudgetExists => '所選月份已存在此類別的預算';

  @override
  String get errorBudgetChanged => '預算已更改，請重新打開後重試';

  @override
  String get errorGeneric => '無法完成此操作。您儲存的資料是安全的。請再試一次';

  @override
  String get errorUndo => '更改貨幣後無法撤消。如果需要，恢復備份';

  @override
  String get uiKit => 'UI 套件';

  @override
  String get uiKitDescription => '共享組件和設計代幣';

  @override
  String get primaryAction => '主要動作';

  @override
  String get secondaryAction => '輔助動作';

  @override
  String get inputExample => '輸入示例';

  @override
  String get loadingData => '打開您的智能設備…';

  @override
  String get noActiveCategories => '恢復設定中的類別以添加交易';

  @override
  String iconColor(int number) {
    return '顏色 $number';
  }

  @override
  String get demoPurchaseResult => '僅演示。未付款且未激活訂閱';

  @override
  String get demoRestoreResult => '演示模式：存儲恢復未連接';

  @override
  String get backupSavedResult => '備份已儲存';

  @override
  String get backupCancelledResult => '儲存取消';

  @override
  String get backupRestoredResult => '備份已恢復';

  @override
  String get conversionSavedResult => '貨幣轉換。備份已儲存';

  @override
  String get conversionCancelledResult => '備份已取消。沒有任何改變';

  @override
  String get copiedBudgetsTitle => '預算已複製';

  @override
  String get copiedBudgetsDescription => '已保留現有額度';

  @override
  String get copiedBudgetsResult => '複製上個月。保留現有限制';

  @override
  String get categoryExpenseGroceries => '雜貨';

  @override
  String get categoryExpenseCafe => '咖啡館和餐廳';

  @override
  String get categoryExpenseTransport => '運輸';

  @override
  String get categoryExpenseHome => '居家與帳單';

  @override
  String get categoryExpenseShopping => '購物';

  @override
  String get categoryExpenseHealth => '健康';

  @override
  String get categoryExpenseFun => '娛樂';

  @override
  String get categoryExpenseEducation => '教育';

  @override
  String get categoryExpenseTravel => '旅行';

  @override
  String get categoryExpenseOther => '其他';

  @override
  String get categoryIncomeSalary => '工資';

  @override
  String get categoryIncomeFreelance => '自由職業';

  @override
  String get categoryIncomeGift => '禮品';

  @override
  String get categoryIncomeInvestments => '投資';

  @override
  String get categoryIncomeOther => '其他收入';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個類別',
      zero: '暫無類別',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => '繼續';

  @override
  String get senfyPremium => 'Senfy Premium';

  @override
  String get couldNotOpenYourData => '無法打開您的資料';

  @override
  String get yourDatabaseHasNotBeenResetRetry => '您的資料庫尚未重置。重試打開它';

  @override
  String get retry => '重試';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return '預算·$category';
  }

  @override
  String get searchCategories => '搜索類別';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => '清除搜索';

  @override
  String get noMatchingCategories => '無匹配類別';

  @override
  String get tryAnotherCategoryQuery => '嘗試其他名稱或清除搜索';

  @override
  String get resetFilters => '復位';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 筆交易',
      zero: '暫無交易',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode => '測試模式·無實際費用';

  @override
  String get subscriptionUnknown => '訂閱狀態不可用';

  @override
  String get subscriptionNetwork => '無法連接到訂閱服務 — 檢查您的連接並重試';

  @override
  String get subscriptionConfiguration => '此版本的應用程式尚未配置購買功能';

  @override
  String get subscriptionUnavailable => '訂閱計劃不可用 - 請稍後重試';

  @override
  String get subscriptionNotAllowed => '商店無法完成購買 — 檢查您的帳戶和付款設定';

  @override
  String get subscriptionUnsupported => '訂閱適用於 iOS 和 Android 應用程式';

  @override
  String get subscriptionBusy => '訂閱操作已在進行中';

  @override
  String get subscriptionError => '無法完成訂閱操作 — 請重試';

  @override
  String get subscriptionPurchased => 'Premium 權限已啟用';

  @override
  String get subscriptionPurchaseThankYou =>
      '感謝你訂閱！\n如果對應用程式有任何意見或改善建議，歡迎隨時聯絡支援團隊';

  @override
  String get subscriptionRestored => 'Premium 權限已恢復';

  @override
  String get subscriptionNothingToRestore => '未發現有效的 Premium 購買';

  @override
  String get subscriptionPending => '付款正在等待批准 - Premium 將在確認後激活';

  @override
  String get subscriptionEntitlementMissing =>
      '購買已完成，但 Premium 權限尚未生效 — 請嘗試恢復購買';

  @override
  String get subscriptionRestoreDescription => '恢復之前購買的權限';

  @override
  String subscriptionRenewsOn(String date) {
    return '續訂日期：$date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return '訪問權限有效期至 $date';
  }

  @override
  String get weekly => '每周';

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
  String get historyFiltersTitle => '篩選';

  @override
  String get currentLanguage => '目前語言';

  @override
  String get searchLanguages => '搜索語言';

  @override
  String get noMatchingLanguages => '未找到語言';

  @override
  String get tryAnotherLanguageQuery => '請嘗試其他名稱或語言代碼';

  @override
  String get chooseAMonth => '選擇月份';

  @override
  String get pickerDone => '完成';

  @override
  String undoSecondsRemaining(int seconds) {
    return '還可在 $seconds 秒內撤銷';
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
  String get searchCurrencies => '貨幣代碼或符號';

  @override
  String get noMatchingCurrencies => '未找到貨幣';

  @override
  String get tryAnotherCurrencyQuery => '請嘗試其他貨幣代碼或符號';

  @override
  String get premiumAdFreeTitle => '無廣告';

  @override
  String get premiumAdFreeDescription => 'Premium 移除整個應用程式中的廣告';

  @override
  String get addTransactionDiscoveryMessage => '支出還是收入？輕點幾下就記好';

  @override
  String get onboardingQuickStartTitle => '三步添加第一筆記錄';

  @override
  String onboardingStartStep(String buttonLabel) {
    return '點選下方的“$buttonLabel”';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return '在“$overviewLabel”頁面，點選底部中間的 + 按鈕';
  }

  @override
  String get onboardingSaveStep => '輸入金額、選擇類別並儲存記錄';

  @override
  String get discoveryOverviewMessage => '還剩多少，錢花在哪，一目瞭然';

  @override
  String get discoveryHistoryMessage => '搜索加篩選，每筆記錄輕鬆找到';

  @override
  String get discoveryAnalyticsMessage => '用 Premium 跟蹤開銷，規劃預算';

  @override
  String get discoverySettingsMessage => '按喜好設定 Senfy，別忘了備份資料';

  @override
  String get discoveryNext => '下一步';

  @override
  String get discoveryBack => '上一步';

  @override
  String get discoverySkip => '跳過';

  @override
  String get discoveryDone => '完成';

  @override
  String discoveryStepProgress(int current, int total) {
    return '第 $current 步，共 $total 步';
  }

  @override
  String categoryFilterCount(int count) {
    return '$count 個分類';
  }

  @override
  String get categoryArchiveTitle => '分類歸檔';

  @override
  String categoryArchiveCount(int count) {
    return '歸檔（$count）';
  }

  @override
  String get categoryArchiveDescription => '添加記錄時不再顯示這些分類，但歷史記錄和報表會保留';

  @override
  String get categoryArchiveEmpty => '暫無已歸檔分類';

  @override
  String get categoryArchiveEmptyDescription => '歸檔的此類分類會顯示在這裡';

  @override
  String get categoryListEmptyDescription => '點選 + 添加分類，或從歸檔中恢復分類';

  @override
  String get categoryArchivedResult => '分類已移至歸檔';

  @override
  String get categoryRestoredResult => '分類已恢復到列表';

  @override
  String get premiumUnlimitedCategoriesTitle => '自訂分類不限量';

  @override
  String get premiumUnlimitedCategoriesDescription => '按需創建任意數量的支出和收入分類';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '最多 $limit 個自訂分類',
    );
    return '$_temp0';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return '已使用 $used 個，共 $limit 個';
  }

  @override
  String get customCategoryLimitDescription => '基礎版中，支出和收入共用此限額，已歸檔分類不計入';

  @override
  String get expenseAdded => '支出已添加';

  @override
  String get incomeAdded => '收入已添加';

  @override
  String get keepTransaction => '保留';

  @override
  String get categoryAdded => '分類已添加';

  @override
  String get transactionUpdated => '交易已更新';

  @override
  String get transactionNoteLabel => '備注';

  @override
  String get optionalFieldHint => '選填';

  @override
  String get deleteAmountDigit => '刪除最後一個字符';

  @override
  String get clearAmount => '長按清空金額';

  @override
  String transactionDateToday(String date) {
    return '今天，$date';
  }

  @override
  String get noAvailableCategories => '暫無可用分類';

  @override
  String get manageCategoriesHint => '請在設定中添加分類或恢復已歸檔的分類';

  @override
  String get saveNote => '儲存備注';

  @override
  String get welcomeHeadline => '清楚掌握\n每一筆花費';

  @override
  String get welcomeDescription => '收入、支出和結餘，一目瞭然';

  @override
  String get welcomePrivacy => '收支記錄儲存在您的設備上';

  @override
  String get addTransactionNote => '添加備注';

  @override
  String get transactionActions => '交易操作';

  @override
  String get adsPrivacySubtitle => '隱私';

  @override
  String get adsPrivacyTitle => '廣告偏好設定';

  @override
  String get adsPrivacyUnavailable => '無法打開廣告偏好設定，請稍後重試';

  @override
  String get privacyPolicy => '隱私政策';

  @override
  String get termsOfUse => '使用條款';

  @override
  String get legalSectionTitle => '法律信息';

  @override
  String get legalDocumentPendingTitle => '文件準備中';

  @override
  String get legalDocumentPendingBody => '公開文件將在發佈前顯示在此處，目前這是用於測試介面的臨時頁面';

  @override
  String get subscriptionBillingDisclosure =>
      '訂閱會自動續訂，直到您在商店設定中取消，刪除應用程式不會取消訂閱';

  @override
  String get adsSectionTitle => '廣告';

  @override
  String get adsPrivacyNotRequired => 'Google 目前不要求此設備顯示隱私選項表單';

  @override
  String get externalLinkUnavailable => '無法打開鏈接，請稍後重試';

  @override
  String get currentSubscriptionPlan => '目前方案';

  @override
  String get upgradeToPremium => '升級到 Premium';

  @override
  String get contactSupport => '聯絡支持';

  @override
  String get cancelSubscription => '取消訂閱';

  @override
  String get aboutApp => '關於應用程式';

  @override
  String get additionalSettings => '更多設定';

  @override
  String get supportMessageIntro => '告訴我們遇到的問題或希望改進的地方';

  @override
  String get supportMessageHint => '您的消息';

  @override
  String get supportReplyHint => '我們會通過此郵箱回復您的消息';

  @override
  String get supportMessageSend => '發送消息';

  @override
  String get supportMessageSending => '正在發送…';

  @override
  String get supportMessageAccepted => '消息已發送';

  @override
  String get supportMessageInvalid => '請輸入不超過 2000 個字符的消息';

  @override
  String get supportConnectionFailed => '無法連接';

  @override
  String get supportConnectionHint => '請檢查網路連接';

  @override
  String get supportConnectionRetry => '重試連接';

  @override
  String get supportConnectionChecking => '正在連接…';

  @override
  String get supportMessageNetwork => '無法確認是否發送成功，文本已保留，請重試';

  @override
  String get supportMessageRateLimited => '請求過於頻繁，請稍後重試';

  @override
  String get supportMessageUnavailable => '支持服務暫時不可用，文本已保留，請稍後重試';

  @override
  String get supportEmailLabel => '回復郵箱';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => '請輸入有效的電子郵箱地址';

  @override
  String get supportCooldownHint => '每 10 分鐘可發送一條消息';

  @override
  String supportCooldownUntil(String time) {
    return '您可以在 $time 發送下一條消息';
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
  String get reviewAccessCode => '存取碼';

  @override
  String get reviewAccessActivate => '啟用';

  @override
  String get reviewAccessCheck => '檢查存取權限';

  @override
  String get reviewAccessDisconnect => '停用示範存取';

  @override
  String get reviewAccessMissing => '尚未授予 Premium 存取權限，請稍後再次檢查';

  @override
  String get reviewAccessGranted => 'Premium 存取權限已啟用';

  @override
  String get reviewAccessDisconnected => '存取權限已停用';

  @override
  String get reviewAccessInvalidCode => '請輸入有效的存取碼';

  @override
  String get reviewAccessUnavailable => '存取碼暫時無法使用';

  @override
  String get reviewAccessAlreadyPremium => 'Premium 已啟用，無需存取碼';

  @override
  String get companionHome => '家';

  @override
  String get companionIntroTitle => '陪你理財的小夥伴';

  @override
  String get companionIntroDescription => '記錄收支，培養好習慣，為小夥伴佈置溫暖的家';

  @override
  String get companionProfile => '認識你的夥伴';

  @override
  String get companionNameHint => '請輸入1至24個字元的名字';

  @override
  String get companionPet => '摸摸小夥伴';

  @override
  String get companionRoom => '你的房間';

  @override
  String get companionDecorate => '佈置房間';

  @override
  String get companionPlan => '每月支出計畫';

  @override
  String get companionPlanDescription => '設定本月的總支出上限';

  @override
  String get companionRemaining => '計畫剩餘金額';

  @override
  String get companionBudgetBasis => '根據截至今天的已記支出 · 月底預測超過上限的110%表示支出偏快';

  @override
  String get companionTasks => '任務';

  @override
  String get companionDaily => '回顧今天';

  @override
  String get companionDailyDescription => '檢查今天的紀錄並確認已全部記帳';

  @override
  String get companionNoActivity => '今天沒有交易';

  @override
  String get companionRecorded => '已全部記錄';

  @override
  String get companionWeekly => '每週回顧';

  @override
  String get companionWeeklyDescription => '回顧上週的收入、支出和最大支出類別';

  @override
  String get companionFirstPlan => '制定首個計畫';

  @override
  String get companionFirstPlanDescription => '首次設定每月上限可獲得一個關愛點';

  @override
  String get companionRewardDescription => '記錄財務、照顧寵物並完成任務，贏取愛心，解鎖居家物品';

  @override
  String get companionCompleted => '已完成';

  @override
  String get companionEquip => '放入房間';

  @override
  String get companionPreview => '預覽';

  @override
  String get companionRemove => '從房間移除';

  @override
  String get companionBackup => '夥伴備份';

  @override
  String get companionBackupDescription => '夥伴、房間、獎勵和每月上限 · 財務紀錄單獨備份';

  @override
  String get companionBackupConfirm => '用此備份取代夥伴、房間、獎勵和每月上限？財務紀錄保持不變';

  @override
  String get companionWeekCategory => '最大支出類別';

  @override
  String get companionProgressError => '無法載入夥伴 · 請重試或還原夥伴備份';

  @override
  String companionCareMarks(int count) {
    return '關愛點：$count';
  }

  @override
  String companionUnlockAt(int count) {
    return '所需關愛點：$count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': '貓咪',
      'dog': '小狗',
      'other': '貓咪',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': '一起制定計畫，找到合適的節奏',
      'calm': '已記錄的支出符合計畫',
      'concerned': '支出節奏超出計畫 · 一起看看吧',
      'joyful': '一點關愛，一點快樂——做得好',
      'other': '一起制定計畫，找到合適的節奏',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': '簡易小窩',
      'simpleRug': '簡易地毯',
      'ball': '小球',
      'stripedRug': '條紋地毯',
      'fern': '蕨類盆栽',
      'wovenBed': '藤編小窩',
      'garland': '彩旗掛飾',
      'plush': '絨毛兔子',
      'starWallpaper': '星星壁紙',
      'cloudBed': '雲朵小窩',
      'moonLamp': '月亮燈',
      'constellation': '星座掛畫',
      'bookStack': '一疊書',
      'sunPillow': '太陽抱枕',
      'flowerVase': '雛菊花瓶',
      'dreamMobile': '夢幻掛飾',
      'leafRug': '葉子地毯',
      'patchworkBed': '拼布寵物床',
      'other': '簡易小窩',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return '等級 $level';
  }

  @override
  String get companionClaimReward => '領取獎勵';

  @override
  String get companionNextRewards => '下一批獎勵';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': '呼嚕！',
      'dog': '汪！你好',
      'other': '呼嚕！',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription => '記錄財務、照顧寵物並完成任務，贏取愛心，解鎖居家物品';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': '記錄支出: $target',
      'income': '記錄收入: $target',
      'recordDays': '新增記錄天數: $target',
      'dailyReviews': '每日財務檢查: $target',
      'weeklyReviews': '每週回顧: $target',
      'petDays': '撫摸寵物天數: $target',
      'decorationDays': '裝飾家園天數: $target',
      'backupDays': '儲存進度天數: $target',
      'planMonths': '制定計畫月數: $target',
      'other': '任務: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'Spine 原型';

  @override
  String get companionSpineHint => 'Spine 示範貓頭鷹：在場景上滑動手指，牠會轉身；輕觸即可查看反應';

  @override
  String get companionAnimationPause => '暫停動畫';

  @override
  String get companionAnimationResume => '繼續動畫';
}
