import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/app/app_bloc.dart';
import 'package:senfy/core/diagnostics/app_logger.dart';
import 'package:senfy/core/platform/feature_discovery_preferences.dart';
import 'package:senfy/features/companion/domain/companion.dart';
import 'package:senfy/features/companion/domain/companion_repository.dart';
import 'package:senfy/features/companion/presentation/home/bloc/companion_bloc.dart';
import 'package:senfy/features/companion/presentation/home/companion_home_view.dart';
import 'package:senfy/features/companion/presentation/quests/companion_quests_screen.dart';
import 'package:senfy/features/companion/presentation/shell/companion_shell_cat.dart';
import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/features/ledger/domain/ledger_repository.dart';
import 'package:senfy/features/ledger/presentation/analytics/analytics_effect.dart';
import 'package:senfy/features/ledger/presentation/analytics/analytics_view.dart';
import 'package:senfy/features/ledger/presentation/analytics/bloc/analytics_bloc.dart';
import 'package:senfy/features/ledger/presentation/budgets/budget_editor.dart';
import 'package:senfy/features/ledger/presentation/entries/entry_editor.dart';
import 'package:senfy/features/ledger/presentation/history/history_section.dart';
import 'package:senfy/features/ledger/presentation/home/bloc/home_bloc.dart';
import 'package:senfy/features/ledger/presentation/shared/period_picker.dart';
import 'package:senfy/features/settings/presentation/settings/settings_view.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';
import 'package:senfy/features/subscription/presentation/bloc/subscription_bloc.dart';
import 'package:senfy/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:senfy/features/subscription/presentation/paywall/paywall_screen.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/feedback/friendly_error.dart';
import 'package:senfy/shared/feedback/notice_text.dart';
import 'package:senfy/shared/presentation/effects/presentation_effect.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/feedback/app_message.dart';
import 'package:senfy/shared/ui_kit/feedback/notice_snack_bar.dart';
import 'package:senfy/shared/ui_kit/feedback/premium_badge.dart';
import 'package:senfy/shared/ui_kit/navigation/bottom_navigation_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.ledger,
    this.logger = const NoopAppLogger(),
    this.now = DateTime.now,
  });

  final Ledger ledger;
  final AppLogger logger;
  final DateTime Function() now;

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider<HomeBloc>(
        create: (context) => HomeBloc(
          repository: context.read<LedgerRepository>(),
          ledger: ledger,
          now: now(),
          discoveryPreferences: context.read<FeatureDiscoveryPreferences>(),
        )..add(const HomeDiscoveryCompleted()),
      ),
      BlocProvider<AnalyticsBloc>(
        create: (context) {
          final current = now();
          return AnalyticsBloc(
            repository: context.read<LedgerRepository>(),
            access: context.read<PremiumAccessPolicy>(),
            ledger: ledger,
            period: DateTime(current.year, current.month),
            yearly: false,
            premium: context.read<SubscriptionBloc>().state.status,
          );
        },
      ),
      BlocProvider<CompanionBloc>(
        create: (context) => CompanionBloc(
          repository: context.read<CompanionRepository>(),
          ledger: ledger,
          premium: context.read<SubscriptionBloc>().state.status,
          now: now,
        )..add(const CompanionStarted()),
      ),
    ],
    child: _HomeView(now: now, logger: logger),
  );
}

class _HomeView extends StatefulWidget {
  const _HomeView({required this.now, required this.logger});

  final DateTime Function() now;
  final AppLogger logger;

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> with WidgetsBindingObserver {
  final TextEditingController _search = TextEditingController();
  final GlobalKey _navigationKey = GlobalKey();
  final GlobalKey _perchKey = GlobalKey();
  Timer? _midnight;
  int? _purchaseEffect;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scheduleMidnight();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _purchaseFeedback();
      }
    });
  }

  void _scheduleMidnight() {
    _midnight?.cancel();
    final now = widget.now();
    final next = DateTime(now.year, now.month, now.day + 1);
    _midnight = Timer(next.difference(now), _calendarChanged);
  }

  void _calendarChanged() {
    if (!mounted) {
      return;
    }
    context.read<CompanionBloc>().add(const CompanionCalendarChanged());
    _scheduleMidnight();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == .resumed) {
      _calendarChanged();
    } else {
      _midnight?.cancel();
    }
  }

  void _purchaseFeedback() {
    final bloc = context.read<SubscriptionBloc>();
    final effect = bloc.state.effect;
    if (effect is SubscriptionFeedbackEffect &&
        effect.result == .purchased &&
        effect.id != _purchaseEffect) {
      _purchaseEffect = effect.id;
      bloc.add(SubscriptionEffectHandled(effect.id));
      showAppNoticeSnackBar(
        context,
        context.l10n.subscriptionPurchaseThankYou,
        title: context.l10n.subscriptionPurchased,
        icon: Icons.favorite_rounded,
      );
    }
  }

  void _analyticsEffect(BuildContext context, AnalyticsState state) {
    final effect = state.effect!;
    final analytics = context.read<AnalyticsBloc>();
    analytics.add(AnalyticsEffectHandled(effect.id));
    if (effect is BudgetEditorRequestedEffect) {
      showBudgetEditor(
        context,
        ledger: state.ledger,
        month: effect.month,
        budget: effect.budget,
      ).then((month) {
        if (month != null && !analytics.isClosed) {
          analytics.add(BudgetMonthSelected(month));
        }
      });
    } else if (effect is PaywallRequestedEffect) {
      showPremium(context, feature: effect.feature);
    } else if (effect is FailureEffect) {
      showAppMessage(context, friendlyError(context, effect.failure));
    } else if (effect is NoticeEffect) {
      showAppNoticeSnackBar(context, noticeText(context, effect.notice));
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _midnight?.cancel();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MultiBlocListener(
    listeners: [
      BlocListener<AppBloc, AppState>(
        listenWhen: (previous, current) =>
            current.ledger != null && previous.ledger != current.ledger,
        listener: (context, state) {
          context.read<HomeBloc>().add(HomeLedgerUpdated(state.ledger!));
          context.read<AnalyticsBloc>().add(
            AnalyticsLedgerUpdated(state.ledger!),
          );
          context.read<CompanionBloc>().add(
            CompanionLedgerChanged(state.ledger!),
          );
        },
      ),
      BlocListener<SubscriptionBloc, SubscriptionState>(
        listener: (context, state) {
          context.read<AnalyticsBloc>().add(
            AnalyticsPremiumChanged(state.status),
          );
          context.read<CompanionBloc>().add(
            CompanionPremiumChanged(state.status),
          );
          _purchaseFeedback();
        },
      ),
      BlocListener<AnalyticsBloc, AnalyticsState>(
        listenWhen: (previous, current) =>
            current.effect != null && previous.effect?.id != current.effect?.id,
        listener: _analyticsEffect,
      ),
      BlocListener<CompanionBloc, CompanionState>(
        listenWhen: (previous, current) =>
            (current.error != null &&
                previous.error != current.error &&
                current.progress != null) ||
            (current.reward != null &&
                current.reward?.id != previous.reward?.id),
        listener: (context, state) {
          if (state.error != null) {
            showAppMessage(context, friendlyError(context, state.error!));
            return;
          }
          final reward = state.reward!;
          final items = reward.items
              .map((item) => context.l10n.companionItem(item.code))
              .join(', ');
          showAppNoticeSnackBar(
            context,
            [
              context.l10n.companionCareMarks(reward.marks),
              if (items.isNotEmpty) items,
            ].join(' · '),
            title: reward.leveledUp
                ? context.l10n.companionLevel(reward.level)
                : context.l10n.companionCompleted,
            icon: Icons.auto_awesome_rounded,
          );
        },
      ),
    ],
    child: BlocConsumer<HomeBloc, HomeState>(
      listenWhen: (previous, current) =>
          current.effect != null && previous.effect?.id != current.effect?.id,
      listener: (context, state) {
        final effect = state.effect!;
        context.read<HomeBloc>().add(HomeEffectHandled(effect.id));
        if (effect is FailureEffect) {
          showAppMessage(context, friendlyError(context, effect.failure));
        }
      },
      builder: (context, state) {
        final hasCat = context.select<CompanionBloc, bool>(
          (bloc) => bloc.state.progress?.species == PetSpecies.cat,
        );
        final tab = state.tab;
        final title = switch (tab) {
          .overview => context.l10n.companionHome,
          .history => context.l10n.history,
          .analytics => context.l10n.insights,
          .settings => context.l10n.settings,
        };
        final scaffold = Scaffold(
          extendBody: true,
          appBar: AppBar(
            leading: const _QuestButton(),
            bottom: hasCat
                ? PreferredSize(
                    preferredSize: const Size.fromHeight(
                      CompanionCatPerch.height,
                    ),
                    child: CompanionCatPerch(anchorKey: _perchKey),
                  )
                : null,
            title: Text(
              title,
              style: context.textTheme.titleLarge,
              maxLines: 1,
              overflow: .ellipsis,
            ),
            actions: [
              Padding(
                padding: const .symmetric(horizontal: AppSpacing.lg),
                child: BlocSelector<SubscriptionBloc, SubscriptionState, bool>(
                  selector: (state) => state.isPremium,
                  builder: (context, active) => AppPremiumBadge(
                    isActive: active,
                    onPressed: () => showPremium(context),
                  ),
                ),
              ),
            ],
          ),
          body: Builder(
            builder: (context) => SafeArea(
              bottom: false,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppSizes.contentWidth,
                  ),
                  child: ListView(
                    key: PageStorageKey<HomeTab>(tab),
                    padding: AppSpacing.page.copyWith(
                      bottom:
                          AppSpacing.section +
                          MediaQuery.paddingOf(context).bottom,
                    ),
                    children: [
                      if (tab == .overview) const CompanionHomeView(),
                      if (tab == .history) ...[
                        PeriodPicker(
                          period: state.period,
                          yearly: state.yearly,
                          onPeriod: (value) => context.read<HomeBloc>().add(
                            HomePeriodSelected(value, tab: .history),
                          ),
                          onYearly: (value) => context.read<HomeBloc>().add(
                            HomePeriodModeSelected(value, tab: .history),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        HistorySection(state: state, search: _search),
                      ],
                      if (tab == .analytics) const AnalyticsView(),
                      if (tab == .settings) SettingsView(ledger: state.ledger),
                    ],
                  ),
                ),
              ),
            ),
          ),
          bottomNavigationBar: AppBottomNavigationBar<HomeTab>(
            key: _navigationKey,
            selected: tab,
            onSelected: (value) =>
                context.read<HomeBloc>().add(HomeTabSelected(value)),
            actionIcon: Icons.pets_rounded,
            actionLabel: context.l10n.addTransaction,
            onAction: () => openEditor(context, state.ledger),
            items: [
              AppNavigationItem(
                value: .overview,
                icon: Icons.cottage_outlined,
                selectedIcon: Icons.cottage_rounded,
                label: context.l10n.companionHome,
              ),
              AppNavigationItem(
                value: .history,
                icon: Icons.receipt_long_outlined,
                selectedIcon: Icons.receipt_long,
                label: context.l10n.history,
              ),
              AppNavigationItem(
                value: .analytics,
                icon: Icons.bar_chart_outlined,
                selectedIcon: Icons.bar_chart,
                label: context.l10n.insights,
              ),
              AppNavigationItem(
                value: .settings,
                icon: Icons.tune_outlined,
                selectedIcon: Icons.tune,
                label: context.l10n.settings,
              ),
            ],
          ),
        );
        return hasCat
            ? CompanionShellCat(
                navigationKey: _navigationKey,
                perchKey: _perchKey,
                logger: widget.logger,
                onPet: _petShell,
                child: scaffold,
              )
            : scaffold;
      },
    ),
  );

  void _petShell() {
    if (!mounted) {
      return;
    }
    final bloc = context.read<CompanionBloc>();
    if (!bloc.isClosed) {
      bloc.add(CompanionPetInteracted(dateKey(bloc.now())));
    }
  }
}

class _QuestButton extends StatelessWidget {
  const _QuestButton();

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<CompanionBloc, CompanionState>(
        builder: (context, state) => IconButton(
          tooltip: context.l10n.companionTasks,
          onPressed: state.loading || state.progress?.hasPet != true
              ? null
              : () => Navigator.of(context).push<void>(
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: context.read<CompanionBloc>(),
                      child: const CompanionQuestsScreen(),
                    ),
                  ),
                ),
          icon: Badge(
            isLabelVisible: state.readyQuests > 0,
            label: Text('${state.readyQuests}'),
            child: const Icon(Icons.assignment_outlined),
          ),
        ),
      );
}
