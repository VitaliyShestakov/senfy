import 'package:cashify/app/app_bloc.dart';
import 'package:cashify/app/app_dependencies.dart';
import 'package:cashify/core/app_language.dart';
import 'package:cashify/core/diagnostics/app_logger.dart';
import 'package:cashify/core/platform/feature_discovery_preferences.dart';
import 'package:cashify/features/advertising/domain/interstitial_advertising.dart';
import 'package:cashify/features/ledger/domain/backup_repository.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/domain/use_cases.dart';
import 'package:cashify/features/ledger/presentation/home/home_screen.dart';
import 'package:cashify/features/onboarding/presentation/welcome_screen.dart';
import 'package:cashify/features/settings/domain/settings_information.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:cashify/features/subscription/presentation/bloc/subscription_bloc.dart';
import 'package:cashify/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:cashify/features/subscription/presentation/paywall/paywall_screen.dart';
import 'package:cashify/features/support/domain/support_repository.dart';
import 'package:cashify/l10n/generated/app_localizations.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/feedback/friendly_error.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:cashify/shared/theme/foundations/app_theme.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:cashify/shared/ui_kit/feedback/app_empty_state.dart';
import 'package:cashify/shared/ui_kit/feedback/notice_snack_bar.dart';
import 'package:cashify/shared/ui_kit/layout/app_glass_host.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
            preview: dependencies.premiumPreview,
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
