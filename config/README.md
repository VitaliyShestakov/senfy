# Конфигурации dev/prod

Рабочие файлы `dev.env` и `prod.env` читаются Flutter во время компиляции через
`--dart-define-from-file`. Приложение получает типизированный
`AppBuildConfiguration` в `main`, внутри защищённой зоны, а затем передаёт
конфигурацию RevenueCat через composition root. Зависимости для чтения env и
загрузка файлов при старте не требуются. Env-файлы не добавлены в assets.

## Первоначальная настройка

Локальные файлы уже созданы; dev содержит переданный public Test Store SDK key.
В prod магазинные ключи пока пустые. После нового клонирования:

```sh
cp config/dev.env.example config/dev.env
cp config/prod.env.example config/prod.env
```

Заполните `REVENUECAT_TEST_API_KEY` в dev ключом Test Store из RevenueCat.
В prod заполните `REVENUECAT_IOS_API_KEY` и `REVENUECAT_ANDROID_API_KEY`
соответствующими public SDK keys после настройки App Store и Google Play.
При пустом/неподходящем ключе финансовые экраны работают, а покупки показывают существующее локализованное сообщение об ошибке конфигурации.

| Параметр | dev.env | prod.env |
| --- | --- | --- |
| `APP_ENVIRONMENT` | `dev` | `prod` |
| `LOG_LEVEL` | `debug` | `warning` |
| `LOG_TO_CONSOLE` | `true` | `true` |
| `FIREBASE_ANALYTICS_ENABLED` | `true` | `true` |
| `FIREBASE_CRASHLYTICS_ENABLED` | `true` | `true` |
| `FIREBASE_APP_CHECK_ENABLED` | `false` | `false` |
| `ADMOB_ENABLED` | `true` | `true` |
| `ADMOB_IOS_INTERSTITIAL_ID` | пусто: тестовый блок Google | `ca-app-pub-3336199359749341/9087924975` |
| `ADMOB_ANDROID_INTERSTITIAL_ID` | пусто: тестовый блок Google | `ca-app-pub-3336199359749341/8680730863` |
| `PRIVACY_POLICY_URL` | пусто: экран-заглушка | публичный HTTPS URL перед релизом |
| `TERMS_OF_USE_URL` | пусто: экран-заглушка | публичный HTTPS URL перед релизом |
| `REVENUECAT_ENVIRONMENT` | `testStore` | `store` |
| `REVENUECAT_TEST_API_KEY` | локальный public Test Store key | пусто |
| `REVENUECAT_IOS_API_KEY` | пусто | public key с префиксом `appl_` |
| `REVENUECAT_ANDROID_API_KEY` | пусто | public key с префиксом `goog_` |

Уровни логов: `debug`, `info`, `warning`, `error`. `LOG_TO_CONSOLE` принимает
`true` или `false`, как и флаги Firebase и AdMob. Неизвестные значения этих параметров или `APP_ENVIRONMENT`
считаются ошибкой конфигурации запуска и логируются через обработчик зоны;
опечатка не переключает приложение в другую среду. Ошибки конфигурации RevenueCat
обрабатываются фоновым репозиторием и не блокируют открытие финансовых экранов.

`ADMOB_ENABLED` по умолчанию равен `true`. Флаг управляет явной фоновой
инициализацией Google Mobile Ads после готовности интерфейса, отдельно от Firebase.
После каждой третьей успешно созданной операции показывается готовое
межстраничное объявление, если нет Premium и UMP разрешает запросы. Dev и любой
debug используют тестовые блоки Google; ваши блоки из env используются только
в prod profile/release. Пустые prod ID отключают запросы. Для рекламы нужен
известный статус подписки: при отсутствующих магазинных ключах RevenueCat
customer info остаётся unknown и реклама пропускается.
App ID заданы в AndroidManifest.xml и Info.plist и одинаковы для dev/prod; их
не нужно дублировать в env.
Отключение флага не удаляет нативный SDK. Подключение и ручное связывание с Firebase:
[AdMob](../docs/admob.md).

Prod запрещает Test Store даже при debug-запуске. В profile/release Test Store
также запрещён до вызова SDK. Для измерений dev в profile задайте магазинные
ключи и `REVENUECAT_ENVIRONMENT=store`. Покупки Test Store не списывают деньги.

Без файла среда по умолчанию — dev для debug, prod для profile/release. Ключи
по умолчанию отсутствуют. Индивидуальный `--dart-define=KEY=value` позволяет
переопределить параметр из файла. После изменения env нужен полный перезапуск
или новая сборка: hot reload не перечитывает compile-time значения.

## Запуск и сборка вручную

Из корня проекта доступны команды [Makefile](../Makefile):

| Команда | Результат | Режим и окружение |
| --- | --- | --- |
| `make apk_dev` | `build/app/outputs/flutter-apk/app-debug.apk` | debug + dev.env |
| `make apk_prod` | `build/app/outputs/flutter-apk/app-release.apk` | release + prod.env |
| `make ios_dev` | `.app` в `build/ios/iphoneos/` | debug + dev.env |
| `make ios_prod` | `.app` в `build/ios/iphoneos/` | release + prod.env |
| `make ipa_dev` | `.ipa` в `build/ios/ipa/` | debug + dev.env, development export |
| `make ipa_prod` | `.ipa` в `build/ios/ipa/` | release + prod.env, App Store export |

`make` или `make help` выводит справку без сборки. Если env-файл отсутствует,
команда завершится с ошибкой. Dev использует debug, чтобы оставались доступны
RevenueCat Test Store и инструменты разработки. Текущие application ID и
хранилище общие для dev/prod: отдельные нативные flavors не создаются.

Дополнительные параметры:

```sh
# Версия и номер сборки; без переопределения берутся из pubspec.yaml
make apk_prod BUILD_NAME=1.0.0 BUILD_NUMBER=10

# Другой Flutter SDK или env-файл
make apk_dev FLUTTER=/path/to/flutter/bin/flutter DEV_ENV=config/local.dev.env

# Дополнительные флаги Flutter
make apk_prod EXTRA_ARGS=--split-per-abi

# Только .app без подписи, для последующей ручной подписи
make ios_prod EXTRA_ARGS=--no-codesign

# Собственные настройки экспорта IPA
make ipa_prod EXTRA_ARGS='--export-options-plist=/path/to/ExportOptions.plist'
```

iOS требует macOS и настроенный Xcode. По умолчанию iOS-сборки подписываются:
для установки и экспорта IPA нужны соответствующие сертификаты и provisioning
profiles. `ipa_dev` предназначен для зарегистрированных устройств разработки;
`ipa_prod` — для App Store / TestFlight. `--no-codesign` применяйте к `ios_*`:
без подписи Flutter пропускает экспорт IPA. iOS-артефакты следующей сборки
могут заменить предыдущие в стандартном каталоге Flutter.

Android release пока подписывается debug-ключом из существующей конфигурации
Gradle. `apk_prod` создаёт универсальный APK для всех архитектур, выбирает
prod-окружение и release-режим; перед публикацией
в магазине отдельно настройте release signing.

Android собирается с `compileSdk = 37` и AGP 9.1.1 при Gradle 9.3.1:
Lifecycle Compose 2.11 требует API 37. В SDK Manager должна быть установлена
Android SDK Platform 37.0. `minSdk` и `targetSdk` продолжают использовать
значения Flutter. Совместимость AGP и SDK:
[Android Gradle plugin 9.1.1](https://developer.android.com/build/releases/agp-9-1-0-release-notes).

VS Code: конфигурации **Cashify Dev** (debug + dev.env) и **Cashify Prod**
(release + prod.env) находятся в `.vscode/launch.json` и не содержат ключей.
Android Studio: добавьте соответствующий `--dart-define-from-file` в Additional
run args конфигурации Flutter.

```sh
# Разработка с Test Store
flutter run --debug --dart-define-from-file=config/dev.env

# Ручная проверка продовой конфигурации
flutter run --release --dart-define-from-file=config/prod.env

# Магазинные сборки после настройки credentials и подписи
flutter build appbundle --release --dart-define-from-file=config/prod.env
flutter build ipa --release --dart-define-from-file=config/prod.env
```

Команды приведены для разработчика; агент их не выполняет. Автоматическая
проверка ограничена `flutter analyze`.

Обе конфигурации используют `com.company.cashify` и существующее хранилище.
Это конфигурации Dart, без новых нативных flavors и отдельной установки dev.
Настройки среды, ключи и логирование не входят в финансовые резервные копии.

## Git и CI

`.gitignore` исключает `config/*.env` и их локальные варианты `*.env.*`.
В Git сохраняются только `*.env.example` с пустыми SDK-ключами и публичными
Ad Unit ID, документация и
конфигурации IDE. В CI создайте нужный env-файл из переменных среды CI перед
сборкой и передайте его тем же аргументом Flutter.

Env-файлы исключены из Git, но переданные приложению значения встраиваются в
сборку. Используйте здесь только клиентские параметры и public SDK keys;
секретные серверные ключи RevenueCat в приложение не передавайте.

## Firebase

Нативные файлы `android/app/google-services.json` и
`ios/Runner/GoogleService-Info.plist` тоже исключены из Git. Они уже скопированы
из предоставленных конфигураций и относятся к проекту `cashify-c6986` для
`com.company.cashify`. После клонирования восстановите их из Firebase Console
или защищённого хранилища CI в те же пути до сборки.

Обе среды используют этот проект; Analytics и Crashlytics включены в dev и prod
для текущего этапа проверки, их значения по умолчанию также `true`.
Флаги можно переопределить на `false` отдельно для
ручной проверки. Нативный SDK сохраняет настройки сбора между запусками, поэтому
dev/prod с одинаковым application ID не обеспечивают изоляцию установок.
Для отдельного проекта Firebase dev потребуются его собственные конфигурации
платформ; текущие файлы не создают второй проект автоматически.

Подключение, события, символы Crashlytics и ручная проверка:
[Firebase](../docs/firebase.md).

Версия настроек читается из установленного пакета через `package_info_plus`,
а не из константы Dart. Правовые URL и параметры среды в финансовые копии не
попадают. Пустые URL сейчас оставляют явные заглушки по выбранному варианту;
перед релизом их нужно заменить опубликованными документами.
Подписки, поддержка и требования магазинов:
[проверка перед релизом](../docs/release-subscriptions-privacy.md).

О механизме compile-time настроек:
[Dart environment declarations](https://dart.dev/libraries/core/environment-declarations).

Поддержка открывает форму с email и текстом и напрямую сохраняет обращение в Firestore. Получатель, SMTP, функции и дополнительные env не нужны. В Firebase нужно включить Anonymous Auth, создать базу и опубликовать правила с лимитом раз в 10 минут. Инструкция: [обращения в поддержку](../docs/support.md). Customer Center и отдельный пункт магазина отключены; рекламное согласие доступно только при требовании SDK.

App Check сейчас отключён: `FIREBASE_APP_CHECK_ENABLED=false` в dev/prod env
и шаблонах. Значение по умолчанию также `false`. Флаг принимает только
`true`/`false`. При `false` пропускаются активация и проверочный запрос токена;
на iOS до инициализации Firebase отключается автоматический DeviceCheck-провайдер.
Auth, Firestore, Analytics и Crashlytics продолжают работать со своими настройками.

Для включения позже задайте `FIREBASE_APP_CHECK_ENABLED=true`. При включённом
флаге debug использует debug-провайдеры, profile/release — Play Integrity и
App Attest / DeviceCheck. Перед этим нужны настройки Apple Developer/Firebase и
восстановление подключения entitlement к Profile/Release в Xcode. Изменение
compile-time env требует полного перезапуска с новой сборкой. Enforce в консоли
должен оставаться выключенным, пока клиентский флаг равен `false`.
[Инструкция](../docs/app-check.md).
