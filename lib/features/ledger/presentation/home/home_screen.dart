import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/app/app_bloc.dart';
import 'package:senfy/core/diagnostics/app_logger.dart';
import 'package:senfy/core/platform/feature_discovery_preferences.dart';
import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/features/ledger/domain/ledger_repository.dart';
import 'package:senfy/features/ledger/domain/reports.dart';
import 'package:senfy/features/ledger/presentation/analytics/analytics_effect.dart';
import 'package:senfy/features/ledger/presentation/analytics/analytics_view.dart';
import 'package:senfy/features/ledger/presentation/analytics/bloc/analytics_bloc.dart';
import 'package:senfy/features/ledger/presentation/budgets/budget_editor.dart';
import 'package:senfy/features/ledger/presentation/entries/entry_editor.dart';
import 'package:senfy/features/ledger/presentation/history/history_section.dart';
import 'package:senfy/features/ledger/presentation/home/bloc/home_bloc.dart';
import 'package:senfy/features/ledger/presentation/home/theme/summary_card_tokens.dart';
import 'package:senfy/features/ledger/presentation/shared/category_visuals.dart';
import 'package:senfy/features/ledger/presentation/shared/ledger_widgets.dart';
import 'package:senfy/features/ledger/presentation/shared/period_picker.dart';
import 'package:senfy/features/settings/presentation/settings/settings_view.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';
import 'package:senfy/features/subscription/presentation/bloc/subscription_bloc.dart';
import 'package:senfy/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:senfy/features/subscription/presentation/paywall/paywall_screen.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/feedback/friendly_error.dart';
import 'package:senfy/shared/feedback/notice_text.dart';
import 'package:senfy/shared/formatting/formatters.dart';
import 'package:senfy/shared/presentation/effects/presentation_effect.dart';
import 'package:senfy/shared/theme/components/brand_mark_tokens.dart';
import 'package:senfy/shared/theme/components/chart_tokens.dart';
import 'package:senfy/shared/theme/components/notice_snack_bar_tokens.dart';
import 'package:senfy/shared/theme/components/outlined_action_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_typography.dart';
import 'package:senfy/shared/ui_kit/buttons/app_secondary_button.dart';
import 'package:senfy/shared/ui_kit/buttons/app_text_button.dart';
import 'package:senfy/shared/ui_kit/charts/donut_chart.dart';
import 'package:senfy/shared/ui_kit/feedback/animated_empty_state.dart';
import 'package:senfy/shared/ui_kit/feedback/app_empty_state.dart';
import 'package:senfy/shared/ui_kit/feedback/app_message.dart';
import 'package:senfy/shared/ui_kit/feedback/feature_discovery_overlay.dart';
import 'package:senfy/shared/ui_kit/feedback/notice_snack_bar.dart';
import 'package:senfy/shared/ui_kit/feedback/premium_badge.dart';
import 'package:senfy/shared/ui_kit/layout/animated_embedded_list.dart';
import 'package:senfy/shared/ui_kit/layout/app_brand_mark.dart';
import 'package:senfy/shared/ui_kit/layout/app_card.dart';
import 'package:senfy/shared/ui_kit/layout/app_money_text.dart';
import 'package:senfy/shared/ui_kit/layout/app_section_title.dart';
import 'package:senfy/shared/ui_kit/layout/embedded_list.dart';
import 'package:senfy/shared/ui_kit/navigation/bottom_navigation_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.ledger,
    this.logger = const NoopAppLogger(),
  });

  final Ledger ledger;
  final AppLogger logger;

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider<HomeBloc>(
        create: (context) => HomeBloc(
          repository: context.read<LedgerRepository>(),
          ledger: ledger,
          discoveryPreferences: context.read<FeatureDiscoveryPreferences>(),
        )..add(const HomeDiscoveryRequested()),
      ),
      BlocProvider<AnalyticsBloc>(
        create: (context) {
          final now = DateTime.now();
          return AnalyticsBloc(
            repository: context.read<LedgerRepository>(),
            access: context.read<PremiumAccessPolicy>(),
            ledger: ledger,
            period: DateTime(now.year, now.month),
            yearly: false,
            premium: context.read<SubscriptionBloc>().state.status,
          );
        },
      ),
    ],
    child: _HomeView(logger: logger),
  );
}

class _HomeView extends StatefulWidget {
  const _HomeView({required this.logger});

  final AppLogger logger;

  @override
  State<_HomeView> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<_HomeView> {
  final GlobalKey<State<StatefulWidget>> _addButtonKey = .new();
  final GlobalKey<State<StatefulWidget>> _overviewKey = .new();
  final GlobalKey<State<StatefulWidget>> _historyKey = .new();
  final GlobalKey<State<StatefulWidget>> _analyticsKey = .new();
  final GlobalKey<State<StatefulWidget>> _settingsKey = .new();
  int? _shownPurchaseEffectId;

  HomeBloc get bloc => context.read<HomeBloc>();

  List<Transaction> get records => bloc.state.records;

  HomeTab get tab => bloc.state.tab;

  DateTime get period => bloc.state.period;

  bool get yearly => bloc.state.yearly;

  EntryType? get filterType => bloc.state.type;

  final TextEditingController search = .new();

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  void drill(String category) {
    search.clear();
    bloc.add(HomeCategoryDrilledDown(category));
  }

  void _showPendingPurchaseFeedback() {
    final subscriptions = context.read<SubscriptionBloc>();
    final effect = subscriptions.state.effect;
    if (bloc.state.discovery != .completed ||
        effect is! SubscriptionFeedbackEffect ||
        effect.result != .purchased ||
        effect.id == _shownPurchaseEffectId) {
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted ||
          bloc.state.discovery != .completed ||
          subscriptions.state.effect?.id != effect.id ||
          effect.id == _shownPurchaseEffectId) {
        return;
      }

      _shownPurchaseEffectId = effect.id;
      subscriptions.add(SubscriptionEffectHandled(effect.id));
      showAppNoticeSnackBar(
        context,
        context.l10n.subscriptionPurchaseThankYou,
        title: context.l10n.subscriptionPurchased,
        icon: Icons.favorite_rounded,
        duration: AppNoticeSnackBarTokens.extendedDuration,
      );
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  void _onAnalyticsEffect(BuildContext context, AnalyticsState state) {
    final effect = state.effect!;
    context.read<AnalyticsBloc>().add(AnalyticsEffectHandled(effect.id));

    if (effect is BudgetEditorRequestedEffect) {
      final analytics = context.read<AnalyticsBloc>();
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
    }
    if (effect is PaywallRequestedEffect) {
      showPremium(context, feature: effect.feature);
    }
    if (effect is NoticeEffect) {
      if (effect.notice == .budgetsCopied) {
        showAppNoticeSnackBar(
          context,
          context.l10n.copiedBudgetsDescription,
          title: context.l10n.copiedBudgetsTitle,
          icon: Icons.library_add_check_outlined,
        );
      } else {
        showAppMessage(context, noticeText(context, effect.notice));
      }
    }
    if (effect is FailureEffect) {
      showAppMessage(context, friendlyError(context, effect.failure));
    }
  }

  @override
  Widget build(BuildContext context) {
    final startupCompleted = context.select<AppBloc, bool>(
      (bloc) => bloc.state.startupPaywall == .completed,
    );
    final subscriptionsEnabled = context
        .read<SubscriptionBloc>()
        .state
        .subscriptionsEnabled;
    return MultiBlocListener(
      listeners: [
        BlocListener<HomeBloc, HomeState>(
          listenWhen: (previous, current) =>
              previous.discovery != current.discovery &&
              current.discovery == .completed,
          listener: (context, state) => _showPendingPurchaseFeedback(),
        ),
        BlocListener<AppBloc, AppState>(
          listenWhen: (previous, current) =>
              current.ledger != null && previous.ledger != current.ledger,
          listener: (context, state) {
            bloc.add(HomeLedgerUpdated(state.ledger!));
            context.read<AnalyticsBloc>().add(
              AnalyticsLedgerUpdated(state.ledger!),
            );
          },
        ),
        BlocListener<SubscriptionBloc, SubscriptionState>(
          listenWhen: (previous, current) =>
              previous.effect?.id != current.effect?.id &&
              current.effect is SubscriptionFeedbackEffect,
          listener: (context, state) => _showPendingPurchaseFeedback(),
        ),
        BlocListener<SubscriptionBloc, SubscriptionState>(
          listenWhen: (previous, current) => previous.status != current.status,
          listener: (context, state) => context.read<AnalyticsBloc>().add(
            AnalyticsPremiumChanged(state.status),
          ),
        ),
        BlocListener<AnalyticsBloc, AnalyticsState>(
          listenWhen: (previous, current) =>
              current.effect != null &&
              previous.effect?.id != current.effect?.id,
          listener: _onAnalyticsEffect,
        ),
      ],
      child: BlocConsumer<HomeBloc, HomeState>(
        listenWhen: (previous, current) =>
            current.effect != null && previous.effect?.id != current.effect?.id,
        listener: (context, state) {
          final effect = state.effect!;
          bloc.add(HomeEffectHandled(effect.id));
          if (effect is FailureEffect) {
            showAppMessage(context, friendlyError(context, effect.failure));
          }
        },
        builder: (context, state) {
          final ledger = state.ledger;
          const glassNavigation =
              AppBottomNavigationStyle.current == .liquidGlass;
          final title = switch (state.tab) {
            .overview => context.l10n.overview,
            .history => context.l10n.transactions,
            .analytics => context.l10n.insights,
            .settings => context.l10n.settings,
          };
          return AppFeatureDiscovery<State<StatefulWidget>>(
            steps: <AppFeatureDiscoveryStep<State<StatefulWidget>>>[
              AppFeatureDiscoveryStep(
                targetKey: _addButtonKey,
                title: context.l10n.addTransaction,
                message: context.l10n.addTransactionDiscoveryMessage,
              ),
              AppFeatureDiscoveryStep(
                targetKey: _overviewKey,
                title: context.l10n.overview,
                message: context.l10n.discoveryOverviewMessage,
              ),
              AppFeatureDiscoveryStep(
                targetKey: _historyKey,
                title: context.l10n.history,
                message: context.l10n.discoveryHistoryMessage,
              ),
              AppFeatureDiscoveryStep(
                targetKey: _analyticsKey,
                title: context.l10n.insights,
                message: subscriptionsEnabled
                    ? context.l10n.discoveryAnalyticsMessage
                    : context.l10n.analyticsComparisonDescription,
              ),
              AppFeatureDiscoveryStep(
                targetKey: _settingsKey,
                title: context.l10n.settings,
                message: context.l10n.discoverySettingsMessage,
              ),
            ],
            enabled:
                startupCompleted &&
                (state.discovery == .eligible || state.discovery == .presented),
            logger: widget.logger,
            onPresented: () => bloc.add(const HomeDiscoveryPresented()),
            onDismissed: () => bloc.add(const HomeDiscoveryDismissed()),
            onInterrupted: () => bloc.add(const HomeDiscoveryCompleted()),
            child: Scaffold(
              extendBody: glassNavigation,
              body: Builder(
                builder: (context) => SafeArea(
                  bottom: !glassNavigation,
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: AppSizes.contentWidth,
                      ),
                      child: ListView(
                        key: PageStorageKey<HomeTab>(tab),
                        // With extendBody the Scaffold publishes the actual bottom
                        // bar height here, including text scaling and safe insets.
                        padding: .fromLTRB(
                          AppSpacing.lg,
                          AppSpacing.lg,
                          AppSpacing.lg,
                          AppSpacing.xxl +
                              (glassNavigation
                                  ? MediaQuery.paddingOf(context).bottom
                                  : 0),
                        ),
                        children: [
                          Row(
                            children: [
                              AppBrandMark(
                                decoration: AppBrandMarkTokens.decorationFor(
                                  context,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: FittedBox(
                                  fit: .scaleDown,
                                  alignment: AlignmentDirectional.centerStart,
                                  child: Text(
                                    context.l10n.appName,
                                    style: const TextStyle(
                                      fontSize: 25,
                                      fontWeight: .w800,
                                      letterSpacing: -1,
                                    ),
                                  ),
                                ),
                              ),
                              if (subscriptionsEnabled)
                                BlocSelector<
                                  SubscriptionBloc,
                                  SubscriptionState,
                                  bool
                                >(
                                  selector: (state) => state.isPremium,
                                  builder: (context, isActive) =>
                                      tab == .settings && !isActive
                                      ? const SizedBox.shrink()
                                      : Padding(
                                          padding: const .only(
                                            left: AppSpacing.lg,
                                          ),
                                          child: AppPremiumBadge(
                                            isActive: isActive,
                                            onPressed: () =>
                                                showPremium(context),
                                          ),
                                        ),
                                ),
                            ],
                          ),
                          if (tab != .overview) ...[
                            const SizedBox(height: 16),
                            Text(
                              title,
                              style: context.textTheme.headlineLarge?.copyWith(
                                fontWeight: .w800,
                                letterSpacing: -1,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              switch (tab) {
                                .overview =>
                                  context.l10n.makeRoomForWhatMatters,
                                .history =>
                                  context.l10n.everyLittleDetailInOnePlace,
                                .analytics =>
                                  context.l10n.understandYourMoneyALittleBetter,
                                .settings =>
                                  context.l10n.yourMoneyYourPreferences,
                              },
                              style: TextStyle(
                                color: context.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                          if (tab == .overview || tab == .history) ...[
                            const SizedBox(height: 16),
                            PeriodPicker(
                              period: period,
                              yearly: yearly,
                              onPeriod: (value) => bloc.add(
                                HomePeriodSelected(value, tab: state.tab),
                              ),
                              onYearly: (value) => bloc.add(
                                HomePeriodModeSelected(value, tab: state.tab),
                              ),
                            ),
                            const SizedBox(height: 16),
                          ],
                          if (tab == .overview) ...[
                            _SummaryCards(
                              ledger: ledger,
                              summary: bloc.state.summary,
                            ),
                            const SizedBox(height: 16),
                            _SpendingChart(
                              ledger: ledger,
                              summary: bloc.state.summary,
                              onCategory: drill,
                            ),
                            AppSectionTitle(
                              context.l10n.recentTransactions,
                              style: AppTypography.compactSectionTitleFor(
                                context,
                              ),
                              padding: const .fromLTRB(
                                AppSpacing.xs,
                                AppSpacing.xl,
                                AppSpacing.xs,
                                AppSpacing.sm,
                              ),
                              trailing: AppTextButton(
                                onPressed: () =>
                                    bloc.add(const HomeTabSelected(.history)),
                                style: TextButton.styleFrom(
                                  minimumSize: const Size(44, 44),
                                  padding: const .symmetric(
                                    horizontal: AppSpacing.sm,
                                    vertical: AppSpacing.sm,
                                  ),
                                  tapTargetSize: .shrinkWrap,
                                  alignment: .center,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: .circular(AppRadii.control),
                                  ),
                                  splashFactory: InkRipple.splashFactory,
                                  overlayColor: context.colorScheme.primary
                                      .withValues(alpha: .08),
                                ),
                                child: Text(context.l10n.seeAll),
                              ),
                            ),
                            AppAnimatedEmptyState(
                              key: ValueKey<(DateTime, bool)>((
                                state.overviewPeriod.date,
                                state.overviewPeriod.yearly,
                              )),
                              isEmpty: records.isEmpty,
                              emptyChild: AppEmptyState(
                                title: context.l10n.aFreshStart,
                                message:
                                    context.l10n.addYourFirstExpenseOrIncomeTo,
                                action: AppSecondaryButton.icon(
                                  onPressed: () => openEditor(context, ledger),
                                  style: AppOutlinedActionTokens.styleFor(
                                    context,
                                  ),
                                  icon: const Icon(
                                    Icons.add_rounded,
                                    size: AppOutlinedActionTokens.iconSize,
                                  ),
                                  label: Text(context.l10n.addTransaction),
                                ),
                              ),
                              child: AppCard(
                                padding: .zero,
                                child:
                                    AppAnimatedEmbeddedList<
                                      Transaction,
                                      String
                                    >(
                                      items: records.take(5),
                                      itemKey: (entry) => entry.id,
                                      itemBuilder: (context, entry) =>
                                          TransactionTile(
                                            entry: entry,
                                            ledger: ledger,
                                            onTap: () => openEditor(
                                              context,
                                              ledger,
                                              entry: entry,
                                            ),
                                          ),
                                    ),
                              ),
                            ),
                          ],
                          if (tab == .history)
                            HistorySection(state: state, search: search),
                          if (tab == .analytics) ...[
                            const SizedBox(height: AppSpacing.lg),
                            const AnalyticsView(),
                          ],
                          if (tab == .settings) SettingsView(ledger: ledger),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              bottomNavigationBar: AppBottomNavigationBar<HomeTab>(
                actionKey: _addButtonKey,
                selected: tab,
                onSelected: (value) => bloc.add(HomeTabSelected(value)),
                actionLabel: context.l10n.addTransaction,
                onAction: () => openEditor(context, ledger),
                items: [
                  AppNavigationItem(
                    value: .overview,
                    targetKey: _overviewKey,
                    icon: Icons.space_dashboard_outlined,
                    selectedIcon: Icons.space_dashboard_rounded,
                    label: context.l10n.overview,
                  ),
                  AppNavigationItem(
                    value: .history,
                    targetKey: _historyKey,
                    icon: Icons.receipt_long_outlined,
                    selectedIcon: Icons.receipt_long,
                    label: context.l10n.history,
                  ),
                  AppNavigationItem(
                    value: .analytics,
                    targetKey: _analyticsKey,
                    icon: Icons.bar_chart_outlined,
                    selectedIcon: Icons.bar_chart,
                    label: context.l10n.insights,
                  ),
                  AppNavigationItem(
                    value: .settings,
                    targetKey: _settingsKey,
                    icon: Icons.tune_outlined,
                    selectedIcon: Icons.tune,
                    label: context.l10n.settings,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SummaryCards extends StatelessWidget {
  const _SummaryCards({required this.ledger, required this.summary});

  final Ledger ledger;
  final PeriodSummary summary;

  @override
  Widget build(BuildContext context) {
    final balance = ledger.currency.format(
      summary.remaining,
      context.localeName,
    );
    final income = ledger.currency.format(summary.income, context.localeName);
    final expenses = ledger.currency.format(
      summary.expense,
      context.localeName,
    );
    return AppCard(
      padding: .zero,
      border: BorderSide(color: AppSummaryCardTokens.outlineFor(context)),
      shadows: AppSummaryCardTokens.shadowsFor(context),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: AppSummaryCardTokens.sheenFor(context),
        ),
        child: Padding(
          padding: const .all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      context.l10n.remainingThisPeriod,
                      style: AppSummaryCardTokens.labelFor(context),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  ExcludeSemantics(
                    child: Icon(
                      Icons.account_balance_wallet_outlined,
                      size: AppSummaryCardTokens.walletSize,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              LayoutBuilder(
                builder: (context, constraints) {
                  final style = AppSummaryCardTokens.balanceFor(
                    context,
                    negative: summary.remaining < 0,
                  );
                  final width = _textWidth(context, balance, style);
                  final amountStyle = width > constraints.maxWidth
                      ? style.copyWith(
                          fontSize:
                              (AppSummaryCardTokens.balanceSize *
                                      constraints.maxWidth /
                                      width)
                                  .clamp(
                                    AppSummaryCardTokens.compactBalanceSize,
                                    AppSummaryCardTokens.balanceSize,
                                  )
                                  .toDouble(),
                        )
                      : style;
                  return AppMoneyText(balance, style: amountStyle);
                },
              ),
              const SizedBox(height: AppSpacing.xl),
              Divider(
                height: 1,
                color: AppSummaryCardTokens.dividerFor(context),
              ),
              const SizedBox(height: AppSpacing.xl),
              LayoutBuilder(
                builder: (context, constraints) {
                  final incomeTile = _SummaryMetric(
                    label: context.l10n.income,
                    value: income,
                    icon: Icons.south_west_rounded,
                    color: context.colors.income,
                  );
                  final expenseTile = _SummaryMetric(
                    label: context.l10n.expenses,
                    value: expenses,
                    icon: Icons.north_east_rounded,
                    color: context.colors.expense,
                  );
                  final halfWidth = (constraints.maxWidth - AppSpacing.xl) / 2;
                  final amountStyle = AppSummaryCardTokens.metricFor(context);
                  final labelStyle = AppSummaryCardTokens.metricLabelFor(
                    context,
                  );
                  final labelWidth =
                      halfWidth -
                      AppSummaryCardTokens.metricIconSize -
                      AppSpacing.sm;
                  final stacked =
                      _textWidth(context, income, amountStyle) > halfWidth ||
                      _textWidth(context, expenses, amountStyle) > halfWidth ||
                      _textWidth(context, context.l10n.income, labelStyle) >
                          labelWidth ||
                      _textWidth(context, context.l10n.expenses, labelStyle) >
                          labelWidth ||
                      context.textScaler.scale(16) > 24;
                  if (stacked) {
                    return Column(
                      crossAxisAlignment: .stretch,
                      children: [
                        incomeTile,
                        const SizedBox(height: AppSpacing.lg),
                        Divider(
                          height: 1,
                          color: AppSummaryCardTokens.dividerFor(context),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        expenseTile,
                      ],
                    );
                  }
                  return Row(
                    crossAxisAlignment: .start,
                    children: [
                      Expanded(child: incomeTile),
                      SizedBox(
                        height: AppSummaryCardTokens.metricDividerHeightFor(
                          context,
                        ),
                        child: VerticalDivider(
                          width: AppSpacing.xl,
                          color: AppSummaryCardTokens.dividerFor(context),
                        ),
                      ),
                      Expanded(child: expenseTile),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  double _textWidth(BuildContext context, String value, TextStyle style) {
    final measure = TextPainter(
      text: TextSpan(text: value, style: style),
      textDirection: Directionality.of(context),
      textScaler: context.textScaler,
      maxLines: 1,
    )..layout();
    final width = measure.width;
    measure.dispose();
    return width;
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          children: [
            ExcludeSemantics(
              child: Icon(
                icon,
                color: color,
                size: AppSummaryCardTokens.metricIconSize,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                label,
                style: AppSummaryCardTokens.metricLabelFor(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        AppMoneyText(value, style: AppSummaryCardTokens.metricFor(context)),
      ],
    ),
  );
}

class _SpendingChart extends StatelessWidget {
  const _SpendingChart({
    required this.ledger,
    required this.summary,
    required this.onCategory,
  });

  final Ledger ledger;
  final PeriodSummary summary;
  final ValueChanged<String> onCategory;

  @override
  Widget build(BuildContext context) {
    final sorted = summary.categories;
    final total = summary.expense;
    return AppCard(
      padding: .zero,
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Padding(
            padding: const .fromLTRB(
              AppSpacing.xl,
              AppSpacing.xl,
              AppSpacing.xl,
              AppSpacing.md,
            ),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  context.l10n.whereItAllGoes,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: .w700,
                  ),
                ),
                const SizedBox(height: 16),
                _SpendingRing(
                  ledger: ledger,
                  shares: sorted,
                  total: total,
                  onCategory: onCategory,
                ),
                if (sorted.isEmpty)
                  Padding(
                    padding: const .symmetric(vertical: 8),
                    child: Text(
                      context.l10n.yourFirstExpenseWillBringThisChart,
                      textAlign: .center,
                    ),
                  ),
              ],
            ),
          ),
          AppEmbeddedList<SpendingShare>(
            items: sorted,
            separatorBuilder: (context, index) => const Divider(
              indent: AppSpacing.lg * 2 + AppSizes.listLeadingSize,
              endIndent: AppSpacing.lg,
            ),
            itemBuilder: (context, share) => _SpendingCategoryTile(
              share: share,
              ledger: ledger,
              last: share == sorted.last,
              onTap: () => onCategory(share.categoryId),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpendingRing extends StatelessWidget {
  const _SpendingRing({
    required this.ledger,
    required this.shares,
    required this.total,
    required this.onCategory,
  });

  final Ledger ledger;
  final List<SpendingShare> shares;
  final int total;
  final ValueChanged<String> onCategory;

  @override
  Widget build(BuildContext context) {
    final amount = ledger.currency.format(total, context.localeName);
    final amountStyle = AppTypography.amountStyleFor(context)
        .copyWith(fontSize: 20, fontWeight: .w700);
    final measure = TextPainter(
      text: TextSpan(text: amount, style: amountStyle),
      textDirection: Directionality.of(context),
      textScaler: context.textScaler,
      maxLines: 1,
    )..layout();
    final amountBelow = measure.width > AppChartTokens.centerWidth;
    measure.dispose();
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Center(
          child: AppDonutChart(
            sections: List<AppDonutSection>.unmodifiable(
              shares.map(
                (share) => AppDonutSection(
                  share: total == 0 ? 0 : share.amount / total,
                  color: Color(ledger.category(share.categoryId).color),
                ),
              ),
            ),
            onSelected: (index) => onCategory(shares[index].categoryId),
            child: SizedBox(
              width: AppChartTokens.centerWidth,
              child: Column(
                mainAxisSize: .min,
                children: [
                  Text(
                    context.l10n.totalSpent,
                    textAlign: .center,
                    style: context.textTheme.labelSmall,
                  ),
                  if (!amountBelow) ...[
                    const SizedBox(height: AppSpacing.sm),
                    AppMoneyText(
                      amount,
                      textAlign: .center,
                      style: amountStyle,
                    ),
                  ],
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    context.l10n.categoriesCount(shares.length),
                    textAlign: .center,
                    style: context.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
        if (amountBelow) ...[
          const SizedBox(height: AppSpacing.md),
          AppMoneyText(amount, textAlign: .center, style: amountStyle),
        ],
      ],
    );
  }
}

class _SpendingCategoryTile extends StatelessWidget {
  const _SpendingCategoryTile({
    required this.share,
    required this.ledger,
    required this.last,
    required this.onTap,
  });

  final SpendingShare share;
  final Ledger ledger;
  final bool last;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final category = ledger.category(share.categoryId);
    final amount = ledger.currency.format(share.amount, context.localeName);
    final amountStyle = AppTypography.amountStyleFor(context);
    final percent = NumberFormat.decimalPercentPattern(
      locale: context.localeName,
      decimalDigits: 1,
    ).format(share.percentage / 100);
    return InkWell(
      onTap: onTap,
      borderRadius: .vertical(
        bottom: last ? const .circular(AppRadii.card) : .zero,
      ),
      child: Padding(
        padding: const .symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final measure = TextPainter(
              text: TextSpan(text: amount, style: amountStyle),
              textDirection: Directionality.of(context),
              textScaler: context.textScaler,
              maxLines: 1,
            )..layout();
            final amountBelow = measure.width > constraints.maxWidth * .4;
            measure.dispose();
            return Row(
              children: [
                CategoryAvatar(category),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        category.label(context.l10n),
                        style: context.textTheme.bodyLarge?.copyWith(
                          fontWeight: .w600,
                        ),
                      ),
                      if (amountBelow) ...[
                        const SizedBox(height: AppSpacing.xs),
                        AppMoneyText(amount, style: amountStyle),
                      ],
                      const SizedBox(height: AppSpacing.xs),
                      Text(percent, style: context.textTheme.bodySmall),
                    ],
                  ),
                ),
                if (!amountBelow) ...[
                  const SizedBox(width: AppSpacing.md),
                  AppMoneyText(amount, style: amountStyle),
                ],
                const SizedBox(width: AppSpacing.sm),
                const Icon(Icons.chevron_right_rounded, size: 20),
              ],
            );
          },
        ),
      ),
    );
  }
}
