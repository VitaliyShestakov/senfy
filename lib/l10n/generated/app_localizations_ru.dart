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
  String get moreInsightIntoYourEveryday => 'Больше контроля · Без рекламы';

  @override
  String get preferences => 'Предпочтения';

  @override
  String get language => 'Язык';

  @override
  String get appearance => 'Тема';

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
  String get backupCopyLabel => 'Резервная копия';

  @override
  String get backupRestoreLabel => 'Восстановление';

  @override
  String get backupStorageWarning =>
      'Перед удалением приложения перенесите копию в другое место';

  @override
  String get backupStorageHelpTitle => 'Где хранится копия?';

  @override
  String get backupStorageIosTitle => 'На iOS';

  @override
  String get backupStorageIphoneLocation => 'Файлы → На iPhone → Senfy';

  @override
  String get backupStorageAndroidTitle => 'На Android';

  @override
  String get backupStorageAndroidLocation =>
      'Папку выбираете при сохранении копии';

  @override
  String get backupStorageRemovalTitle => 'Не потеряйте резервную копию';

  @override
  String get backupStorageRemovalHint =>
      'На iPhone удаление Senfy удалит и резервные копии из папки приложения\n\nДо удаления откройте «Файлы» и перенесите копию в iCloud Drive или другую папку вне Senfy';

  @override
  String settingsAppVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get saveBackup => 'Сохранить копию';

  @override
  String get keepACopyOutsideTheDatabase => 'Сохраните копию отдельно от базы';

  @override
  String get restoreBackup => 'Восстановить данные';

  @override
  String get replaceDataFromASenfyFile => 'Заменить данные из файла Senfy';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      'На iPhone копии находятся в «Файлы → На iPhone → Senfy». Перед удалением приложения перенесите их в другое место. На Android место сохранения выбирается при экспорте';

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
  String get developmentAccessNotice =>
      'Доступно только в окружении DEV. Не является покупкой и не переносится в резервной копии';

  @override
  String get free => 'Бесплатный';

  @override
  String get premiumActive => 'Premium активен';

  @override
  String get premiumExpired => 'Premium истёк';

  @override
  String get madeForAMoreMindfulEverydayV1 =>
      'Для осознанного отношения к финансам';

  @override
  String get backupSaved => 'Резервная копия сохранена';

  @override
  String get savingCancelled => 'Сохранение отменено';

  @override
  String get replaceYourData => 'Заменить текущие данные?';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      'Все операции, категории, бюджеты и настройки будут заменены';

  @override
  String get backupRestoreSaveHint =>
      'Сохраните текущую копию, чтобы вернуться к ней позже';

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
  String get premiumCategoriesShortTitle => 'Категории без ограничений';

  @override
  String get analyticsPremiumTitle => 'Больше контроля';

  @override
  String get analyticsPremiumTitleAccent => 'над финансами';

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
  String get addBudgetShort => 'Добавить';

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
  String get explorePremium => 'Открыть Premium';

  @override
  String get comparedWithThePreviousPeriod => 'Сравнение периодов';

  @override
  String get byCategory => 'По категориям';

  @override
  String get analyticsNoPreviousExpenses =>
      'В предыдущем периоде расходов не было';

  @override
  String get analyticsNoPreviousIncome =>
      'В предыдущем периоде доходов не было';

  @override
  String analyticsAmountIncreased(String amount) {
    return 'На $amount больше';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return 'На $amount меньше';
  }

  @override
  String get analyticsAmountUnchanged => 'Без изменений';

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
  String get budgetActions => 'Действия с бюджетом';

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
      'Операция будет удалена из истории, а итоги за период пересчитаются';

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
  String get yourCurrency => 'Валюта учёта';

  @override
  String get letSGetStarted => 'Начать учёт';

  @override
  String get noRegistrationRequired => 'Без регистрации';

  @override
  String get appName => 'Senfy';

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
  String get errorBudgetExists =>
      'Для этой категории уже есть бюджет на выбранный месяц';

  @override
  String get errorBudgetChanged => 'Бюджет изменился — откройте его заново';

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
  String get copiedBudgetsTitle => 'Бюджеты скопированы';

  @override
  String get copiedBudgetsDescription => 'Ранее заданные лимиты сохранены';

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
  String get senfyPremium => 'Senfy Premium';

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
  String get subscriptionPurchaseThankYou =>
      'Спасибо за оформление подписки!\nЕсли у вас появятся замечания по приложению или идеи для улучшений, вы всегда можете написать в поддержку';

  @override
  String get subscriptionRestored => 'Доступ к Premium восстановлен';

  @override
  String get subscriptionNothingToRestore =>
      'Активная покупка Premium не найдена';

  @override
  String get subscriptionPending =>
      'Платёж ожидает подтверждения — после него Premium станет доступен';

  @override
  String get subscriptionEntitlementMissing =>
      'Покупка завершена, но доступ к Premium не получен — попробуйте восстановить покупки';

  @override
  String get subscriptionRestoreDescription =>
      'Вернуть доступ по предыдущим покупкам';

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
  String get historyFiltersTitle => 'Фильтры';

  @override
  String get currentLanguage => 'Текущий язык';

  @override
  String get searchLanguages => 'Поиск языка';

  @override
  String get noMatchingLanguages => 'Языки не найдены';

  @override
  String get tryAnotherLanguageQuery =>
      'Попробуйте другое название или код языка';

  @override
  String get chooseAMonth => 'Выберите месяц';

  @override
  String get pickerDone => 'Готово';

  @override
  String undoSecondsRemaining(int seconds) {
    return 'На отмену осталось $seconds с';
  }

  @override
  String get currentMonth => 'Текущий месяц';

  @override
  String get currentYear => 'Текущий год';

  @override
  String get returnToCurrentMonth => 'К текущему месяцу';

  @override
  String get returnToCurrentYear => 'К текущему году';

  @override
  String get searchCurrencies => 'Код или символ валюты';

  @override
  String get noMatchingCurrencies => 'Валюты не найдены';

  @override
  String get tryAnotherCurrencyQuery =>
      'Попробуйте другой код или символ валюты';

  @override
  String get premiumAdFreeTitle => 'Без рекламы';

  @override
  String get premiumAdFreeDescription =>
      'Premium убирает рекламу во всём приложении';

  @override
  String get addTransactionDiscoveryMessage =>
      'Покупка или доход? Запишите за пару касаний';

  @override
  String get onboardingQuickStartTitle => 'Первая операция — в 3 шага';

  @override
  String onboardingStartStep(String buttonLabel) {
    return 'Нажмите «$buttonLabel» ниже';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return 'На экране «$overviewLabel» нажмите «+» внизу по центру';
  }

  @override
  String get onboardingSaveStep =>
      'Введите сумму, выберите категорию и сохраните операцию';

  @override
  String get discoveryOverviewMessage =>
      'Сколько осталось и куда уходят деньги — всё здесь';

  @override
  String get discoveryHistoryMessage =>
      'Любая операция под рукой — с поиском и фильтрами';

  @override
  String get discoveryAnalyticsMessage =>
      'Следите за тратами и планируйте бюджет с Premium';

  @override
  String get discoverySettingsMessage =>
      'Настройте Senfy под себя и сохраните резервную копию';

  @override
  String get discoveryNext => 'Далее';

  @override
  String get discoveryBack => 'Назад';

  @override
  String get discoverySkip => 'Пропустить';

  @override
  String get discoveryDone => 'Готово';

  @override
  String discoveryStepProgress(int current, int total) {
    return '$current из $total';
  }

  @override
  String categoryFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count категории',
      many: '$count категорий',
      few: '$count категории',
      one: '$count категория',
    );
    return '$_temp0';
  }

  @override
  String get categoryArchiveTitle => 'Архив категорий';

  @override
  String categoryArchiveCount(int count) {
    return 'Архив ($count)';
  }

  @override
  String get categoryArchiveDescription =>
      'Эти категории скрыты при добавлении операций, но остаются в истории и отчётах';

  @override
  String get categoryArchiveEmpty => 'В архиве пока пусто';

  @override
  String get categoryArchiveEmptyDescription =>
      'Здесь появятся категории этого типа, которые вы отправите в архив';

  @override
  String get categoryListEmptyDescription =>
      'Добавьте категорию кнопкой «+» или верните её из архива';

  @override
  String get categoryArchivedResult => 'Категория перемещена в архив';

  @override
  String get categoryRestoredResult => 'Категория возвращена в список';

  @override
  String get premiumUnlimitedCategoriesTitle =>
      'Свои категории без ограничений';

  @override
  String get premiumUnlimitedCategoriesDescription =>
      'Создавайте сколько угодно категорий для расходов и доходов';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'До $limit персональных категорий',
      one: 'До $limit персональной категории',
    );
    return '$_temp0';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return 'Использовано: $used из $limit';
  }

  @override
  String get customCategoryLimitDescription =>
      'Лимит базовой версии общий для расходов и доходов; архив не учитывается';

  @override
  String get expenseAdded => 'Расход добавлен';

  @override
  String get incomeAdded => 'Доход добавлен';

  @override
  String get keepTransaction => 'Оставить';

  @override
  String get categoryAdded => 'Категория добавлена';

  @override
  String get transactionUpdated => 'Операция изменена';

  @override
  String get transactionNoteLabel => 'Комментарий';

  @override
  String get optionalFieldHint => 'Необязательно';

  @override
  String get deleteAmountDigit => 'Удалить символ';

  @override
  String get clearAmount => 'Удерживайте, чтобы очистить сумму';

  @override
  String transactionDateToday(String date) {
    return 'Сегодня, $date';
  }

  @override
  String get noAvailableCategories => 'Нет доступных категорий';

  @override
  String get manageCategoriesHint =>
      'Добавьте категорию или верните её из архива в настройках';

  @override
  String get saveNote => 'Сохранить комментарий';

  @override
  String get welcomeHeadline => 'Знайте, куда\nуходят деньги';

  @override
  String get welcomeDescription => 'Доходы, расходы и остаток — в одном месте';

  @override
  String get welcomePrivacy => 'Записи хранятся на устройстве';

  @override
  String get addTransactionNote => 'Добавить заметку';

  @override
  String get transactionActions => 'Действия с операцией';

  @override
  String get adsPrivacySubtitle => 'Конфиденциальность';

  @override
  String get adsPrivacyTitle => 'Настройки рекламы';

  @override
  String get adsPrivacyUnavailable =>
      'Не удалось открыть настройки рекламы. Попробуйте позже';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get termsOfUse => 'Условия использования';

  @override
  String get legalSectionTitle => 'Правовая информация';

  @override
  String get legalDocumentPendingTitle => 'Документ готовится';

  @override
  String get legalDocumentPendingBody =>
      'Публичная версия появится здесь перед релизом. Сейчас это заглушка для проверки интерфейса';

  @override
  String get subscriptionBillingDisclosure =>
      'Подписка продлевается автоматически до отмены в настройках магазина. Удаление приложения не отменяет подписку';

  @override
  String get adsSectionTitle => 'Реклама';

  @override
  String get adsPrivacyNotRequired =>
      'Сейчас Google не требует форму настроек конфиденциальности для этого устройства';

  @override
  String get externalLinkUnavailable =>
      'Не удалось открыть ссылку. Попробуйте позже';

  @override
  String get currentSubscriptionPlan => 'Текущий тариф';

  @override
  String get upgradeToPremium => 'Перейти на Premium';

  @override
  String get contactSupport => 'Написать в поддержку';

  @override
  String get cancelSubscription => 'Отменить подписку';

  @override
  String get aboutApp => 'О приложении';

  @override
  String get additionalSettings => 'Дополнительно';

  @override
  String get supportMessageIntro =>
      'Расскажите, что случилось или что можно улучшить';

  @override
  String get supportMessageHint => 'Ваше сообщение';

  @override
  String get supportReplyHint =>
      'Используем email, чтобы ответить на обращение';

  @override
  String get supportMessageSend => 'Отправить';

  @override
  String get supportMessageSending => 'Отправляем…';

  @override
  String get supportMessageAccepted => 'Обращение отправлено';

  @override
  String get supportMessageInvalid => 'Введите сообщение до 2000 символов';

  @override
  String get supportConnectionFailed => 'Не удалось подключиться';

  @override
  String get supportConnectionHint => 'Проверьте подключение к интернету';

  @override
  String get supportConnectionRetry => 'Попробовать снова';

  @override
  String get supportConnectionChecking => 'Подключаемся…';

  @override
  String get supportMessageNetwork =>
      'Не удалось подтвердить отправку. Текст сохранён — попробуйте ещё раз';

  @override
  String get supportMessageRateLimited =>
      'Слишком много запросов. Попробуйте немного позже';

  @override
  String get supportMessageUnavailable =>
      'Поддержка пока недоступна. Текст сохранён — попробуйте позже';

  @override
  String get supportEmailLabel => 'Email для ответа';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => 'Укажите корректный email';

  @override
  String get supportCooldownHint => 'Отправить обращение можно раз в 10 минут';

  @override
  String supportCooldownUntil(String time) {
    return 'Следующее обращение можно отправить в $time';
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
  String get reviewAccessCode => 'Код доступа';

  @override
  String get reviewAccessActivate => 'Активировать';

  @override
  String get reviewAccessCheck => 'Проверить доступ';

  @override
  String get reviewAccessDisconnect => 'Отключить доступ';

  @override
  String get reviewAccessMissing =>
      'Доступ к Premium ещё не выдан — проверьте позже';

  @override
  String get reviewAccessGranted => 'Доступ к Premium активирован';

  @override
  String get reviewAccessDisconnected => 'Доступ отключён';

  @override
  String get reviewAccessInvalidCode => 'Введите действующий код доступа';

  @override
  String get reviewAccessUnavailable => 'Коды доступа сейчас недоступны';

  @override
  String get reviewAccessAlreadyPremium =>
      'Premium уже активен — код доступа не нужен';

  @override
  String get companionHome => 'Дом';

  @override
  String get companionIntroTitle => 'Маленький друг для ваших финансов';

  @override
  String get companionIntroDescription =>
      'Ведите учёт, развивайте полезные привычки и обустраивайте уютный дом для питомца';

  @override
  String get companionProfile => 'Знакомство с питомцем';

  @override
  String get companionNameHint => 'Введите имя от 1 до 24 символов';

  @override
  String get companionPet => 'Погладить питомца';

  @override
  String get companionRoom => 'Ваша комната';

  @override
  String get companionDecorate => 'Обустройство';

  @override
  String get companionPlan => 'План расходов на месяц';

  @override
  String get companionPlanDescription =>
      'Установите общий лимит расходов на этот месяц';

  @override
  String get companionRemaining => 'Осталось по плану';

  @override
  String get companionBudgetBasis =>
      'Учтены записи по сегодняшний день · Прогноз выше 110% лимита означает ускоренный темп трат';

  @override
  String get companionTasks => 'Задания';

  @override
  String get companionDaily => 'Подвести итог дня';

  @override
  String get companionDailyDescription =>
      'Проверьте сегодняшние записи и подтвердите, что всё учтено';

  @override
  String get companionNoActivity => 'Сегодня операций не было';

  @override
  String get companionRecorded => 'Всё записано';

  @override
  String get companionWeekly => 'Разбор недели';

  @override
  String get companionWeeklyDescription =>
      'Посмотрите доходы, расходы и крупнейшую категорию трат за прошлую неделю';

  @override
  String get companionFirstPlan => 'Составить первый план';

  @override
  String get companionFirstPlanDescription =>
      'Первая установка месячного лимита даёт одну отметку заботы';

  @override
  String get companionRewardDescription =>
      'Записывай финансы, заботься о питомце и выполняй задания, чтобы получать сердечки и открывать вещи для дома';

  @override
  String get companionCompleted => 'Выполнено';

  @override
  String get companionEquip => 'Поставить в комнате';

  @override
  String get companionPreview => 'Предпросмотр';

  @override
  String get companionRemove => 'Убрать из комнаты';

  @override
  String get companionBackup => 'Копия данных питомца';

  @override
  String get companionBackupDescription =>
      'Питомец, комната, награды и общий лимит · Финансовые записи сохраняются отдельно';

  @override
  String get companionBackupConfirm =>
      'Заменить питомца, комнату, награды и общий лимит данными из копии? Финансовые записи останутся прежними';

  @override
  String get companionWeekCategory => 'Крупнейшая категория расходов';

  @override
  String get companionProgressError =>
      'Не удалось загрузить питомца · Повторите попытку или восстановите копию его данных';

  @override
  String companionCareMarks(int count) {
    return 'Отметки заботы: $count';
  }

  @override
  String companionUnlockAt(int count) {
    return 'Нужно отметок заботы: $count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Кот',
      'dog': 'Пёс',
      'other': 'Кот',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': 'Составим план и вместе найдём удобный ритм',
      'calm': 'Записанные расходы укладываются в план',
      'concerned': 'Темп трат выше плана · Давай разберёмся вместе',
      'joyful': 'Немного заботы, немного радости — здорово получилось',
      'other': 'Составим план и вместе найдём удобный ритм',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': 'Простая лежанка',
      'simpleRug': 'Простой коврик',
      'ball': 'Мячик',
      'stripedRug': 'Полосатый коврик',
      'fern': 'Папоротник',
      'wovenBed': 'Плетёная лежанка',
      'garland': 'Гирлянда',
      'plush': 'Мягкий зайчик',
      'starWallpaper': 'Звёздные обои',
      'cloudBed': 'Лежанка-облако',
      'moonLamp': 'Лунный светильник',
      'constellation': 'Созвездие',
      'bookStack': 'Стопка книг',
      'sunPillow': 'Солнечная подушка',
      'flowerVase': 'Ваза с ромашками',
      'dreamMobile': 'Мобиль со звёздами',
      'leafRug': 'Коврик-лист',
      'patchworkBed': 'Лоскутная лежанка',
      'other': 'Простая лежанка',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return 'Уровень $level';
  }

  @override
  String get companionClaimReward => 'Забрать награду';

  @override
  String get companionNextRewards => 'Следующие награды';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Мурр!',
      'dog': 'Гав! Рад тебе',
      'other': 'Мурр!',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription =>
      'Записывай финансы, заботься о питомце и выполняй задания, чтобы получать сердечки и открывать вещи для дома';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': 'Добавить расходы: $target',
      'income': 'Добавить доходы: $target',
      'recordDays': 'Дней с новыми записями: $target',
      'dailyReviews': 'Дней с проверкой финансов: $target',
      'weeklyReviews': 'Недельных обзоров: $target',
      'petDays': 'Дней с заботой о питомце: $target',
      'decorationDays': 'Дней с обустройством дома: $target',
      'backupDays': 'Дней с сохранением прогресса: $target',
      'planMonths': 'Месяцев с планом: $target',
      'other': 'Задания: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'Spine · прототип';

  @override
  String get companionSpineHint =>
      'Демо-сова Spine: проведи пальцем по сцене — она повернётся, коснись — отреагирует';

  @override
  String get companionAnimationPause => 'Приостановить анимацию';

  @override
  String get companionAnimationResume => 'Продолжить анимацию';
}
