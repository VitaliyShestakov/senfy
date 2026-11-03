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

## Конфигурация

Скопируйте `config/dev.env.example` и `config/prod.env.example` в
`config/dev.env` и `config/prod.env`. Локальные env-файлы исключены из Git
Параметры передаются через `--dart-define-from-file=config/dev.env` или
`--dart-define-from-file=config/prod.env`; в VS Code есть Senfy Dev и Senfy Prod
Используйте только клиентские параметры и публичные SDK-ключи

- Dev использует RevenueCat Test Store: `REVENUECAT_ENVIRONMENT=testStore`
  и `REVENUECAT_TEST_API_KEY`. Это тестовые покупки без реальных списаний
- Prod использует `REVENUECAT_ENVIRONMENT=store` и платформенные
  `REVENUECAT_IOS_API_KEY` / `REVENUECAT_ANDROID_API_KEY`
- `PRIVACY_POLICY_URL` и `TERMS_OF_USE_URL` переопределяют ссылки на документы;
  пустые значения используют ссылки Senfy на Google Sites
- `FIREBASE_ANALYTICS_ENABLED` и `FIREBASE_CRASHLYTICS_ENABLED` управляют
  телеметрией, `ADMOB_ENABLED` — рекламой
- `FIREBASE_APP_CHECK_ENABLED` пока выключен. При выключенном клиентском
  флаге Enforce в Firebase Console также должен быть выключен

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
