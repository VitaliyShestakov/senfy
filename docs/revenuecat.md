# RevenueCat в Cashify

В приложении подключены `purchases_flutter` и `purchases_ui_flutter` 11.0.0.
Конфигурация dev использует Test Store. Его покупки активируют тестовый Premium,
но не списывают реальные деньги. Магазинные покупки потребуют отдельной настройки
App Store Connect / Google Play Console и платформенных ключей.

## 1. Зависимости и платформы

Команда установки через Pub (уже выполнена в проекте):

```sh
flutter pub add 'purchases_flutter:^11.0.0' 'purchases_ui_flutter:^11.0.0'
```

В `pubspec.yaml` добавлены оба пакета, версии закреплены в `pubspec.lock`.
На iOS используется Swift Package Manager, минимальная версия — iOS 15.
На Android — API 24+, Kotlin 2.4 и compileSdk 36. `MainActivity` наследует
`FlutterFragmentActivity`, сохраняет `singleTop` и существующий канал экспорта
резервных копий. В основной manifest добавлен Internet.

Подписки в этой интеграции доступны только на iOS и Android. Остальные платформы
продолжают открывать финансовые данные, а действия подписки показывают сообщение
о недоступности. Не добавляйте CocoaPods параллельно существующей SPM-конфигурации.

## 2. Настройка Dashboard

Сейчас создан аккаунт и получен ключ; следующие действия нужно выполнить вручную
в том же проекте RevenueCat, которому принадлежит ключ приложения.

1. Откройте **Apps & providers → Test Store** и проверьте ключ.
2. В **Product catalog → Entitlements** создайте entitlement с точным identifier:
   `create_an_app_called_cashify_premium`.
3. В **Products** создайте три продукта типа **Auto-renewing subscription**,
   выбрав магазин **Test Store**. Названия, идентификаторы и периоды:

   | Название | Product ID | Период | Стандартный package |
   |---|---|---|---|
   | Annual | `yearly` | 1 год | `$rc_annual` |
   | 1 Month | `monthly` | 1 месяц | `$rc_monthly` |
   | 1 Week | `weekly` | 1 неделя | `$rc_weekly` |

4. Цены задайте в Dashboard. Цены и длительность Test Store продуктов задаются
   при создании; для изменения создайте новый продукт и замените привязку package.
   Не добавляйте пробный период, если он не настроен у продукта.
5. Свяжите **каждый** продукт с entitlement
   `create_an_app_called_cashify_premium`.
6. В **Offerings** создайте offering `default`, добавьте три стандартных package
   из таблицы и привяжите к каждому соответствующий Test Store продукт.
   Назначьте offering текущим (**Current**).
7. В **Paywalls** создайте paywall для этого offering, добавьте все три package,
   выберите годовой первоначально, настройте переводы на поддерживаемые языки Cashify и опубликуйте изменения.
   В удалённом описании преимуществ также укажите отсутствие рекламы во всём
   приложении и неограниченное создание своих категорий при активном Premium.
   В локальных экранах Cashify оба пункта уже добавлены; содержимое paywall
   в Dashboard редактируется отдельно вручную.
   Настройте оформление светлой/тёмной тем и доступность текста в редакторе.
   Дизайн и цены RevenueCat UI берёт из Dashboard; локальные фиктивные цены
   приложение не подставляет.
8. Скройте внутреннюю кнопку закрытия в редакторе paywall: оболочка Cashify всегда
   показывает «Продолжить бесплатно» и крестик. В V2 `displayCloseButton: false`
   не управляет кнопкой закрытия, настроенной в Dashboard.
9. Customer Center в Cashify отключён. Поддержка открывает форму сообщения с сохранением в Firestore,
   восстановление работает через SDK, сведения о доступе показываются на локальной странице подписки.
10. В настройках Sandbox Testing Access разрешите тестовым пользователям получать
    entitlement. Для просмотра покупок в Dashboard включите Sandbox data.

Приложение загружает `offerings.current`, поэтому имя `default` не зашито в код.
Привязка тарифов определяется `PackageType.annual/monthly/weekly`, а не названием
продукта. Не используйте custom package вместо соответствующего стандартного.

## 3. Конфигурация приложения

`AppBuildConfiguration.fromEnvironment()` читает параметры один раз на запуске.
Composition root передаёт `configuration.revenueCat` в репозиторий через
`AppDependencies.fromConfiguration(configuration)`. Рабочие ключи хранятся только
в игнорируемых `config/dev.env` и `config/prod.env`, без ключа по умолчанию в Dart.
Подробная настройка — [конфигурации dev/prod](../config/README.md).

Доступные параметры Dart defines:

| Параметр | Значение по умолчанию |
|---|---|
| `APP_ENVIRONMENT` | `dev` в debug, `prod` в profile/release |
| `REVENUECAT_ENVIRONMENT` | `testStore` только в dev/debug, иначе `store` |
| `REVENUECAT_TEST_API_KEY` | пусто; задан в локальном `config/dev.env` |
| `REVENUECAT_IOS_API_KEY` | пусто до настройки App Store |
| `REVENUECAT_ANDROID_API_KEY` | пусто до настройки Google Play |

Для ручного запуска из VS Code выберите `Cashify Dev`. Если запускаете сами из
терминала:

```sh
flutter run --debug --dart-define-from-file=config/dev.env
```

Для магазинов заполните `config/prod.env` (ключи — public SDK keys из
Apps & providers, не secret API keys):

```dotenv
APP_ENVIRONMENT=prod
LOG_LEVEL=warning
LOG_TO_CONSOLE=true
REVENUECAT_ENVIRONMENT=store
REVENUECAT_TEST_API_KEY=
REVENUECAT_IOS_API_KEY=appl_YOUR_PUBLIC_SDK_KEY
REVENUECAT_ANDROID_API_KEY=goog_YOUR_PUBLIC_SDK_KEY
```

Передавайте `--dart-define-from-file=config/prod.env` при release-сборке.
Prod блокирует Test Store даже в debug. Debug-логи SDK RevenueCat включены только
в dev/debug.

Для TestFlight и тестовых треков Google Play нужны платформенные ключи и sandbox
соответствующего магазина: эти приложения собираются в release. Test Store ключ
в profile/release отвергается **до** настройки SDK, поскольку нативный SDK иначе
намеренно завершает приложение. Без подходящего магазинного ключа приложение
открывается, но покупки показывают ошибку конфигурации.

Инициализация SDK фоновая и однократная для экземпляра репозитория. Она не входит
в подготовку финансовой базы и не удерживает splash. App User ID создаёт и хранит
SDK RevenueCat; в Cashify сейчас нет авторизации. Не вызывайте `logOut()` на запуске
и не создавайте новый случайный App User ID при каждом открытии приложения.

## 4. Реализация и примеры

Полный рабочий код находится в:

- `lib/features/subscription/data/revenue_cat_subscription_repository.dart` —
  конфигурация, customer info listener, offering, purchase и restore
- `lib/features/subscription/presentation/platform/revenue_cat_subscription_ui.dart` —
  нативный paywall
- `lib/features/subscription/presentation/bloc/subscription_bloc.dart` —
  события, состояние и обработка пользовательских действий

Domain содержит только Dart-модели. В Bloc передаются `SubscriptionDetails`,
`SubscriptionOffering`, `SubscriptionPlan` и `SubscriptionActionResult`, а не
`CustomerInfo`/`Package`. Зависимости собираются в
`AppDependencies.fromConfiguration(configuration)`.

Следующие функции — законченные примеры низкоуровневых SDK-вызовов. В Cashify
они уже реализованы адаптерами; не запускайте вторую инициализацию рядом с ними.

### Customer info и entitlement

```dart
import 'package:purchases_flutter/purchases_flutter.dart';

const premiumEntitlement = 'create_an_app_called_cashify_premium';

Future<bool> hasPremiumAccess() async {
  final info = await Purchases.getCustomerInfo();
  return info.entitlements.active.containsKey(premiumEntitlement);
}

typedef PremiumUpdate = void Function(bool active, bool willRenew);

class PremiumObserver {
  PremiumObserver(this.onUpdate);

  final PremiumUpdate onUpdate;

  void attach() {
    Purchases.addCustomerInfoUpdateListener(_updated);
  }

  void _updated(CustomerInfo info) {
    final entitlement = info.entitlements.all[premiumEntitlement];
    onUpdate(entitlement?.isActive == true, entitlement?.willRenew ?? false);
  }

  void detach() {
    Purchases.removeCustomerInfoUpdateListener(_updated);
  }
}
```

Репозиторий вызывает `getCustomerInfo()` при запуске, возвращении приложения
и открытии Premium. SDK возвращает кеш и обновляет его по своим правилам.
Ошибка запроса не записывает Free поверх последнего подтверждённого статуса.
Более старые ответы не заменяют более свежий customer info.

### Покупка и восстановление через domain-контракт Cashify

```dart
import 'package:cashify/core/failures.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';

Future<SubscriptionActionResult> buyAnnual(
  SubscriptionRepository repository,
) async {
  await repository.initialize();
  await repository.loadOffering();
  return repository.purchase(.annual);
}

Future<SubscriptionActionResult> restoreAccess(
  SubscriptionRepository repository,
) => repository.restore();

Future<SubscriptionActionResult?> buyWithErrorHandling(
  SubscriptionRepository repository,
  void Function(DomainFailure failure) onFailure,
) async {
  try {
    return await buyAnnual(repository);
  } on DomainFailure catch (failure) {
    onFailure(failure);
    return null;
  }
}
```

Внутри адаптера современный вызов покупки:

```dart
import 'package:purchases_flutter/purchases_flutter.dart';

Future<CustomerInfo> purchasePackage(Package package) async {
  final result = await Purchases.purchase(PurchaseParams.package(package));
  return result.customerInfo;
}

Future<CustomerInfo> restoreCustomerInfo() => Purchases.restorePurchases();
```

Адаптер преобразует `PlatformException` в `DomainFailure` и типизированные исходы.
`cancelled` не показывает ошибку, `pending` не активирует Premium. Даже завершённая
транзакция не даёт доступ, если entitlement отсутствует. Восстановление вызывается
только пользователем; отсутствие активного entitlement после restore отображается
отдельным сообщением. Повторные нажатия блокируются Bloc, репозиторием и нативным UI.

### Показ paywall из интерфейса Cashify

```dart
import 'package:cashify/features/subscription/presentation/paywall_screen.dart';
import 'package:flutter/widgets.dart';

Future<void> openPremium(BuildContext context) => showPremium(context);
```

`PaywallScreen` загружает offering и встраивает `PaywallView`. Перед показом
paywall язык SDK устанавливается через
`Purchases.overridePreferredUILocale()` из выбранного языка Cashify. Его purchase/restore
callbacks передают customer info адаптеру, а результат и ошибку — событиям Bloc.
Оболочка закрывает предложение после подтверждения активного entitlement.
При отсутствии сети или offering есть повторная попытка и восстановление.
Кнопки бесплатного продолжения доступны сразу, в том числе во время загрузки.
Закрытие экрана не отменяет незавершённую магазинную транзакцию; listener customer
info остаётся активен на уровне приложения.

Стартовое предложение появляется не более одного раза. Если статус ещё unknown,
приложение открывает данные без ожидания и не показывает paywall позднее в текущем
запуске. Параметр однократного показа остаётся локальной настройкой устройства.

### Подписка и поддержка в настройках

В debug-сборке среды `dev` в начале настроек доступен временный переключатель
«Тестирование Premium». Он принудительно выбирает Premium или бесплатный доступ
для UI, ограничений категорий, бюджетов, сравнений и показа рекламы. Переключение
не вызывает покупку или восстановление и не меняет entitlement в RevenueCat.
Фоновые обновления SDK не сбрасывают выбранный режим. Подмена хранится только
в памяти, не попадает в SQLite и резервные копии; перезапуск возвращает статус
RevenueCat. В prod, profile и release контроллер и переключатель не создаются.
Цены и магазинный paywall по-прежнему загружаются через SDK; имитации покупок нет.

В главных настройках отдельный пункт «Подписка» открывает полноценную страницу
с тарифом, восстановлением покупок и переходом Free → Premium. Строка текущего
тарифа информационная. Баннер в главных настройках показывается для
Free/expired/unknown и исчезает после получения активного entitlement.
Неизвестный статус не считается бесплатным тарифом: карточка остаётся точкой
входа в предложение, а доступ к Premium определяется подтверждённым статусом.
При активном доступе отображается период, если SKU распознан по package offering
или известным Test Store ID `yearly` / `monthly` / `weekly`; неизвестный период
не подменяется вымышленным. Customer Center удалён из интерфейса, событий Bloc
и контракта UI. Все точки входа в сведения об активном Premium ведут на общую страницу подписки
с минимальной ссылкой отмены реальной подписки; старый bottom sheet удалён.

Отдельная кнопка поддержки открывает форму с email для ответа и текстом.
Обращения сохраняются напрямую в Firestore раз в 10 минут, без почтовой отправки
и функций. Инструкция: [поддержка](support.md).
Подробности: [настройки перед релизом](release-subscriptions-privacy.md).

## 5. Ручная проверка

Автоматическая проверка проекта — только `flutter analyze`. Ни тесты, ни сборки,
ни приложения при интеграции не запускаются агентом. Все проверки ниже — вручную.

1. Настроить Dashboard и открыть приложение в debug: видна отметка тестового
   режима, доступны годовой, месячный и недельный тарифы с ценами Dashboard.
2. Test Store Success для каждого тарифа: entitlement активен, Premium открывается
   без перезапуска, paywall закрывается. Покупки видны как sandbox в Dashboard.
3. Fail и Cancel: ошибка локализована, отмена без сообщения об ошибке; Premium
   не активируется, повторная попытка доступна.
4. Pending проверять там, где выбранная среда позволяет его воспроизвести
   (например, sandbox Google Play): доступ не выдаётся до подтверждения.
5. Restore с действующей покупкой и без неё; затем перезапуск и восстановление
   на другой установке с тем же магазинным аккаунтом при проверке store sandbox.
6. Открыть Premium с прогретым кешем без сети: подтверждённый SDK доступ остаётся.
   На чистой установке без сети статус unknown, финансовые данные доступны.
7. Отменить продление: доступ действует до окончания entitlement. Проверить
   истечение/отзыв с обновлением customer info и возвращением в приложение.
8. Закрыть стартовый paywall сразу кнопкой и Android Back, перезапустить:
   повторного автоматического показа нет. Проверить медленную/недоступную сеть
   без задержки открытия базы и без позднего появления предложения.
9. Закрыть paywall во время покупки и вернуться: нет зависшего состояния занятости,
   подтверждённая магазином покупка обновляет Premium через listener.
10. Карточка подписки: тариф, восстановление, улучшение и сведения об активном доступе;
    отдельно проверить отсутствие конфигурации/доступного тарифа RevenueCat.
11. Проверить выбранные языки Cashify, крупный текст, светлую/тёмную темы, сохранение черновика формы
    при открытии Premium и экспорт резервной копии на Android.
12. Будущая release-конфигурация без ключа или с `test_` не вызывает SDK с таким
    ключом: приложение работает, покупка сообщает об ошибке конфигурации.

## 6. Переход к реальным магазинам

Отдельный этап: зарегистрировать приложения и продукты в App Store Connect и
Google Play Console, настроить credentials и уведомления магазинов в RevenueCat,
добавить платформенные продукты к тем же стандартным package и entitlement.
Для iOS включить In-App Purchase capability. Настроить production идентификаторы,
подпись, Privacy Policy и Terms of Use, затем проверить sandbox магазинов.

Текущая интеграция не меняет SQLite, формат финансовых копий версии 1, application /
bundle IDs и подпись. Premium, App User ID и предпочтения стартового paywall
не входят в финансовую резервную копию. Без пользовательской авторизации перенос
доступа между iOS и Android не предполагается: для него потребуется отдельная
идентификация пользователя.

Официальные источники:

- [Flutter installation](https://www.revenuecat.com/docs/getting-started/installation/flutter)
- [SDK 11 migration](https://github.com/RevenueCat/purchases-flutter/blob/main/migrations/v11-MIGRATION.md)
- [Test Store](https://www.revenuecat.com/docs/test-and-launch/sandbox/test-store)
- [Customer info](https://www.revenuecat.com/docs/customers/customer-info)
- [Paywalls](https://www.revenuecat.com/docs/tools/paywalls)
- [Customer Center](https://www.revenuecat.com/docs/tools/customer-center/customer-center-flutter)
