import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/app_language.dart';
import '../core/diagnostics/app_logger.dart';
import '../core/platform/feature_discovery_preferences.dart';
import '../features/advertising/domain/interstitial_advertising.dart';
import '../features/ledger/domain/backup_repository.dart';
import '../features/ledger/domain/ledger_repository.dart';
import '../features/ledger/domain/use_cases.dart';
import '../features/ledger/presentation/home_screen.dart';
import '../features/onboarding/presentation/welcome_screen.dart';
import '../features/settings/domain/settings_information.dart';
import '../features/subscription/domain/subscription.dart';
import '../features/subscription/presentation/paywall_screen.dart';
import '../features/subscription/presentation/subscription_bloc.dart';
import '../features/support/domain/support_repository.dart';
import '../l10n/generated/app_localizations.dart';
import '../shared/localization.dart';
import '../shared/theme/app_theme.dart';
import '../shared/theme/app_tokens.dart';
import '../shared/ui_kit/app_glass_host.dart';
import '../shared/ui_kit/app_widgets.dart';
import '../shared/ui_kit/notice_snack_bar.dart';
import 'app_bloc.dart';
import 'app_dependencies.dart';
import 'presentation_effect.dart';

class CashifyApp extends StatelessWidget {
  const CashifyApp({
    super.key,
    required this.dependencies,
    this.initialLanguage = .english,
    this.onReady,
  });

  final AppDependencies dependencies;
  final AppLanguage initialLanguage;
  final VoidCallback? onReady;

  @override
  Widget build(BuildContext context) => MultiRepositoryProvider(
    providers: [
      RepositoryProvider<SupportRepository>.value(value: dependencies.support),
      RepositoryProvider<SettingsInformation>.value(
        value: dependencies.settingsInformation,
      ),
      RepositoryProvider<InterstitialAdvertising>.value(
        value: dependencies.advertising,
      ),
      RepositoryProvider<FeatureDiscoveryPreferences>.value(
        value: dependencies.discoveryPreferences,
      ),
      RepositoryProvider<LedgerRepository>.value(value: dependencies.ledger),
      RepositoryProvider<BackupRepository>.value(value: dependencies.backups),
      RepositoryProvider<PremiumAccessPolicy>.value(value: dependencies.access),
      RepositoryProvider<ConvertCurrency>.value(
        value: dependencies.convertCurrency,
      ),
      RepositoryProvider<RestoreBackup>.value(
        value: dependencies.restoreBackup,
      ),
    ],
    child: MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => SubscriptionBloc(
            dependencies.subscriptions,
            ui: dependencies.subscriptionUi,
          ),
        ),
        BlocProvider(
          create: (_) => AppBloc(
            ledgerRepository: dependencies.ledger,
            subscriptions: dependencies.subscriptions,
            launchPreferences: dependencies.launchPreferences,
            initialLanguage: initialLanguage,
          )..add(const AppStarted()),
        ),
      ],
      child: _AppView(
        initialLanguage: initialLanguage,
        onReady: onReady,
        logger: dependencies.logger,
      ),
    ),
  );
}

class _AppView extends StatefulWidget {
  const _AppView({
    required this.initialLanguage,
    required this.logger,
    this.onReady,
  });

  final AppLanguage initialLanguage;
  final AppLogger logger;
  final VoidCallback? onReady;

  @override
  State<_AppView> createState() => _AppViewState();
}

class _AppViewState extends State<_AppView> with WidgetsBindingObserver {
  final GlobalKey<NavigatorState> navigator = .new();
  final GlobalKey<ScaffoldMessengerState> messenger = .new();
  bool _startupFrameScheduled = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == .resumed) {
      context.read<SubscriptionBloc>().add(
        const SubscriptionRefreshRequested(),
      );
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _onStartupResolved(BuildContext context, AppState state) {
    if (_startupFrameScheduled || widget.onReady == null) {
      return;
    }

    _startupFrameScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        widget.onReady?.call();
      }
    });
  }

  @override
  Widget build(
    BuildContext context,
  ) => BlocListener<SubscriptionBloc, SubscriptionState>(
    listenWhen: (previous, current) =>
        current.effect != null && previous.effect?.id != current.effect?.id,
    listener: (context, state) {
      final effect = state.effect;
      if (effect == null) {
        return;
      }
      context.read<SubscriptionBloc>().add(
        SubscriptionEffectHandled(effect.id),
      );
      final target = navigator.currentContext;
      if (target == null) {
        return;
      }
      final text = switch (effect) {
        SubscriptionFeedbackEffect(:final result) => switch (result) {
          .purchased => target.l10n.subscriptionPurchased,
          .restored => target.l10n.subscriptionRestored,
          .nothingToRestore => target.l10n.subscriptionNothingToRestore,
          .pending => target.l10n.subscriptionPending,
          .entitlementMissing => target.l10n.subscriptionEntitlementMissing,
          .cancelled => null,
        },
        FailureEffect(:final failure) => friendlyError(target, failure),
        _ => null,
      };
      if (text != null) {
        final nothingToRestore =
            effect is SubscriptionFeedbackEffect &&
            effect.result == .nothingToRestore;
        showAppNoticeSnackBar(
          target,
          text,
          icon: nothingToRestore ? Icons.search_off_rounded : null,
          accentColor: nothingToRestore
              ? target.colorScheme.onSurfaceVariant
              : null,
        );
      }
    },
    child: BlocConsumer<AppBloc, AppState>(
      listenWhen: (previous, current) => current.phase != .loading,
      listener: _onStartupResolved,
      builder: (context, state) {
        final settings = state.ledger?.settings;
        return MaterialApp(
          builder: (context, child) =>
              AppGlassHost(child: child ?? const SizedBox.shrink()),
          navigatorKey: navigator,
          scaffoldMessengerKey: messenger,
          onGenerateTitle: (context) => context.l10n.appName,
          debugShowCheckedModeBanner: false,
          locale: Locale((settings?.language ?? widget.initialLanguage).code),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: AppTheme.build(.light),
          darkTheme: AppTheme.build(.dark),
          themeMode: switch (settings?.theme) {
            .light => .light,
            .dark => .dark,
            .system || null => .system,
          },
          home: switch (state.phase) {
            .loading => const SizedBox.shrink(),
            .failure => Builder(
              builder: (context) => Scaffold(
                body: SafeArea(
                  child: Center(
                    child: Padding(
                      padding: AppSpacing.page,
                      child: AppEmptyState(
                        title: context.l10n.couldNotOpenYourData,
                        message: context.l10n.yourDatabaseHasNotBeenResetRetry,
                        action: AppPrimaryButton(
                          onPressed: () =>
                              context.read<AppBloc>().add(const AppStarted()),
                          child: Text(context.l10n.retry),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            .onboarding => WelcomeScreen(ledger: state.ledger!),
            .startupPaywall => const PaywallScreen(startup: true),
            .home => HomeScreen(ledger: state.ledger!, logger: widget.logger),
          },
        );
      },
    ),
  );
}
