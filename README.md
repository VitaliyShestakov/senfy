# Senfy

## Стек и структура

Flutter · Dart · Bloc · Drift/SQLite · `gen_l10n` · Android/iOS

- `lib/app` — bootstrap, DI и конфигурация окружения
- `lib/features` — feature-first модули с `domain`, `data` и `presentation`
- `lib/shared` — UI kit и токены темы, `lib/l10n` — ARB и локализации
- Форматы данных: `senfy.sqlite` со схемой v1 и финансовые бэкапы JSON v1

Правила разработки и автоматической проверки — в [AGENTS.md](AGENTS.md).

## Локальная настройка

Требования к Flutter и Dart указаны в [pubspec.yaml](pubspec.yaml). Для Android
нужны JDK 17 и Android SDK Platform 37, для iOS — macOS и Xcode.

```sh
flutter pub get
cp config/dev.env.example config/dev.env
```

Зарегистрируйте нужную платформу в своём Firebase-проекте. Идентификатор
`com.company.senfy` используется как Android application ID и iOS bundle ID.
Положите клиентский конфиг в соответствующий путь:

| Платформа | Локальный файл |
| --- | --- |
| Android | `android/app/google-services.json` |
| iOS | `ios/Runner/GoogleService-Info.plist` |

Нативная сборка ожидает этот файл даже при выключенной телеметрии. Для запуска
на физическом iOS-устройстве выберите свою команду подписи в Xcode.

```sh
flutter run --flavor=dev --dart-define-from-file=config/dev.env
flutter analyze
```

VS Code поддерживает профили `[DEV] Senfy` и `[PROD] Senfy`. Для `prod`
скопируйте `config/prod.env.example` в `config/prod.env` и выберите flavor
`prod`. Поведение приложения определяет `APP_ENVIRONMENT` независимо от режима
Flutter `debug`, `profile` или `release`.

## Интеграции

В шаблонах подписки, реклама и телеметрия выключены.

| Интеграция | Настройка |
| --- | --- |
| RevenueCat | `SUBSCRIPTIONS_ENABLED=true`. В `dev` используется Test Store без списаний и `REVENUECAT_TEST_API_KEY`, в `prod` — магазинные покупки и `REVENUECAT_IOS_API_KEY` или `REVENUECAT_ANDROID_API_KEY`. Свяжите продукты текущего offering с entitlement `senfy_premium` |
| Firebase | `FIREBASE_ANALYTICS_ENABLED`, `FIREBASE_CRASHLYTICS_ENABLED`, `FIREBASE_APP_CHECK_ENABLED`. Настройте App Check в консоли в соответствии с клиентским флагом |
| AdMob | `ADMOB_ENABLED=true`. `dev` использует тестовые блоки, `prod` — `ADMOB_ANDROID_INTERSTITIAL_ID` или `ADMOB_IOS_INTERSTITIAL_ID` |
| Поддержка | Включите Anonymous Auth, создайте Firestore `(default)` и разверните [правила](firestore.rules) командой `firebase deploy --only firestore:rules --project PROJECT_ID` |

Локальные `.env`, конфиги Firebase и ключи подписи исключены из Git.
`--dart-define-from-file` передаёт значения в клиентскую сборку. Используйте
публичные SDK-ключи, а серверные ключи и пароли храните вне приложения.
`REVIEW_ACCESS_CODE` — локальный код доступа на Android. Для публичных сборок
оставляйте его пустым. [Документация Flutter](https://docs.flutter.dev/deployment/obfuscate)

## Сборка форка

Перед самостоятельной публикацией задайте свои application ID и bundle ID,
настройки подписи и ссылки `PRIVACY_POLICY_URL` / `TERMS_OF_USE_URL`. Для рекламы
замените AdMob App ID в AndroidManifest.xml и Info.plist на ID своего приложения.

- Android: `make apk_dev` использует debug-подпись. Для `make android_prod`
  задайте `storeFile`, `storePassword`, `keyAlias`, `keyPassword` в локальном
  `android/key.properties`. Относительный `storeFile` считается от `android/app`.
- iOS: схемы `dev` и `prod` используют одноимённые конфигурации Xcode.
  `make ios_dev` собирает `.app`, `make ipa_prod` — IPA с релизной подписью.
- Каталоги магазинов генерируются из `store/*/catalog.json` командой
  `python3 tool/store_catalog.py` и доступны через [store/index.html](store/index.html).

## Лицензия

Исходный код распространяется по [MIT](LICENSE). Шрифты поставляются по SIL OFL
1.1. Использование бренда Senfy и материалов магазинов требует отдельного разрешения.
[Inter](assets/fonts/Inter-OFL.txt) · [Manrope](store/shared/fonts/Manrope-OFL.txt)
