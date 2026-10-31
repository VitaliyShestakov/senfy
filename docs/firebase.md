# Firebase в Cashify

Подключены официальные Flutter-пакеты `firebase_core` 5.1.0,
`firebase_analytics` 13.0.1, `firebase_crashlytics` 6.0.1 и
`firebase_app_check` 0.5.1. Версии закреплены
в `pubspec.lock`. Интеграция включена для iOS и Android; другие платформы
продолжают работать без инициализации Firebase.

## Проект и конфигурации

Предоставленные файлы относятся к проекту `cashify-c6986` и приложениям
с идентификатором `com.company.cashify`. Они скопированы в:

- `android/app/google-services.json`
- `ios/Runner/GoogleService-Info.plist`

Оба файла исключены из Git; после клонирования/в CI их нужно восстановить
из Firebase Console или хранилища CI. Никакие серверные credentials в код
не добавлялись. Dart вызывает `Firebase.initializeApp()` с нативной
конфигурацией платформы; `firebase_options.dart` для этого подключения не нужен.
Дополнительная команда `flutterfire configure` и авторизация CLI сейчас
не требуются: проекты уже созданы, настройки подключены из файлов.

В локальные env и их шаблоны добавлены:

| Параметр | dev | prod |
| --- | --- | --- |
| `FIREBASE_ANALYTICS_ENABLED` | `true` | `true` |
| `FIREBASE_CRASHLYTICS_ENABLED` | `true` | `true` |
| `FIREBASE_APP_CHECK_ENABLED` | `false` | `false` |

Все три параметра допускают только `true`/`false`. Для Analytics/Crashlytics
без явного значения используется `true`, для App Check — `false`. Это управление сбором
телеметрии, а не переключение Firebase project ID. Сейчас обе среды используют
предоставленный проект. Для отдельного dev-проекта нужны отдельные файлы Firebase.
Настройки сбора SDK сохраняются между запусками одной установки.

В manifest Android и Info.plist iOS первоначальный автоматический сбор отключён.
После чтения env Dart применяет выбранные настройки SDK. Автоматическая нативная
регистрация экранов отключена: основные Flutter-экраны отправляются явно.
Сбор рекламного идентификатора и рекламные consent-параметры отключены.

## Запуск и ошибки

`main` делегирует запуск в `AppBootstrap().run()`. `FirebaseTelemetry` создаётся
в `lib/app/bootstrap/app_bootstrap.dart` и передаётся обработчикам и observer
через чистые Dart-контракты `AppAnalytics`/`AppCrashReporter`.
В SDK-адаптерах остаются все Firebase-типы. Binding, `runApp` и фоновая
инициализация находятся внутри одной `runZonedGuarded` зоны.

Инициализация запускается однократно без ожидания перед `runApp` или снятием
splash. App Check управляется отдельным флагом `FIREBASE_APP_CHECK_ENABLED`
и сейчас отключён. При включении провайдер устанавливается после Firebase Core
и перед Auth/Firestore; получение токена идёт отдельно в фоне. Если Firebase недоступен, локальные данные открываются, а диагностика
остаётся в локальном logger. События, поступившие во время инициализации,
дожидаются её в фоне. Сбой отправки события/отчёта перехватывается адаптером
и не создаёт рекурсивную ошибку в Crashlytics.

Существующие `FlutterError.onError`, `PlatformDispatcher.onError` и обработчик
зоны отправляют необработанные ошибки как fatal-отчёты. Нативные аварии также
собирает SDK. Ошибки до начала инициализации Firebase доступны только локально.
Ожидаемые ошибки валидации, отмена покупки и ошибки в состояниях Bloc не
превращаются в crash-отчёты. Для дополнительных isolate нужен отдельный listener.

Dart-отчёт содержит тип ошибки/доменный или платформенный код, stack trace,
канал обработчика и `app_environment`. Исходный текст исключения и содержимое
widget diagnostics не отправляются: сообщения SQL/плагинов могут содержать
пользовательские значения. Нативные отчёты и стандартные поля устройства/сессии
формирует сам SDK Firebase.

## Analytics

Помимо автоматических событий SDK добавлены:

- `app_ready` — стартовый экран приложения готов, один раз за запуск
- `screen_view` — `onboarding`, `overview`, `history`, `analytics`, `settings`,
  `startup_paywall` и `startup_failure`

Вкладки отслеживаются по состоянию HomeBloc, стартовые экраны — по AppBloc;
изменение списка операций само по себе не создаёт новый просмотр. Последовательные
повторы одного экрана подавляются. Модальные формы и вложенные страницы пока
не имеют отдельного набора аналитических событий.

В custom events добавляется `app_environment=dev|prod`. Суммы, финансовые записи,
поиск, комментарии, пользовательские категории, резервные копии, RevenueCat
App User ID и API-ключи в события не передаются. Собственный User ID не задаётся;
Firebase использует стандартную идентификацию установки.

В Firebase Console проверьте **Project settings → Integrations → Google
Analytics**: проект должен быть связан с Analytics. Клиентское подключение
не включает эту интеграцию в консоли автоматически.

Подключение Google Mobile Ads использует этот же Firebase-проект. Его SDK
запускается после готовности интерфейса и завершения фоновой попытки Firebase;
существующие флаги Analytics/Crashlytics и consent при этом не меняются.
Каждое приложение AdMob нужно отдельно связать с Firebase через AdMob Console.
Инструкция и границы текущего этапа: [AdMob](admob.md).

## Нативные настройки и символы

Android: в `settings.gradle.kts` подключены Google Services 4.5.0 и Crashlytics
Gradle plugin 3.0.8; оба применены в app-модуле. Библиотеки Android и их BoM
подключаются FlutterFire-пакетами. Crashlytics plugin обслуживает загрузку
mapping-файлов нативного release-кода.

iOS: сохранён Swift Package Manager без CocoaPods. `GoogleService-Info.plist`
включён в Resources Runner, добавлен `-ObjC` для транзитивного Analytics и
`dwarf-with-dsym`. Последняя build phase Runner вызывает
`ios/scripts/upload_crashlytics_symbols.sh`: release/profile на устройстве
загружает dSYM через Firebase SPM tool, debug и simulator пропускаются. Скрипт
учитывает стандартные пути кеша Swift packages Flutter и Xcode. Пакеты SPM
будут разрешены Xcode при следующей ручной сборке; их lock-файлы не подделываются.

Если позже включите `--obfuscate --split-debug-info`, сохраните символы каждой
версии. Для Android Flutter-символы требуют дополнительной загрузки через Firebase
CLI согласно документации; R8 mapping не заменяет символы Dart. Для iOS также
проверьте наличие символов App.framework и readable Dart frames в отчётах.

## Проверка вручную

Автоматически выполнен только `flutter analyze`. Сборки, запуск приложения,
принудительные исключения и нативные crashes агентом не выполнялись.

1. Для проверки в dev включите нужные флаги, сохранив `APP_ENVIRONMENT=dev`.
   Android DebugView: перед ручным запуском задайте
   `adb shell setprop debug.firebase.analytics.app com.company.cashify`.
   На iOS добавьте launch argument `-FIRDebugEnabled` в Xcode Scheme.
2. После ручного запуска проверьте `app_ready`, переходы между четырьмя вкладками
   и `app_environment` в Analytics DebugView. Обычное обновление данных не должно
   повторять `screen_view` текущей вкладки.
3. Для первого отчёта Crashlytics вручную вызовите временное исключение в
   callback приложения. Проверьте тип ошибки, stack trace и канал обработчика.
   Для проверки нативного crash можно временно вызвать SDK `crash()` из debugger
   или диагностического кода; постоянная кнопка аварии в рабочий UI не добавлена.
4. Нативный crash на iOS проверяйте без подключённого debugger, затем откройте
   приложение повторно для отправки отчёта. Убедитесь, что release-build phase
   загрузила dSYM и в консоли нет предупреждения Missing dSYM.
5. При необходимости отключите отправку dev-флагами `false`. Проверьте обычную prod-конфигурацию,
   работу без сети, открытие базы и немедленный выход со стартового paywall.
   Firebase не должен задерживать доступ к финансовым данным.

Официальные источники:

- [Firebase для Flutter](https://firebase.google.com/docs/flutter/setup)
- [Analytics для Flutter](https://firebase.google.com/docs/analytics/flutter/get-started)
- [Crashlytics для Flutter](https://firebase.google.com/docs/crashlytics/flutter/get-started)
- [Crashlytics Android](https://firebase.google.com/docs/crashlytics/android/get-started)
- [Crashlytics iOS и dSYM](https://firebase.google.com/docs/crashlytics/ios/get-started)
- [Firebase со Swift Package Manager](https://github.com/firebase/firebase-ios-sdk/blob/main/SwiftPackageManager.md)

## Обращения в поддержку

Форма сохраняет email и текст напрямую в Firestore. Анонимный UID без экрана
входа и правила базы ограничивают создание одним обращением раз в 10 минут.
Cloud Functions и SMTP не используются. Финансовая база остаётся локальной.
Настройка Anonymous Auth, публикация правил и ручная проверка:
[поддержка](support.md).

## App Check

Подключение временно выключено через `FIREBASE_APP_CHECK_ENABLED=false` в обеих
средах и по умолчанию. На iOS перед созданием Firebase app подавляется автоматический
DeviceCheck-провайдер плагина; подпись сейчас не использует App Attest entitlement.
Auth, Firestore и телеметрия не отключаются. При будущем включении в debug
используются debug-провайдеры, в profile/release — Play Integrity и App Attest /
DeviceCheck. Enforce в Firebase Console не включался.
[Инструкция App Check](app-check.md).
