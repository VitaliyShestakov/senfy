// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get developmentAccessIsActive => 'Тестовый доступ активен';

  @override
  String get moreInsightIntoYourEveryday =>
      'Больше возможностей для ваших финансов';

  @override
  String get preferences => 'Предпочтения';

  @override
  String get language => 'Язык';

  @override
  String get appearance => 'Оформление';

  @override
  String get light => 'Светлая';

  @override
  String get dark => 'Тёмная';

  @override
  String get system => 'Системная';

  @override
  String get currency => 'Валюта';

  @override
  String get categories => 'Категории';

  @override
  String get personalizeYourTracker => 'Настройте под себя';

  @override
  String get yourData => 'Ваши данные';

  @override
  String get saveBackup => 'Сохранить резервную копию';

  @override
  String get keepACopyOutsideTheDatabase => 'Сохраните копию отдельно от базы';

  @override
  String get restoreBackup => 'Восстановить из копии';

  @override
  String get replaceDataFromACashifyFile => 'Заменить данные из файла Cashify';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      'На iPhone копии находятся в «Файлы → На iPhone → Cashify». Перед удалением приложения перенесите их в другое место. На Android место сохранения выбирается при экспорте';

  @override
  String get subscription => 'Подписка';

  @override
  String get demoModeNoCharges => 'Деморежим · Без списаний';

  @override
  String get restorePurchases => 'Восстановить покупки';

  @override
  String get availableAfterStoreSetup => 'После подключения магазинов';

  @override
  String get demoModeRealPurchasesAreNotConnected =>
      'Деморежим: реальные покупки не подключены';

  @override
  String get manageSubscription => 'Управление подпиской';

  @override
  String get noActiveStoreSubscription => 'Магазинная подписка не оформлена';

  @override
  String get thereIsNoStoreSubscriptionToManage =>
      'В деморежиме магазинной подписки нет';

  @override
  String get developmentTools => 'Инструменты разработки';

  @override
  String get testPremiumAccess => 'Тестирование Premium';

  @override
  String get onlyVisibleInDebugBuildsDoesNot =>
      'Доступно только в debug-сборке. Не является покупкой и не переносится в резервной копии';

  @override
  String get free => 'Бесплатный';

  @override
  String get premiumActive => 'Premium активен';

  @override
  String get premiumExpired => 'Premium истёк';

  @override
  String get madeForAMoreMindfulEverydayV1 =>
      'Для осознанного отношения к финансам · v1.0.0';

  @override
  String get backupSaved => 'Резервная копия сохранена';

  @override
  String get savingCancelled => 'Сохранение отменено';

  @override
  String get replaceYourData => 'Заменить текущие данные?';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      'Копия заменит все операции, категории, бюджеты и настройки. Сохранить текущие данные перед заменой?';

  @override
  String get cancel => 'Отмена';

  @override
  String get replaceWithoutSaving => 'Заменить без сохранения';

  @override
  String get saveAndRestore => 'Сохранить и восстановить';

  @override
  String get backupRestored => 'Данные восстановлены';

  @override
  String get newCategory => 'Новая категория';

  @override
  String get expenses => 'Расходы';

  @override
  String get income => 'Доход';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      'Бесплатно доступны 3 активные свои категории. Архивные категории сохраняются в отчётах';

  @override
  String get archived => 'В архиве';

  @override
  String get builtIn => 'Встроенная';

  @override
  String get custom => 'Своя';

  @override
  String get restoreCategory => 'Вернуть категорию';

  @override
  String get archiveCategory => 'В архив';

  @override
  String get editCategory => 'Изменить категорию';

  @override
  String get name => 'Название';

  @override
  String get expense => 'Расход';

  @override
  String get icon => 'ИКОНКА';

  @override
  String get color => 'ЦВЕТ';

  @override
  String get color2 => 'Цвет';

  @override
  String get enterACategoryName => 'Введите название категории';

  @override
  String get saveCategory => 'Сохранить категорию';

  @override
  String get changeCurrency => 'Смена валюты';

  @override
  String get oneCurrencyAClearPicture => 'Одна валюта. Понятные итоги';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      'Все операции и бюджеты будут пересчитаны по одному заданному курсу. Исторические курсы не используются';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd =>
      'Выберите валюту для операций и отчётов';

  @override
  String get newCurrency => 'Новая валюта';

  @override
  String get exchangeRate => 'Курс обмена';

  @override
  String get previewConversion => 'Предварительный расчёт';

  @override
  String get saveCurrency => 'Сохранить валюту';

  @override
  String get beforeAfter => 'До → После';

  @override
  String transactionsBudgets(String value1, String value2) {
    return 'Операций: $value1 · Бюджетов: $value2';
  }

  @override
  String get budget => 'Бюджет';

  @override
  String get eachAmountIsRoundedToTheNew =>
      'Каждая сумма округляется до минимальной единицы новой валюты. Перед пересчётом обязательно сохраняется резервная копия';

  @override
  String get saveBackupConvert => 'Сохранить копию и пересчитать';

  @override
  String get convertAllYourData => 'Пересчитать все данные?';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      'Суммы операций и бюджетов изменятся. Вернуться назад можно восстановлением копии. Сохранение копии обязательно';

  @override
  String get currencyConvertedBackupSaved =>
      'Валюта пересчитана. Копия сохранена';

  @override
  String get backupCancelledNothingWasChanged =>
      'Сохранение копии отменено. Данные не изменены';

  @override
  String get analyticsPremiumTitle => 'Больше ясности в финансах';

  @override
  String get analyticsPremiumDescription =>
      'Подробные отчёты и планирование расходов доступны в Premium. Вот что вы получите:';

  @override
  String get analyticsComparisonTitle => 'Сравнение периодов';

  @override
  String get analyticsComparisonDescription =>
      'Смотрите, как меняются доходы и расходы по месяцам, годам и категориям';

  @override
  String get analyticsTrendsTitle => 'Динамика за год';

  @override
  String get analyticsTrendsDescription =>
      'Находите месяцы с наибольшими расходами на одном графике';

  @override
  String get savedBudgets => 'Сохранённые бюджеты';

  @override
  String get savedBudgetsReadOnly =>
      'Ваши бюджеты на месте. Создание и изменение лимитов доступны в Premium';

  @override
  String get thisPeriodIsStillInProgress => 'Текущий период ещё не завершён';

  @override
  String get aBiggerPicture => 'Посмотрите шире';

  @override
  String get compareMonthsAndYearsSpotChangesBy =>
      'Сравнивайте месяцы и годы, находите изменения по категориям и следите за динамикой за год';

  @override
  String get yearAtAGlance => 'Год в деталях';

  @override
  String get categoryBudgets => 'Бюджеты по категориям';

  @override
  String get addBudget => 'Добавить бюджет';

  @override
  String get previousMonth => 'Предыдущий месяц';

  @override
  String get nextMonth => 'Следующий месяц';

  @override
  String get spendWithAPlan => 'Планируйте расходы';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS =>
      'Установите месячные лимиты и следите за остатком перед следующей покупкой';

  @override
  String get aPlanStartsHere => 'Здесь начинается план';

  @override
  String get chooseACategoryAndAMonthlySpending =>
      'Выберите категорию и месячный лимит расходов';

  @override
  String get createBudget => 'Создать бюджет';

  @override
  String get previousMonthCopiedExistingLimitsWereKept =>
      'Предыдущий месяц скопирован. Существующие лимиты сохранены';

  @override
  String get copyPreviousMonth => 'Скопировать предыдущий месяц';

  @override
  String get illustrationYourReportsUnlockWithPremium =>
      'Пример · Ваши отчёты доступны в Premium';

  @override
  String get explorePremium => 'Подробнее о Premium';

  @override
  String get comparedWithThePreviousPeriod => 'Сравнение с предыдущим периодом';

  @override
  String get byCategory => 'ПО КАТЕГОРИЯМ';

  @override
  String get noPreviousAmount => 'Ранее операций не было';

  @override
  String overBudgetBy(String value1) {
    return 'Превышение: $value1';
  }

  @override
  String left(String value1) {
    return 'Осталось: $value1';
  }

  @override
  String get monthlyBudget => 'Месячный бюджет';

  @override
  String get category => 'Категория';

  @override
  String get spendingLimit => 'Лимит расходов';

  @override
  String get saveBudget => 'Сохранить бюджет';

  @override
  String get deleteBudget => 'Удалить бюджет';

  @override
  String get overview => 'Обзор';

  @override
  String get transactions => 'История';

  @override
  String get insights => 'Аналитика';

  @override
  String get settings => 'Настройки';

  @override
  String get storedOnYourDevice => 'Хранится на устройстве';

  @override
  String get makeRoomForWhatMatters => 'Больше места для важного';

  @override
  String get everyLittleDetailInOnePlace => 'Каждая операция — на своём месте';

  @override
  String get understandYourMoneyALittleBetter =>
      'Ваши финансы становятся понятнее';

  @override
  String get yourMoneyYourPreferences => 'Ваши финансы. Ваши правила';

  @override
  String get recentTransactions => 'Последние операции';

  @override
  String get seeAll => 'Все';

  @override
  String get aFreshStart => 'Начните с первой записи';

  @override
  String get addYourFirstExpenseOrIncomeTo =>
      'Добавьте расход или доход, чтобы увидеть картину финансов';

  @override
  String get addTransaction => 'Добавить операцию';

  @override
  String get addExpense => 'Добавить расход';

  @override
  String get history => 'История';

  @override
  String get searchNotes => 'Поиск по комментарию';

  @override
  String get all => 'Все';

  @override
  String get allCategories => 'Все категории';

  @override
  String get applyFilters => 'Применить';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано $count категории',
      many: 'Выбрано $count категорий',
      few: 'Выбрано $count категории',
      one: 'Выбрана $count категория',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => 'Сбросить категории';

  @override
  String get nothingHereYet => 'Операций пока нет';

  @override
  String get tryAnotherPeriodOrFilterOrAdd =>
      'Выберите другой период, измените фильтры или добавьте операцию';

  @override
  String get month => 'Месяц';

  @override
  String get year => 'Год';

  @override
  String get previousPeriod => 'Предыдущий период';

  @override
  String get chooseAYear => 'Выберите год';

  @override
  String get nextPeriod => 'Следующий период';

  @override
  String get currentPeriod => 'Текущий период';

  @override
  String get remainingThisPeriod => 'Остаток за период';

  @override
  String get whereItAllGoes => 'На что уходят деньги';

  @override
  String get totalSpent => 'ВСЕГО РАСХОДОВ';

  @override
  String categories2(String value1) {
    return 'Категорий: $value1';
  }

  @override
  String get yourFirstExpenseWillBringThisChart =>
      'Добавьте первый расход — и диаграмма оживёт';

  @override
  String get newTransaction => 'Новая операция';

  @override
  String get editTransaction => 'Изменить операцию';

  @override
  String get amount => 'Сумма';

  @override
  String get category2 => 'КАТЕГОРИЯ';

  @override
  String get date => 'Дата';

  @override
  String get noteOptional => 'Комментарий (необязательно)';

  @override
  String get saveTransaction => 'Сохранить операцию';

  @override
  String get deleteTransaction => 'Удалить операцию';

  @override
  String get deleteAction => 'Удалить';

  @override
  String get deleteTransactionConfirmation =>
      'Удалить эту операцию из истории?';

  @override
  String get chooseACategory => 'Выберите категорию';

  @override
  String get transactionDeleted => 'Операция удалена';

  @override
  String get undo => 'Отменить';

  @override
  String get close => 'Закрыть';

  @override
  String get makeSpaceForEveryPartOfYour =>
      'Свои категории для всего, что важно';

  @override
  String get seeHowYourHabitsChangeOverTime =>
      'Следите за тем, как меняются ваши привычки';

  @override
  String get giveEveryCategoryALittleDirection =>
      'Планируйте расходы по категориям';

  @override
  String get moreClarityMorePossibilities =>
      'Больше ясности. Больше возможностей';

  @override
  String get unlimitedCustomCategories => 'Свои категории без ограничений';

  @override
  String get periodComparisonsYearlyTrends =>
      'Сравнение периодов и динамика за год';

  @override
  String get monthlyCategoryBudgets => 'Месячные бюджеты по категориям';

  @override
  String get yearly => 'Годовой';

  @override
  String get monthly => 'Месячный';

  @override
  String get demo => 'Демо';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      'ДЕМОРЕЖИМ · Без списаний\nПокупки в магазинах не подключены. Цены появятся после настройки магазинов';

  @override
  String get demoOnlyNoPaymentWasMadeAnd =>
      'Это демонстрация. Оплаты и активации подписки не было';

  @override
  String get previewSubscription => 'Посмотреть сценарий подписки';

  @override
  String get demoModeStoreRestorationIsNotConnected =>
      'Деморежим: восстановление покупок ещё не подключено';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      'Без пробного периода. Управление реальной подпиской появится после подключения магазинов';

  @override
  String get aLittleClarityALotMorePeace => 'Больше ясности\nМеньше забот';

  @override
  String get trackAPurchaseInSecondsSeeWhere =>
      'Записывайте покупки за секунды и следите за расходами. Ваши данные остаются на устройстве';

  @override
  String get yourCurrency => 'Валюта учёта';

  @override
  String get tapEnterAnAmountAndChooseA =>
      'Нажмите +, введите сумму и выберите категорию. Это всё, что нужно для первой записи';

  @override
  String get letSGetStarted => 'Начать учёт';

  @override
  String get noAccountNoAdsYoursToKeep => 'Без регистрации и рекламы';

  @override
  String get appName => 'Cashify';

  @override
  String get continueFree => 'Продолжить бесплатно';

  @override
  String get categoryRequired => 'Выберите категорию';

  @override
  String get errorAmount => 'Введите сумму';

  @override
  String get errorPrecision =>
      'Слишком много знаков после запятой для этой валюты';

  @override
  String get errorRate =>
      'Введите положительный курс (до 12 знаков после запятой)';

  @override
  String get errorBackup =>
      'Резервная копия повреждена или имеет неподдерживаемый формат';

  @override
  String get errorStaleConversion =>
      'Данные изменились. Выполните предварительный расчёт заново';

  @override
  String get errorConversion =>
      'Проверьте данные. После пересчёта суммы должны быть больше нуля и в допустимом диапазоне';

  @override
  String get errorGeneric =>
      'Не удалось выполнить действие. Сохранённые данные не потеряны. Попробуйте ещё раз';

  @override
  String get errorUndo =>
      'После смены валюты отмена недоступна. При необходимости восстановите копию';

  @override
  String get uiKit => 'UI kit';

  @override
  String get uiKitDescription => 'Общие компоненты и токены оформления';

  @override
  String get primaryAction => 'Основное действие';

  @override
  String get secondaryAction => 'Второстепенное действие';

  @override
  String get inputExample => 'Пример поля ввода';

  @override
  String get loadingData => 'Открываем ваши финансы…';

  @override
  String get noActiveCategories =>
      'Верните категорию в настройках, чтобы добавить операцию';

  @override
  String iconColor(int number) {
    return 'Цвет $number';
  }

  @override
  String get demoPurchaseResult =>
      'Это демонстрация. Оплаты и активации подписки не было';

  @override
  String get demoRestoreResult =>
      'Деморежим: восстановление покупок ещё не подключено';

  @override
  String get backupSavedResult => 'Резервная копия сохранена';

  @override
  String get backupCancelledResult => 'Сохранение отменено';

  @override
  String get backupRestoredResult => 'Данные восстановлены';

  @override
  String get conversionSavedResult => 'Валюта пересчитана. Копия сохранена';

  @override
  String get conversionCancelledResult =>
      'Сохранение копии отменено. Данные не изменены';

  @override
  String get copiedBudgetsResult =>
      'Предыдущий месяц скопирован. Существующие лимиты сохранены';

  @override
  String get categoryExpenseGroceries => 'Продукты';

  @override
  String get categoryExpenseCafe => 'Кафе и рестораны';

  @override
  String get categoryExpenseTransport => 'Транспорт';

  @override
  String get categoryExpenseHome => 'Жильё и счета';

  @override
  String get categoryExpenseShopping => 'Покупки';

  @override
  String get categoryExpenseHealth => 'Здоровье';

  @override
  String get categoryExpenseFun => 'Развлечения';

  @override
  String get categoryExpenseEducation => 'Образование';

  @override
  String get categoryExpenseTravel => 'Путешествия';

  @override
  String get categoryExpenseOther => 'Другое';

  @override
  String get categoryIncomeSalary => 'Зарплата';

  @override
  String get categoryIncomeFreelance => 'Подработка';

  @override
  String get categoryIncomeGift => 'Подарки';

  @override
  String get categoryIncomeInvestments => 'Инвестиции';

  @override
  String get categoryIncomeOther => 'Другие доходы';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count категории',
      many: '$count категорий',
      few: '$count категории',
      one: '$count категория',
      zero: 'Нет категорий',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => 'Продолжить';

  @override
  String get cashifyPremium => 'Cashify Premium';

  @override
  String get couldNotOpenYourData => 'Не удалось открыть данные';

  @override
  String get yourDatabaseHasNotBeenResetRetry =>
      'База данных не сброшена. Попробуйте открыть её снова';

  @override
  String get retry => 'Повторить';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return 'Бюджет · $category';
  }

  @override
  String get searchCategories => 'Поиск категории';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => 'Очистить поиск';

  @override
  String get noMatchingCategories => 'Категории не найдены';

  @override
  String get tryAnotherCategoryQuery =>
      'Попробуйте другое название или очистите поиск';

  @override
  String get resetFilters => 'Сбросить';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count операции',
      many: '$count операций',
      few: '$count операции',
      one: '$count операция',
      zero: 'Нет операций',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode => 'Тестовый режим · Без реальных списаний';

  @override
  String get subscriptionUnknown => 'Статус подписки пока недоступен';

  @override
  String get subscriptionNetwork =>
      'Не удалось связаться с сервисом подписок — проверьте подключение и повторите попытку';

  @override
  String get subscriptionConfiguration =>
      'Покупки не настроены для этой версии приложения';

  @override
  String get subscriptionUnavailable =>
      'Тарифы подписки недоступны — попробуйте позже';

  @override
  String get subscriptionNotAllowed =>
      'Магазин не смог выполнить покупку — проверьте аккаунт и настройки оплаты';

  @override
  String get subscriptionUnsupported =>
      'Подписки доступны в приложениях для iOS и Android';

  @override
  String get subscriptionBusy => 'Операция с подпиской уже выполняется';

  @override
  String get subscriptionError =>
      'Не удалось выполнить действие с подпиской — повторите попытку';

  @override
  String get subscriptionPurchased => 'Доступ к Premium активирован';

  @override
  String get subscriptionRestored => 'Доступ к Premium восстановлен';

  @override
  String get subscriptionNothingToRestore =>
      'Активная покупка Premium не найдена';

  @override
  String get subscriptionPending =>
      'Платёж ожидает подтверждения — Premium включится после подтверждения';

  @override
  String get subscriptionEntitlementMissing =>
      'Покупка завершена, но доступ к Premium не получен — попробуйте восстановить покупки';

  @override
  String get subscriptionRestoreDescription =>
      'Вернуть доступ по предыдущим покупкам';

  @override
  String get subscriptionManageDescription =>
      'Управление подпиской в Customer Center';

  @override
  String subscriptionRenewsOn(String date) {
    return 'Продление $date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return 'Доступ до $date';
  }

  @override
  String get weekly => 'На неделю';
}
