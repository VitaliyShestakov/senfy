# Senfy

Senfy 1.0.4 — локальный трекер доходов и расходов с питомцем на Flutter для iOS и Android
Бренд — Senfy, Dart-пакет — `senfy`, bundle/application ID — `com.company.senfy`

Работает без регистрации и подключения банка. Поддерживает категории, поиск,
диаграммы, месячные бюджеты, сравнение периодов и финансовые резервные копии,
51 валюту учёта, 33 языка и светлую/тёмную темы

## Питомец и комната

Выберите кота или пса и имя. Бесплатный общий лимит месяца связывает настроение
питомца с записанными расходами по сегодняшний день. Прогноз выше 110% лимита
или превышение самого лимита вызывает обеспокоенность с предложением пересмотреть
план. Пропуски и перерасход не отнимают прогресс

Кнопка заданий находится слева сверху, значок показывает готовые награды
Девять направлений: расходы, доходы, дни с новыми записями, итоги дня,
обзоры недель, поглаживания, обустройство, сохранение прогресса и месячные планы
Есть этапы до 200 расходов и дальше; после последних целей появляются новые
Награда за каждый этап выдаётся один раз. Учитываются уникальные ID записей:
изменение или повторный импорт той же операции не добавляет прогресс
Дневные привычки учитываются один раз за календарную дату; сохранение копии
засчитывается после успешного экспорта, обустройство — после изменения комнаты

Итог дня, разбор недели, первый лимит и ежедневное поглаживание дают сердечки
Каждые 10 сердечек повышают уровень; предметы открываются от 1 до 120 сердечек
Дополнительный декор использует `senfy_premium`; после подтверждённого окончания
доступа он заменяется бесплатным. Питомец моргает, гуляет и реагирует на касание;
системное уменьшение движения отключает перемещение и прыжки

Прогресс хранится отдельно в `senfy_companion_<APP_ENVIRONMENT>.json` с атомарной
записью. В настройках доступна отдельная копия питомца `senfy-companion-*.json`:
питомец, комната, отметки и общий лимит. Финансовая база `senfy.sqlite` и формат
финансовой копии v1 сохранены; миграций нет. После смены валюты общий лимит
нужно задать заново. Оба вида копий нужно хранить за пределами папки приложения

Рисованные ассеты — `assets/companion/`, промпты — `assets/companion/artwork.json`
Реализация — ветка `feature/senfy-v2`; исходная 1.0.3 сохранена тегом
`v1.0.3-freeze`. Материалы магазинов обновлены текстами 1.0.4; прежние скриншоты
требуют замены после ручной проверки нового интерфейса

У выбранного кота есть маршрут по интерфейсу на Spine: прогулка по верхнему
краю нижней навигации → подъём по левому краю → лежанка в AppBar → спуск
Касание на 1,2 секунды приостанавливает маршрут и вызывает реакцию
Цикл длится 48 секунд, до лежанки кот добирается примерно за 20 секунд
Маршрут общий для четырёх вкладок; при уходе с экрана и в фон он замирает
При уменьшении движения, открытой клавиатуре или недостатке высоты кот отдыхает
Кот собран из отдельных частей `cat_rig_*.png`: корпус, две головы для моргания,
хвост и сегменты лап. В риге 17 костей: плечо, колено и лапа каждой конечности,
голова и хвост с двумя костями. Ходьба, лазание, укладывание, сон, пробуждение,
моргание и реакция воспроизводятся клипами Spine; поворот задаётся корневой костью
Flutter размещает сцену на маршруте; прозрачная область не перехватывает касания
Риг и атлас — `assets/companion/cat_shell.json` / `cat_shell.atlas`,
исходник генерации — `tool/generate_shell_cat_rig.py`; исходные PNG не изменяются
В главной комнате кот не дублируется; пёс продолжает жить в комнате

Прототип Spine: на главном экране рядом с обустройством доступна кнопка
«Spine · прототип». Изолированный экран с готовой совой Esoteric Software:
idle, моргание, поворот по движению пальца, реакция на касание и пауза
Runtime загружается при открытии экрана. Это пример движения, а не готовый кот
Ассеты взяты из [официального примера owl](https://github.com/EsotericSoftware/spine-runtimes/tree/4.3/examples/owl/export),
уведомление — `assets/spine_prototype/LICENSE.txt`
Для дальнейшего использования учитывайте [лицензию Spine](https://esotericsoftware.com/spine-editor-license)

Автоматическая проверка: только `flutter analyze`; приложение и устройства
проверяет пользователь

## Структура

- `lib/app` — зависимости и старт приложения
- `lib/features` — функции с domain, data и presentation
- `lib/shared` — UI kit, тема и общие компоненты
- `lib/l10n` — ARB и генерируемые локализации
- `config` — шаблоны dev/prod-параметров

Правила разработки — в [AGENTS.md](AGENTS.md)
Подготовка к релизу — в [RELEASE_CHECKLIST.md](RELEASE_CHECKLIST.md)

Материалы магазинов — [единый каталог RU/EN](store/index.html)
Откройте `store/index.html` двойным кликом: переходы к текстам и графике
App Store / Google Play, переключение локали и ссылки на готовые файлы

- `store/app_store/` — JSON текстов, каталог и локальная папка `graphics/`
- `store/google_play/` — тексты и графика только RU/EN, локальная `graphics/`
- `store/downloads/app_store/` и `store/downloads/google_play/` — готовые TXT
  и ZIP; вся папка `downloads/` исключена из Git
- `store/shared/` — общие шрифты и исходные панорамы; PNG остаются локально

Единственные источники текстов — `catalog.json` в папке каждого магазина
После правок выполните `python3 tool/store_catalog.py`: обновятся HTML и TXT
в `downloads/`. Команда сохраняет существующие PNG и ZIP, не создаёт архивов
Каталоги работают без сервера; при переносе восстановите локальные `graphics/`
и `downloads/` рядом с HTML. Кнопки импорта App Store принимают папку или ZIP
Импорт действует в текущей вкладке; для постоянного хранения распакуйте graphics

Экспорт графики на macOS: `sh tool/export_app_store_artwork.sh` — App Store,
`sh tool/export_store_artwork.sh` — Google Play. Обе команды обновляют общий каталог
Для iPad / Duo доступен `--adapted-only`. Для ZIP Google Play добавьте `--archives`
Полный резервный ZIP App Store по запросу:
`python3 tool/app_store_catalog.py --bundle`, затем `python3 tool/store_catalog.py`
Архив попадёт в `store/downloads/app_store/`; готовые ZIP Google Play — в
`store/downloads/google_play/`. Браузерный экспорт использует папку загрузок браузера

iPad и Duo — рекламные макеты; Android — адаптации с корпусами смартфона
и планшетов. Интерфейс на устройствах для этой графики не проверялся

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
Продукты App Store `senfy_weekly_premium` и Google Play `senfy_premium:weekly`
определяются как недельный тариф даже до загрузки offering. Для Google Play
учитываются Subscription ID и Base plan ID из entitlement

Для проверки Google Play используйте `[PROD] Senfy` в VS Code:
`APP_ENVIRONMENT=prod` и `REVENUECAT_ANDROID_API_KEY` с префиксом `goog_`
Закрытого или внутреннего тестового трека достаточно, рабочий выпуск не нужен
На эмуляторе нужен образ с Google Play Store и вход в Google-аккаунт
Добавьте этот аккаунт в License testing, выберите его список и сохраните,
а также вступите в тест по opt-in ссылке. License testing предоставляет
тестовые способы оплаты; участие в тестовом треке само по себе этого не делает
Для первой проверки установите приложение из тестового трека Google Play
Локальный debug-запуск также допустим для license tester при совпадении
application ID `com.company.senfy`
В RevenueCat свяжите `senfy_premium:weekly` с entitlement `senfy_premium`
и недельным package текущего offering, для которого опубликован paywall
`BILLING_UNAVAILABLE` требует проверки Play Store и аккаунта на устройстве
Разрешение `com.android.vending.BILLING` добавляется зависимостью Billing Library

В prod AdMob использует `ADMOB_ENABLED=true` и платформенные
`ADMOB_ANDROID_INTERSTITIAL_ID` / `ADMOB_IOS_INTERSTITIAL_ID`
Создание и редактирование операций используют общий рекламный счётчик
Учитывается каждое успешное сохранение, включая сохранение без изменения полей
Закрытие без сохранения, ошибки сохранения и удаление не учитываются
После каждого третьего сохранения выполняется попытка показа interstitial,
если он готов, обучение завершено и статус подписки Free/Expired
Premium, trial и доступ по коду отключают рекламу;
неизвестный статус подписки откладывает запросы
Для пользователей ЕЭЗ опубликуйте сообщение European regulations в AdMob
Privacy & messaging и подключите обе версии приложения. До разрешения UMP
реклама не запрашивается; окно согласия показывается после сохранения операции
После ошибки UMP повторная проверка возможна через минуту при следующем
возврате в приложение или сохранении операции
Для ручной диагностики временно задайте `LOG_LEVEL=debug` и
`LOG_TO_CONSOLE=true` в `config/prod.env` и запустите `[PROD] Senfy`
Логи `AdMob` показывают статус UMP, причину пропуска показа и код/domain ошибки
В AdMob также проверьте Approval status, Policy center и доступность рекламы
Для проверки интеграции используйте dev с тестовыми блоками

Локальный доступ по коду включается на Android в dev и prod через
`REVIEW_ACCESS_CODE` в соответствующем `config/dev.env` или `config/prod.env`
Для окружений используются разные случайные коды; в шаблонах значения пустые
Рабочие коды хранятся только в локальных env-файлах вне Git и попадают в сборку
через `--dart-define-from-file`. На iOS этот способ доступа не включён

«Настройки → Подписка → Код доступа → Активировать» открывает Premium локально,
без сети, запросов к RevenueCat, оформления подписки или смены пользователя SDK
Доступ сохраняется на устройстве для текущего окружения и кода, отключает
рекламу и открывает те же функции Premium. Смена кода требует новой активации
«Проверить доступ» проверяет локальную запись, «Отключить доступ» удаляет её
и возвращает обычный статус подписки. Финансовые данные не меняются;
служебная запись не входит в финансовую резервную копию, код не логируется

Покупки, восстановление, цены и paywall обычных пользователей по-прежнему
работают через RevenueCat: Test Store в dev, магазины в prod. При активном
доступе по коду покупки и восстановление недоступны до отключения доступа
Состояние RevenueCat не перезаписывает локальный Premium. Запросы обычного
режима, уже начатые до ввода кода, могут завершиться независимо от активации

В Play Console укажите наличие закрытых разделов, оставьте логин и пароль
пустыми и подставьте prod-код в дополнительные инструкции на английском:

> No sign-in is required. On first launch, choose English and a currency, then
> tap Let's get started. If a paywall appears, wait 5 seconds and tap X.
> Open Settings > Subscription > Access code, enter [REVIEW_ACCESS_CODE] and
> tap Activate. This reusable code unlocks Premium without payment or internet
> access. To review purchases, open Settings > Subscription > Disconnect access,
> then Upgrade to Premium.

Если статус подписки ещё неизвестен, главный экран открывается сразу
Поздний ответ без Premium показывает стартовый paywall один раз;
активный Premium или ошибка проверки оставляют пользователя на главном экране
Обучение начинается после решения о стартовом paywall
Стартовое чтение служебных настроек ограничено 3 секундами, проверка подписки —
10 секундами; тайм-аут пропускает стартовый paywall и не отменяет покупки
Этапы Firebase ограничены по времени, их сбои изолированы от глобального
обработчика ошибок; Crashlytics настраивается перед App Check и аналитикой
Асинхронная точка входа создаёт AppBootstrap, Flutter binding и runApp в одной
защищённой зоне; она перехватывает ошибки конструктора и запуска Dart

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

Release подключает `android/app/proguard-rules.pro`: он сохраняет вызываемые
через reflection конструкторы Room и WorkManager из зависимостей AdMob
Без этих правил R8 удаляет конструктор WorkDatabase_Impl, и AndroidX Startup
падает до запуска Flutter. Запуск prod в debug этот дефект не обнаруживает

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
