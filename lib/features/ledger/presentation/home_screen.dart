import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/presentation/ledger_widgets.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:cashify/features/subscription/presentation/paywall_screen.dart';
import 'package:cashify/features/subscription/presentation/subscription_bloc.dart';
import 'package:cashify/shared/feedback/notice_text.dart';
import 'package:cashify/shared/localization.dart';
import 'package:cashify/shared/theme/app_tokens.dart';
import 'package:cashify/shared/ui_kit/animated_embedded_list.dart';
import 'package:cashify/shared/ui_kit/animated_empty_state.dart';
import 'package:cashify/shared/ui_kit/app_widgets.dart';
import 'package:cashify/shared/ui_kit/bottom_navigation_bar.dart';
import 'package:cashify/shared/ui_kit/premium_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/app_bloc.dart';
import '../../../app/presentation_effect.dart';
import '../../../core/diagnostics/app_logger.dart';
import '../../../core/platform/feature_discovery_preferences.dart';
import '../../../shared/theme/outlined_action_tokens.dart';
import '../../../shared/ui_kit/feature_discovery_overlay.dart';
import '../../settings/presentation/settings_view.dart';
import '../domain/ledger_repository.dart';
import 'analytics_bloc/analytics_bloc.dart';
import 'analytics_view.dart';
import 'budget_editor.dart';
import 'entry_editor.dart';
import 'history_section.dart';
import 'home_bloc/home_bloc.dart';
import 'overview_sections.dart';
import 'period_picker.dart';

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

  void _onAnalyticsEffect(BuildContext context, AnalyticsState state) {
    final effect = state.effect!;
    context.read<AnalyticsBloc>().add(AnalyticsEffectHandled(effect.id));

    if (effect is BudgetEditorRequestedEffect) {
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
        builder: (_) => BudgetEditor(
          ledger: state.ledger,
          month: effect.month,
          budget: effect.budget,
        ),
      );
    }
    if (effect is PaywallRequestedEffect) {
      showPremium(context, feature: effect.feature);
    }
    if (effect is NoticeEffect) {
      showAppMessage(context, noticeText(context, effect.notice));
    }
    if (effect is FailureEffect) {
      showAppMessage(context, friendlyError(context, effect.failure));
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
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
                message: context.l10n.discoveryAnalyticsMessage,
              ),
              AppFeatureDiscoveryStep(
                targetKey: _settingsKey,
                title: context.l10n.settings,
                message: context.l10n.discoverySettingsMessage,
              ),
            ],
            enabled:
                state.discovery == .eligible || state.discovery == .presented,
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
                              const AppBrandMark(),
                              const SizedBox(width: 10),
                              Expanded(
                                child: FittedBox(
                                  fit: .scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    context.l10n.appName.toLowerCase(),
                                    style: const TextStyle(
                                      fontSize: 25,
                                      fontWeight: .w800,
                                      letterSpacing: -1,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              if (tab != .settings)
                                BlocSelector<
                                  SubscriptionBloc,
                                  SubscriptionState,
                                  bool
                                >(
                                  selector: (state) => state.isPremium,
                                  builder: (context, isActive) =>
                                      AppPremiumBadge(
                                        isActive: isActive,
                                        onPressed: () => showPremium(context),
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
                            SummaryCards(
                              ledger: ledger,
                              summary: bloc.state.summary,
                            ),
                            const SizedBox(height: 16),
                            SpendingChart(
                              ledger: ledger,
                              summary: bloc.state.summary,
                              onCategory: drill,
                            ),
                            AppSectionTitle(
                              context.l10n.recentTransactions,
                              trailing: AppTextButton(
                                onPressed: () =>
                                    bloc.add(const HomeTabSelected(.history)),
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
