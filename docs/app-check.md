# Firebase App Check

SDK `firebase_app_check` 0.5.1 сохранён, но App Check **временно отключён**:
`FIREBASE_APP_CHECK_ENABLED=false` в dev/prod и шаблонах; без параметра тоже `false`.
Enforce в Firebase Console должен оставаться выключенным. Для текущей работы
с обращениями регистрация App Check и аккаунт Apple Developer не требуются.

При выключенном флаге Dart не вызывает activate/getToken. На iOS перед
Firebase Core через платформенный канал устанавливается фабрика без провайдера:
иначе установленный плагин самостоятельно создаёт DeviceCheck по умолчанию.
При этом Firebase Auth и Firestore продолжают работать без аттестации.

Ниже описана будущая настройка после включения `FIREBASE_APP_CHECK_ENABLED=true`.
Изменение флага требует новой сборки и полного перезапуска приложения, не hot reload.

## Как работает подключение

| Режим Flutter | Android | iOS |
|---|---|---|
| debug | AndroidDebugProvider | AppleDebugProvider |
| profile / release | Play Integrity | App Attest с DeviceCheck при отсутствии поддержки App Attest |

При включённом флаге выбор определяется `kDebugMode`, а не `APP_ENVIRONMENT`: даже dev env в release
использует настоящую аттестацию. Debug-секреты не задаются через Dart/env и не
встраиваются в release. Web и desktop пропускают инициализацию.

При включённом флаге последовательность: Firebase Core → провайдер App Check → существующая
настройка Analytics/Crashlytics → использование Auth и Firestore. Всё запускается
в фоне, `runApp` и splash не ждут App Check. Установка провайдера выполняется
однократно, проверочный запрос токена запускается отдельно, с таймаутом.
SDK сам прикладывает токен к запросам Firestore и обновляет его.
[Подключение Flutter](https://firebase.google.com/docs/app-check/flutter/default-providers).

Адаптер пишет в AppLogger этап и код ошибки, не записывает токен, email или текст
обращения. Ошибка App Check не отправляется как crash и не останавливает локальные
финансы. Пока Enforce выключен, сервис не требует действительного токена;
после включения неподтверждённые запросы будут отклоняться сервером.

## 1. Регистрация в консоли

Откройте проект `cashify-c6986` → App Check → Apps.

### Android

1. Для `com.company.cashify` нажмите Register и выберите **Play Integrity**
2. Укажите SHA-256 сертификата подписания приложения. Для Google Play это
   сертификат **App signing key** из Play Console, а не только upload key
3. Свяжите Play Integrity API с этим же Cloud-проектом через Play Console →
   App integrity → Play Integrity API → Link Cloud project
4. Оставьте стандартный TTL, если нет отдельного требования

Для текущей локальной debug-подписи её SHA-256 можно посмотреть вручную:

```sh
keytool -list -v -alias androiddebugkey -keystore ~/.android/debug.keystore -storepass android
```

Это отпечаток только стандартного debug-keystore. При подготовке магазинной
версии добавьте реальный отпечаток подписи; саму подпись приложения интеграция
не меняет. Debug SDK проверяется через разрешённый debug token.

По умолчанию Play Integrity требует `PLAY_RECOGNIZED`: неопубликованные в Google
Play сборки не получают эту оценку. Для проверки настоящего провайдера используйте
соответствующий канал распространения и настройки аттестации; успешный debug
не подтверждает готовность release. Для распространения вне Play есть отдельные
параметры, они автоматически не менялись.
[Настройка Play Integrity](https://firebase.google.com/docs/app-check/android/play-integrity-provider).

### iOS

1. Для `com.company.cashify` зарегистрируйте **App Attest**
2. Проверьте Apple Team ID в настройках Firebase-приложения и Xcode
3. Для резервного **DeviceCheck** настройте его провайдер в App Check:
   загрузите ключ `.p8` DeviceCheck из Apple Developer, укажите Key ID и Team ID
   Ключ загружается в Firebase Console, в репозиторий и Flutter env его не добавляйте
4. Перед запуском profile/release проверьте capability App Attest и соответствие
   provisioning profile в Xcode → Runner → Signing & Capabilities

Сохранён файл `Runner/Runner.entitlements` со значением
`com.apple.developer.devicecheck.appattest-environment = production`, но его
подключение к подписи и capability App Attest сейчас сняты. После появления
аккаунта разработчика, перед включением App Check для iOS profile/release,
добавьте capability App Attest в Xcode и подключите этот файл через
`CODE_SIGN_ENTITLEMENTS = Runner/Runner.entitlements` для Runner Profile/Release.
Для выключенного флага и debug-провайдера App Attest entitlement не требуется.
Существующие bundle ID, signing identity и team не изменялись. Firebase принимает App Attest production environment,
а не sandbox. Fallback выбирает DeviceCheck на неподдерживаемом устройстве;
ошибка настройки App Attest не означает автоматическое переключение на DeviceCheck.
[App Attest](https://firebase.google.com/docs/app-check/ios/app-attest-provider),
[DeviceCheck](https://firebase.google.com/docs/app-check/ios/devicecheck-provider).

## 2. Debug-токены для текущей разработки

После добавления нативного плагина полностью остановите приложение и вручную
запустите обновлённую debug-сборку. Hot reload не подключит новый нативный SDK.

1. SDK сам создаст отдельный debug-секрет для установки приложения
2. Найдите его в локальном выводе:
   - Android: `DebugAppCheckProvider` и текст `Enter this debug secret ...`
   - iOS с SDK 0.5.1: `Firebase App Check Debug Token: ...`
3. В Firebase → App Check → Apps → меню ⋮ нужного приложения → **Manage debug tokens**
   добавьте токен, назвав его, например, `Local iOS` или `Local Android`
4. Перезапустите приложение после сохранения токена
5. В AppLogger должна появиться строка `Firebase App Check token received`

Если iOS-токен не виден, откройте Xcode console. Официальная инструкция также
описывает флаг `-FIRDebugEnabled` в Scheme → Run → Arguments для локальной
диагностики; в общую схему проекта этот флаг не добавлялся.
[Debug provider](https://firebase.google.com/docs/app-check/flutter/debug-provider).

Секрет нужен только для регистрации конкретного dev-устройства. Не присылайте
его в чат и не коммитьте. При утечке отзовите его в Manage debug tokens.
Apple/Android SDK могут печатать этот секрет в локальные debug-логи; AppLogger
его повторно не выводит. До регистрации ожидаема ошибка получения токена.
Наш лог `token received` подтверждает получение токена SDK, а серверную проверку
подтверждают только метрики Firebase.

## 3. Проверка перед Enforce

1. Оставьте Enforce выключенным
2. Откройте поддержку из обновлённого приложения: чтение лимита обращений уже
   создаёт запрос Firestore. Если лимит разрешает, отправьте email и текст
3. В App Check → APIs → Cloud Firestore проверьте **Verified requests**;
   метрики могут обновляться с задержкой
4. Повторите на Android и iOS. Отдельно проверьте реальные profile/release на
   физических устройствах с настоящими провайдерами — debug использует allowlist
5. Убедитесь, что сборки, которые продолжат использовать Firestore, обновлены;
   старые версии без App Check после Enforce потеряют доступ к обращениям
6. Только после этого включите Enforce для **Cloud Firestore**. Настройки
   Authentication и остальных продуктов на этом этапе не меняйте

[Порядок enforcement](https://firebase.google.com/docs/app-check/enable-enforcement).

App Check дополняет правила Firestore и десятиминутный лимит по анонимному UID.
Они остаются обязательными; App Check не заменяет проверку данных и не гарантирует
полного отсутствия спама. Обращения по-прежнему пишутся напрямую в Firestore,
Cloud Functions и SMTP не используются.

## Проверка изменений

Автоматическая проверка — только `flutter analyze`. Приложения, сборки, тесты,
эмуляторы и симуляторы агент не запускает. Регистрация, метрики, подпись iOS
и реальная аттестация проверяются владельцем вручную.

Дополнительно проверить отсутствие задержки запуска, работу локальной базы без
сети, сохранение и восстановление финансовых копий, покупки, рекламу, повторную
отправку после десятиминутного лимита и отсутствие повторной инициализации SDK.
В консоли Firebase никакие изменения агентом не выполнялись.
