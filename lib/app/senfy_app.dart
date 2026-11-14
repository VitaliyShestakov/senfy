import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:senfy/app/app_bloc.dart';
import 'package:senfy/app/app_dependencies.dart';
import 'package:senfy/core/app_language.dart';
import 'package:senfy/core/diagnostics/app_logger.dart';
import 'package:senfy/core/platform/feature_discovery_preferences.dart';
import 'package:senfy/features/advertising/domain/interstitial_advertising.dart';
import 'package:senfy/features/companion/domain/companion_repository.dart';
import 'package:senfy/features/ledger/domain/backup_repository.dart';
import 'package:senfy/features/ledger/domain/ledger_repository.dart';
import 'package:senfy/features/ledger/domain/use_cases.dart';
import 'package:senfy/features/ledger/presentation/home/home_screen.dart';
import 'package:senfy/features/onboarding/presentation/welcome_screen.dart';
import 'package:senfy/features/settings/domain/app_settings.dart';
import 'package:senfy/features/settings/domain/native_app_appearance.dart';
import 'package:senfy/features/settings/domain/settings_information.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';
import 'package:senfy/features/subscription/presentation/bloc/subscription_bloc.dart';
import 'package:senfy/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:senfy/features/subscription/presentation/paywall/paywall_screen.dart';
import 'package:senfy/features/support/domain/support_repository.dart';
import 'package:senfy/l10n/generated/app_localizations.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/feedback/friendly_error.dart';
import 'package:senfy/shared/localization/language_labels.dart';
import 'package:senfy/shared/presentation/effects/presentation_effect.dart';
import 'package:senfy/shared/theme/foundations/app_theme.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:senfy/shared/ui_kit/feedback/app_empty_state.dart';
import 'package:senfy/shared/ui_kit/feedback/notice_snack_bar.dart';
import 'package:senfy/shared/ui_kit/layout/app_glass_host.dart';

class SenfyApp extends StatelessWidget {
  const SenfyApp({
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
      RepositoryProvider<CompanionClock>.value(value: dependencies.now),
      RepositoryProvider<CompanionRepository>.value(
        value: dependencies.companion,
      ),
      RepositoryProvider<CompanionBackupRepository>.value(
        value: dependencies.companionBackups,
      ),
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
            reviewAccess: dependencies.reviewAccess,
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
        now: dependencies.now,
        logger: dependencies.logger,
        nativeAppearance: dependencies.nativeAppearance,
      ),
    ),
  );
}

class _AppView extends StatefulWidget {
  const _AppView({
    required this.initialLanguage,
    required this.now,
    required this.logger,
    required this.nativeAppearance,
    this.onReady,
  });

  final AppLanguage initialLanguage;
  final DateTime Function() now;
  final AppLogger logger;
  final NativeAppAppearance nativeAppearance;
  final VoidCallback? onReady;

  @override
  State<_AppView> createState() => _AppViewState();
}

class _AppViewState extends State<_AppView> with WidgetsBindingObserver {
  final GlobalKey<NavigatorState> navigator = .new();
  final GlobalKey<ScaffoldMessengerState> messenger = .new();
  bool _startupFrameScheduled = false;
  AppThemePreference? _nativeTheme;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _synchronizeNativeAppearance(context.read<AppBloc>().state);
  }

  @override
  void didUpdateWidget(_AppView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.nativeAppearance != widget.nativeAppearance) {
      _synchronizeNativeAppearance(context.read<AppBloc>().state, force: true);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == .resumed) {
      _synchronizeNativeAppearance(context.read<AppBloc>().state, force: true);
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

  void _synchronizeNativeAppearance(AppState state, {bool force = false}) {
    final preference =
        state.ledger?.settings.theme ?? AppThemePreference.system;
    if (!force && _nativeTheme == preference) {
      return;
    }

    _nativeTheme = preference;
    unawaited(widget.nativeAppearance.setTheme(preference));
  }

  void _onAppStateChanged(BuildContext context, AppState state) {
    _synchronizeNativeAppearance(state);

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
      if (effect is SubscriptionFeedbackEffect && effect.result == .purchased) {
        // Home consumes purchase feedback after feature discovery finishes.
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
          .restored => target.l10n.subscriptionRestored,
          .nothingToRestore => target.l10n.subscriptionNothingToRestore,
          .pending => target.l10n.subscriptionPending,
          .entitlementMissing => target.l10n.subscriptionEntitlementMissing,
          .purchased || .cancelled => null,
        },
        ReviewAccessFeedbackEffect(:final feedback) => switch (feedback) {
          .granted => target.l10n.reviewAccessGranted,
          .disconnected => target.l10n.reviewAccessDisconnected,
        },
        FailureEffect(:final failure) => friendlyError(target, failure),
        _ => null,
      };
      if (text != null) {
        showAppNoticeSnackBar(
          target,
          text,
          icon: switch (effect) {
            ReviewAccessFeedbackEffect(:final feedback) => switch (feedback) {
              .granted => Icons.check_circle_rounded,
              .disconnected => Icons.key_off_rounded,
            },
            SubscriptionFeedbackEffect(:final result) => switch (result) {
              .restored => Icons.check_circle_rounded,
              .nothingToRestore => Icons.search_off_rounded,
              _ => null,
            },
            FailureEffect() => Icons.error_outline_rounded,
            _ => null,
          },
          accentColor: switch (effect) {
            ReviewAccessFeedbackEffect(feedback: .disconnected) ||
            SubscriptionFeedbackEffect(
              result: .nothingToRestore,
            ) => target.colorScheme.onSurfaceVariant,
            _ => null,
          },
        );
      }
    },
    child: BlocConsumer<AppBloc, AppState>(
      listenWhen: (previous, current) => current.phase != .loading,
      listener: _onAppStateChanged,
      builder: (context, state) {
        final settings = state.ledger?.settings;
        return MaterialApp(
          // fl_chart and RevenueCat still read SDK Material theme/localizations.
          builder: (context, child) =>
              // Flutter provides this temporary bridge for those dependencies.
              // ignore: deprecated_member_use
              MaterialUiCompatibilityBridge(
                child: AppGlassHost(child: child ?? const SizedBox.shrink()),
              ),
          navigatorKey: navigator,
          scaffoldMessengerKey: messenger,
          onGenerateTitle: (context) => context.l10n.appName,
          debugShowCheckedModeBanner: false,
          locale: (settings?.language ?? widget.initialLanguage).locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const <LocalizationsDelegate<Object>>[
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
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
            .home => HomeScreen(
              ledger: state.ledger!,
              logger: widget.logger,
              now: widget.now,
            ),
          },
        );
      },
    ),
  );
}
