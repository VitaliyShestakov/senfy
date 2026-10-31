# Логирование Cashify

`lib/main.dart` делегирует запуск в `AppBootstrap().run()`. Класс находится в `lib/app/bootstrap/app_bootstrap.dart`: читает `AppBuildConfiguration`, создаёт `DeveloperAppLogger`, устанавливает `AppErrorHandlers` и `AppBlocObserver` внутри `runZonedGuarded`. Подготовка приложения, вызов `runApp`, обработка готовности UI, запуск рекламы и обработка ошибок зоны разделены на приватные методы.

Инициализация Flutter binding и `runApp` выполняются в одной зоне. Ожиданий сети и задержек перед запуском нет. Для ошибок чтения конфигурации заранее доступны logger уровня warning с консольным выводом и резервный `NoopAppCrashReporter`.

## Каналы и уровни

| Канал | Содержимое |
| --- | --- |
| `cashify.app` | Начало и завершение запуска |
| `cashify.flutter` | Ошибки Flutter framework через `FlutterError.onError` |
| `cashify.platform` | Необработанные ошибки корневого isolate через `PlatformDispatcher.onError` |
| `cashify.zone` | Необработанные синхронные и асинхронные ошибки защищённой зоны |
| `cashify.bloc` | Создание/закрытие Bloc, типы событий и состояний, обработанные и необработанные ошибки |

В `config/dev.env` включён уровень `debug` и выше. Логи доступны в Logging view Flutter DevTools через `dart:developer.log` и в консоли процесса; стандартная диагностика Flutter также сохраняется в debug-консоли.

В `config/prod.env` включены только `warning` и `error`. Они дополнительно выводятся в консоль процесса с уровнем и каналом; при наличии stack trace выводится до 50 кадров. Уровень задаётся параметром `LOG_LEVEL`, вывод в консоль — `LOG_TO_CONSOLE`; подробности в [конфигурации dev/prod](../config/README.md). Без env-файла debug использует dev/debug с выводом через DevTools, profile/release — prod/warning с консольным выводом.

## Подключение своих сообщений

Главный экран получает тот же logger через AppDependencies и конструкторы виджетов. Feature Discovery пишет `Feature discovery displayed` и `Feature discovery dismissed` на уровне info. Ожидание геометрии, недоступная цель и прерывание без подтверждения фиксируются на уровне debug. Ошибки необязательной подсказки пишутся как `Feature discovery presentation failed` со stack trace на уровне warning. Финансовых данных в этих сообщениях нет; подсказка не создаёт отдельного маршрута и не задерживает запуск приложения.

Контракт `AppLogger` и enum уровней/каналов находятся в чистом Dart в `lib/core/diagnostics/app_logger.dart`. Flutter-адаптеры находятся в `lib/app/diagnostics`. Новым компонентам передавайте `AppLogger` через конструктор:

```dart
import 'package:cashify/core/diagnostics/app_logger.dart';

final class OperationDiagnostics {
  const OperationDiagnostics(this.logger);

  final AppLogger logger;

  void reportFailure(Object error, StackTrace stackTrace) {
    logger.log(
      .error,
      'Operation failed',
      error: error,
      stackTrace: stackTrace,
    );
  }
}
```

Сообщение должно быть фиксированным техническим текстом. Не добавляйте суммы, комментарии, названия пользовательских категорий, содержимое копий, App User ID и API-ключи. Observer записывает только типы событий/состояний; адаптер ошибки — код `DomainFailure`, код `PlatformException` или имя типа исключения, без его исходного сообщения. Стандартные диагностические сообщения самого Flutter и сторонних SDK управляются отдельно.

Обработанные ошибки существующих Bloc видны через общий контракт `AppFailureState`: при появлении нового `error` observer пишет предупреждение с доменным кодом. Исходный stack trace у таких состояний отсутствует. Для необработанных ошибок Bloc и глобальных обработчиков записывается переданный stack trace.

`DeveloperAppLogger` сохраняет локальный вывод без файлов и отправки сообщений на сервер. Отдельный `AppCrashReporter` теперь передаёт необработанные ошибки framework, платформенного диспетчера и зоны в Firebase Crashlytics, когда включён `FIREBASE_CRASHLYTICS_ENABLED`. Передаются безопасное описание типа/кода и stack trace, без исходного сообщения исключения и widget diagnostics. Ожидаемые ошибки валидации/сети из состояний Bloc остаются локальными предупреждениями; `Bloc.onError` не отправляет второй отчёт для ошибки, которая затем попадёт в обработчик зоны.

Нативные аварии обрабатываются SDK Crashlytics; Dart-зона их не заменяет. Для дополнительных Dart isolate по-прежнему требуется отдельный error listener. Ошибки до начала инициализации Firebase остаются локальными; ошибки во время инициализации ожидают её окончания в фоне. Подробности и ручная проверка: [Firebase](firebase.md).

## Ручная проверка

В debug проверьте сообщения начала/завершения запуска, переключение вкладок и типы событий Bloc в DevTools. При ошибке операции должно появиться предупреждение с доменным кодом. Для необработанной ошибки ожидается канал соответствующего обработчика и stack trace. Значения финансовых полей в сообщения observer попадать не должны.

Автоматическая проверка проекта ограничена `flutter analyze`; сборки, тесты и запуск приложения выполняются только по отдельному запросу пользователя.

Описание обработчиков: [Handling errors in Flutter](https://docs.flutter.dev/testing/errors). Правило общей зоны для binding и `runApp`: [Zone mismatch](https://docs.flutter.dev/release/breaking-changes/zone-errors).
