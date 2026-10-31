import 'package:cashify/app/app_state.dart';
import 'package:cashify/core/diagnostics/app_logger.dart';
import 'package:cashify/core/telemetry/app_analytics.dart';
import 'package:cashify/features/ledger/presentation/home/bloc/home_state.dart';
import 'package:cashify/shared/presentation/failure_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppBlocObserver extends BlocObserver {
  const AppBlocObserver(
    this.logger, {
    this.analytics = const NoopAppAnalytics(),
  });

  final AppLogger logger;
  final AppAnalytics analytics;

  @override
  void onCreate(BlocBase<Object?> bloc) {
    super.onCreate(bloc);
    logger.log(.debug, '${bloc.runtimeType} created', source: .bloc);
    _trackScreen(null, bloc.state);
  }

  @override
  void onEvent(Bloc<Object?, Object?> bloc, Object? event) {
    super.onEvent(bloc, event);
    logger.log(
      .debug,
      '${bloc.runtimeType} received ${event.runtimeType}',
      source: .bloc,
    );
  }

  @override
  void onChange(BlocBase<Object?> bloc, Change<Object?> change) {
    super.onChange(bloc, change);
    logger.log(
      .debug,
      '${bloc.runtimeType} emitted ${change.nextState.runtimeType}',
      source: .bloc,
    );
    final next = change.nextState;
    final previous = change.currentState;
    _trackScreen(previous, next);
    final previousFailure = previous is AppFailureState ? previous.error : null;
    if (next is AppFailureState &&
        next.error != null &&
        next.error != previousFailure) {
      logger.log(
        .warning,
        '${bloc.runtimeType} reported a handled failure',
        source: .bloc,
        error: next.error,
      );
    }
  }

  @override
  void onError(BlocBase<Object?> bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
    logger.log(
      .error,
      '${bloc.runtimeType} reported an unhandled error',
      source: .bloc,
      error: error,
      stackTrace: stackTrace,
    );
  }

  @override
  void onClose(BlocBase<Object?> bloc) {
    super.onClose(bloc);
    logger.log(.debug, '${bloc.runtimeType} closed', source: .bloc);
  }

  void _trackScreen(Object? previous, Object? next) {
    if (next is HomeState &&
        (previous is! HomeState || previous.tab != next.tab)) {
      analytics.screenViewed(switch (next.tab) {
        .overview => .overview,
        .history => .history,
        .analytics => .analytics,
        .settings => .settings,
      });
    }
    if (next is AppState &&
        (previous is! AppState || previous.phase != next.phase)) {
      final AppScreen? screen = switch (next.phase) {
        .loading => null,
        .onboarding => .onboarding,
        .startupPaywall => .startupPaywall,
        .home => .overview,
        .failure => .startupFailure,
      };
      if (screen != null) {
        analytics.screenViewed(screen);
      }
    }
  }
}
