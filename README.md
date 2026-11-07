# Senfy

Локальный трекер доходов и расходов на Flutter для iOS и Android
Бренд — Senfy, Dart-пакет — `senfy`, bundle/application ID — `com.company.senfy`

Работает без регистрации и подключения банка. Поддерживает категории, поиск,
диаграммы, месячные бюджеты, сравнение периодов и финансовые резервные копии,
51 валюту учёта, 33 языка и светлую/тёмную темы

## Структура

- `lib/app` — зависимости и старт приложения
- `lib/features` — функции с domain, data и presentation
- `lib/shared` — UI kit, тема и общие компоненты
- `lib/l10n` — ARB и генерируемые локализации
- `config` — шаблоны dev/prod-параметров

Правила разработки — в [AGENTS.md](AGENTS.md)
Подготовка к релизу — в [RELEASE_CHECKLIST.md](RELEASE_CHECKLIST.md)
ASO для 33 языков — [App Store](store/app_store/index.html) и
[Google Play](store/google_play/index.html). Метаданные загружаются в консоли
магазинов отдельно от билда
Для каждой локализации App Store есть основное и два запасных названия,
каждое ровно на 30 символов. Доступность проверяется при сохранении в App Store Connect
Графика магазинов — [утверждённый макет RU/EN](store/graphics/index.html):
панорамы, четыре PNG для каждого магазина и архивы для загрузки
Телефоны и заголовки центрированы в карточках, заголовки набраны Manrope без теней
Повторный экспорт: `sh tool/export_store_artwork.sh`

## Конфигурация

Скопируйте `config/dev.env.example` и `config/prod.env.example` в
`config/dev.env` и `config/prod.env`. Локальные env-файлы исключены из Git
На iOS и Android выбирайте `--flavor=dev` вместе с
`--dart-define-from-file=config/dev.env` или `--flavor=prod` вместе с
`--dart-define-from-file=config/prod.env`. В VS Code обе конфигурации Senfy
уже передают соответствующий flavor и env-файл
Используйте только клиентские параметры и публичные SDK-ключи

- `APP_ENVIRONMENT=dev` использует RevenueCat Test Store
  и `REVENUECAT_TEST_API_KEY`. Это тестовые покупки без реальных списаний
- `APP_ENVIRONMENT=prod` использует покупки магазинов и платформенные
  `REVENUECAT_IOS_API_KEY` / `REVENUECAT_ANDROID_API_KEY`
- `PRIVACY_POLICY_URL` и `TERMS_OF_USE_URL` переопределяют ссылки на документы;
  пустые значения используют ссылки Senfy на Google Sites
- `FIREBASE_ANALYTICS_ENABLED` и `FIREBASE_CRASHLYTICS_ENABLED` управляют
  телеметрией, `ADMOB_ENABLED` — рекламой
- `FIREBASE_APP_CHECK_ENABLED` пока выключен. При выключенном клиентском
  флаге Enforce в Firebase Console также должен быть выключен

Поведение определяется `APP_ENVIRONMENT`, независимо от Flutter debug/profile/release:

| Настройка | dev | prod |
| --- | --- | --- |
| Premium | Test Store и ручной preview | Покупки магазина; выданный доступ для проверки Android |
| AdMob | Тестовая реклама | Рабочие рекламные блоки |
| App Check, если включён | Debug-провайдеры | Play Integrity / App Attest с DeviceCheck fallback |
| Диагностика по умолчанию | Debug-логи, вывод в консоль и подробные ошибки Flutter | Warning-логи, без вывода в консоль |
| Каталог UI kit | Разрешён | Скрыт |
| Символы Crashlytics iOS | Загрузка пропускается | Загружаются при наличии dSYM на устройстве |

`LOG_LEVEL` и `LOG_TO_CONSOLE` явно переопределяют настройки логирования
Проверки корректности UI выполняются одинаково во всех окружениях

Нативные Firebase-конфигурации для проекта `senfy-4fbb4` не входят в Git:
`android/app/google-services.json` и `ios/Runner/GoogleService-Info.plist`
Восстановите их из Firebase Console после клонирования

Premium использует entitlement `senfy_premium`. Такой же идентификатор
нужно настроить в RevenueCat и связать с продуктами текущего offering
Цены и paywall загружаются из RevenueCat. Premium открывает бюджеты,
расширенные сравнения, неограниченные свои категории и отключает рекламу
Реальные платежи требуют настройки продуктов App Store / Google Play
Продукт App Store `senfy_weekly_premium` определяется как недельный тариф
даже до загрузки offering

Доступ проверяющего включается на Android в `APP_ENVIRONMENT=prod`, если
в `config/prod.env` задан `REVENUECAT_REVIEW_APP_USER_ID` — случайный UUID v4,
одновременно служащий общим кодом пользователя RevenueCat
В шаблонах значение пустое; после клонирования задайте свой UUID

Один раз введите код в «Настройки → Подписка → Код доступа» и нажмите
«Активировать», чтобы создать профиль. Пока Premium не выдан, активация
отклоняется с возвратом к прежнему профилю. В RevenueCat найдите UUID через
**Customers → Entitlements → Grant → senfy_premium → Lifetime**, затем
повторите активацию в приложении

Подключение сохраняется только после подтверждения активного entitlement
Ошибка откатывает профиль, прерванный откат повторяется перед следующей
операцией или при запуске. Выданный доступ не оформляет подписку и не списывает
деньги. Покупки и восстановление в этом профиле недоступны;
«Отключить доступ» возвращает предыдущего пользователя
Служебные настройки не входят в финансовые резервные копии, код не логируется

В Play Console укажите наличие закрытых разделов, оставьте логин и пароль
пустыми и добавьте инструкцию, подставив действующий код:

> No registration or sign-in is required. Open Settings > Subscription >
> Access code, enter the provided code and tap Activate to access all Premium
> features for free without making a purchase or starting a subscription.
> Access code: [REVENUECAT_REVIEW_APP_USER_ID]
> To return to the regular app experience, tap Disconnect access.

Это общий профиль для обладателей кода, без серверной проверки личности
Сохраняйте выданный доступ действующим для последующих проверок

Если статус подписки ещё неизвестен, главный экран открывается сразу
Поздний ответ без Premium показывает стартовый paywall один раз;
активный Premium или ошибка проверки оставляют пользователя на главном экране
Обучение начинается после решения о стартовом paywall

Тема приложения передаётся нативным экранам, включая RevenueCat paywall
Цвета и изображения для Dark mode задаются в редакторе RevenueCat отдельно
Пятисекундный отсчёт закрытия начинается при открытии экрана без ожидания
готовности SDK или события показа paywall. Круговой индикатор сменяется крестиком,
доступным даже во время загрузки; при ошибках выход доступен сразу
Повторная загрузка не перезапускает отсчёт. Закрытие доступно по таймеру
независимо от кадров анимации; обновляется только область индикатора
До получения предложения показывается загрузка, ошибка — только после сбоя

Обращения поддержки сохраняются в Firestore `supportRequests`, ограничение
отправки — в `supportSendLimits`. Нужны база `(default)`, Anonymous Auth
и правила из `firestore.rules`. Обращения читаются в Firebase Console,
автоматической отправки email нет

## Данные

База — `senfy.sqlite` в Application Support, SQLite schema version 1
Финансовые резервные копии — JSON v1. Стартовый paywall, обучение,
рекламный счётчик и доступ Premium не входят в финансовые копии

Палитра интерфейса сохранена: основной зелёный `#238D74`
Исходник знака — `assets/brand/icon.svg`, экспорт PNG — `tool/render_brand.swift`
Параметры платформенных иконок — `flutter_launcher_icons.yaml`,
заставки — `flutter_native_splash.yaml`

## Сайт

Правовые документы открываются внутри приложения во встроенном WebView:

- [Privacy Policy](https://sites.google.com/view/senfy/privacy-policy)
- [Terms of Use](https://sites.google.com/view/senfy/terms-conditions)

## Проверка

```sh
flutter analyze
```

Приложение и устройства проверяются вручную пользователем
Агент не запускает тесты, сборки, эмуляторы и симуляторы без явного запроса
Makefile содержит команды подготовки сборок для ручного использования

## Android-релиз

Flavors `dev` и `prod` объявлены в dimension `environment`
Оба используют текущий application ID `com.company.senfy`, Firebase-конфигурацию
и настройку подписи; поведение приложения выбирается через `APP_ENVIRONMENT`

Подпись настраивается в локальном `android/key.properties`: `storeFile`,
`storePassword`, `keyAlias`, `keyPassword`. Относительный `storeFile` считается
от `android/app`, например `../senfy.jks` для ключа в `android/senfy.jks`
Ключи и пароли исключены из Git

Перед сборкой заполните `config/prod.env`, включая публичный Android SDK-ключ
RevenueCat `REVENUECAT_ANDROID_API_KEY` для покупок Google Play

```sh
make android_prod
# Или отдельно
make aab_prod
make apk_prod
# Переопределить версию из pubspec.yaml
make android_prod BUILD_NAME=1.0.0 BUILD_NUMBER=2
```

`android_prod` последовательно собирает подписанные release-артефакты:

- Google Play: `build/app/outputs/bundle/prodRelease/app-prod-release.aab`
- Универсальный APK: `build/app/outputs/flutter-apk/app-prod-release.apk`

Оба используют `config/prod.env`. APK подходит для магазинов, принимающих APK;
интеграции платежей других магазинов настраиваются отдельно
Загрузка в магазины выполняется вручную

`make android_dev` собирает release APK с `config/dev.env` и релизной подписью
из `android/key.properties`: `build/app/outputs/flutter-apk/app-dev-release.apk`
RevenueCat Test Store выбирается по `APP_ENVIRONMENT=dev` независимо от режима
сборки, в prod используются покупки магазинов
Обычный `make apk_dev` использует стандартную debug-подпись

## iOS flavors

Shared-схемы Xcode `dev` и `prod` используют конфигурации
`Debug-dev` / `Profile-dev` / `Release-dev` и соответствующие `*-prod`
Bundle ID у обоих — `com.company.senfy`, используется текущая настройка подписи

```sh
make ios_dev   # Release .app, config/dev.env, RevenueCat Test Store
make ios_prod  # Release .app, config/prod.env, покупки App Store
make ipa_dev   # Release IPA с development export
make ipa_prod  # Release IPA для App Store / TestFlight
```

Makefile передаёт `--flavor=dev` / `--flavor=prod` и соответствующий env-файл
Окружение RevenueCat определяется `APP_ENVIRONMENT`, независимо от режима сборки
Для сборки из Xcode используйте соответствующую схему после подготовки
конфигурации через Makefile с тем же окружением

## Нативный splash

Внизу отображается версия без номера билда: `1.0.0 · DEV` для
`APP_ENVIRONMENT=dev`, `1.0.0` для prod. Подпись не зависит от debug/release
и поддерживает светлую и тёмную темы, цвета соответствуют `AppColors.muted*`

Версия берётся из итоговых `versionName` / `CFBundleShortVersionString`,
включая `BUILD_NAME`. Gradle генерирует PNG в `build/app/generated/splash`,
на Android 12+ подпись использует системную область branding
На iOS build script добавляет `Runner/SplashLabel.xml` к копии базового
storyboard в DerivedData и компилирует его через `ibtool` до подписания
Дополнительного Flutter-экрана или задержки запуска нет

`flutter_native_splash:create` обновляет базовый фон, логотип и storyboard
Подпись добавляется отдельно при каждой сборке; сгенерированные PNG и
скомпилированный storyboard не нужно копировать в исходники или коммитить
На Android сохраняйте `SenfyLaunchTheme` в манифесте, на iOS компиляцией
launch storyboard управляет фаза `Prepare Native Splash`
