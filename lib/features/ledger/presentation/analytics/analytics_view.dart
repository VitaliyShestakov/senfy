import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/reports.dart';
import 'package:cashify/features/ledger/presentation/analytics/bloc/analytics_bloc.dart';
import 'package:cashify/features/ledger/presentation/shared/category_visuals.dart';
import 'package:cashify/features/ledger/presentation/shared/ledger_widgets.dart';
import 'package:cashify/features/ledger/presentation/shared/period_picker.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/formatting/formatters.dart';
import 'package:cashify/shared/theme/components/premium_glass_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:cashify/shared/ui_kit/buttons/app_text_button.dart';
import 'package:cashify/shared/ui_kit/buttons/premium_glass_button.dart';
import 'package:cashify/shared/ui_kit/feedback/app_empty_state.dart';
import 'package:cashify/shared/ui_kit/feedback/premium_spark.dart';
import 'package:cashify/shared/ui_kit/layout/app_card.dart';
import 'package:cashify/shared/ui_kit/layout/app_section_title.dart';
import 'package:cashify/shared/ui_kit/layout/embedded_list.dart';
import 'package:cashify/shared/ui_kit/layout/premium_panel.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class AnalyticsView extends StatelessWidget {
  const AnalyticsView({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<AnalyticsBloc, AnalyticsState>(
        builder: (context, state) => _AnalyticsContent(state: state),
      );
}

class _ComparisonSection extends StatelessWidget {
  const _ComparisonSection({
    required this.ledger,
    required this.comparison,
    required this.yearly,
  });

  final Ledger ledger;
  final PeriodComparison comparison;
  final bool yearly;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            context.l10n.comparedWithThePreviousPeriod,
            style: context.textTheme.titleMedium?.copyWith(fontWeight: .w700),
          ),
          const SizedBox(height: 4),
          Text(
            yearly
                ? '${comparison.previousPeriod.year}'
                : DateFormat.yMMMM(context.localeName)
                      .format(comparison.previousPeriod),
            style: context.textTheme.bodySmall,
          ),
          const SizedBox(height: 18),
          _ComparisonChangeRow(
            ledger: ledger,
            label: context.l10n.expenses,
            metric: comparison.expense,
          ),
          _ComparisonChangeRow(
            ledger: ledger,
            label: context.l10n.income,
            metric: comparison.income,
          ),
          if (comparison.categories.isNotEmpty) ...[
            const Divider(height: 30),
            Text(context.l10n.byCategory, style: context.textTheme.labelSmall),
            const SizedBox(height: 8),
            AppEmbeddedList<MapEntry<String, MetricChange>>(
              items: comparison.categories.entries,
              itemBuilder: (context, entry) => _ComparisonChangeRow(
                ledger: ledger,
                label: ledger.category(entry.key).label(context.l10n),
                metric: entry.value,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _AnnualChartSection extends StatelessWidget {
  const _AnnualChartSection({
    required this.ledger,
    required this.year,
    required this.monthly,
    required this.maxValue,
  });

  final Ledger ledger;
  final int year;
  final List<PeriodSummary> monthly;
  final double maxValue;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          Text('$year', style: const TextStyle(fontWeight: .w700)),
          const SizedBox(height: 16),
          SizedBox(
            height: 190,
            child: BarChart(
              BarChartData(
                maxY: maxValue * 1.15,
                minY: 0,
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      final month = monthly[group.x];
                      final amount = rodIndex == 0
                          ? month.income
                          : month.expense;
                      final label = DateFormat.MMM(context.localeName)
                          .format(DateTime(year, group.x + 1));
                      final value = ledger.currency.format(
                        amount,
                        context.localeName,
                      );
                      return BarTooltipItem(
                        '$label\n$value',
                        const TextStyle(
                          color: AppColors.onBrand,
                          fontWeight: .w600,
                        ),
                      );
                    },
                  ),
                ),
                borderData: FlBorderData(show: false),
                gridData: const FlGridData(show: false),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  leftTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      getTitlesWidget: (value, meta) => Padding(
                        padding: const .only(top: 8),
                        child: Text(
                          value.toInt() % 3 == 0
                              ? DateFormat.MMM(context.localeName)
                                    .format(DateTime(year, value.toInt() + 1))
                              : '',
                          style: context.textTheme.labelSmall,
                        ),
                      ),
                    ),
                  ),
                ),
                barGroups: [
                  ...List<BarChartGroupData>.generate(
                    12,
                    (i) => BarChartGroupData(
                      x: i,
                      barsSpace: 2,
                      barRods: [
                        BarChartRodData(
                          toY: monthly[i].income.toDouble(),
                          color: AppColors.brand,
                          width: 7,
                          borderRadius: .circular(3),
                        ),
                        BarChartRodData(
                          toY: monthly[i].expense.toDouble(),
                          color: AppColors.expense,
                          width: 7,
                          borderRadius: .circular(3),
                        ),
                      ],
                    ),
                    growable: false,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 20,
            children: [
              Text(
                '● ${context.l10n.income}',
                style: const TextStyle(color: AppColors.brand),
              ),
              Text(
                '● ${context.l10n.expenses}',
                style: const TextStyle(color: AppColors.expense),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BudgetCard extends StatelessWidget {
  const _BudgetCard({required this.ledger, required this.progress, this.onTap});

  final Ledger ledger;
  final BudgetProgress progress;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final budget = progress.budget;
    final spent = progress.spent;
    final ratio = progress.ratio;
    final color = switch (progress.level) {
      .exhausted => context.colors.expense,
      .warning => context.colors.warning,
      .normal => context.colors.income,
    };
    return InkWell(
      borderRadius: .circular(AppRadii.card),
      onTap: onTap,
      child: AppCard(
        child: Column(
          children: [
            Row(
              children: [
                CategoryAvatar(ledger.category(budget.categoryId)),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    ledger.category(budget.categoryId).label(context.l10n),
                    style: const TextStyle(fontWeight: .w600),
                  ),
                ),
                Text(
                  '${progress.percentage}%',
                  style: TextStyle(color: color, fontWeight: .bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: ratio.clamp(0, 1),
              color: color,
              backgroundColor: color.withValues(alpha: .12),
              minHeight: 7,
              borderRadius: .circular(8),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${ledger.currency.format(spent, context.localeName)} / ${ledger.currency.format(budget.amount, context.localeName)}',
                style: context.textTheme.bodySmall,
              ),
            ),
            const SizedBox(height: 6),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                ratio > 1
                    ? context.l10n.overBudgetBy(
                        (ledger.currency.format(
                          spent - budget.amount,
                          context.localeName,
                        )).toString(),
                      )
                    : context.l10n.left(
                        (ledger.currency.format(
                          progress.remaining,
                          context.localeName,
                        )).toString(),
                      ),
                style: TextStyle(color: color, fontWeight: .w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnalyticsPremiumPreview extends StatelessWidget {
  const _AnalyticsPremiumPreview({required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) => AppPremiumPanel(
    child: Column(
      crossAxisAlignment: .stretch,
      children: [
        Row(
          children: [
            AppPremiumSpark(
              color: AppPremiumGlassTokens.accentFor(context),
              size: AppPremiumGlassTokens.iconSizeFor(.badge),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                context.l10n.cashifyPremium,
                style: AppPremiumGlassTokens.eyebrowFor(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: '${context.l10n.analyticsPremiumTitle}\n'),
              TextSpan(
                text: context.l10n.analyticsPremiumTitleAccent,
                style: TextStyle(
                  color: AppPremiumGlassTokens.accentFor(context),
                ),
              ),
            ],
          ),
          style: AppPremiumGlassTokens.titleFor(context),
        ),
        const SizedBox(height: AppSpacing.xxl),
        AppEmbeddedList<({IconData icon, String title})>(
          items: <({IconData icon, String title})>[
            (
              icon: Icons.compare_arrows_rounded,
              title: context.l10n.analyticsComparisonTitle,
            ),
            (
              icon: Icons.trending_up_rounded,
              title: context.l10n.analyticsTrendsTitle,
            ),
            (
              icon: Icons.pie_chart_outline_rounded,
              title: context.l10n.categoryBudgets,
            ),
            (
              icon: Icons.layers_outlined,
              title: context.l10n.premiumCategoriesShortTitle,
            ),
            (icon: Icons.block_rounded, title: context.l10n.premiumAdFreeTitle),
          ],
          separatorBuilder: (context, index) =>
              const SizedBox(height: AppSpacing.sm),
          itemBuilder: (context, feature) => Row(
            children: [
              ExcludeSemantics(
                child: Container(
                  width: AppPremiumGlassTokens.featureTileSize,
                  height: AppPremiumGlassTokens.featureTileSize,
                  decoration: AppPremiumGlassTokens.featureTileFor(context),
                  child: Icon(
                    feature.icon,
                    size: AppPremiumGlassTokens.featureIconSize,
                    color: AppPremiumGlassTokens.accentFor(context),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  feature.title,
                  style: AppPremiumGlassTokens.featureFor(context),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),
        AppPremiumGlassButton(
          onPressed: onExplore,
          label: context.l10n.explorePremium,
          trailingIcon: Icons.arrow_forward_rounded,
        ),
      ],
    ),
  );
}

extension _MetricChangeFormatting on MetricChange {
  String deltaLabel(Currency currency, String locale) {
    final sign = delta > 0 ? '+' : '';
    final amount = currency.format(delta, locale);
    final percent = percentage;
    if (percent == null) {
      return '$sign$amount';
    }

    final formattedPercent = NumberFormat('0.0', locale).format(percent);
    return '$sign$amount ($sign$formattedPercent%)';
  }
}

class _AnalyticsContent extends StatelessWidget {
  const _AnalyticsContent({required this.state});

  final AnalyticsState state;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<AnalyticsBloc>();
    if (!state.isPremium) {
      final savedBudgets = state.savedBudgetGroups;
      return Column(
        crossAxisAlignment: .stretch,
        children: [
          _AnalyticsPremiumPreview(
            onExplore: () => bloc.add(const ComparisonAccessRequested()),
          ),
          if (savedBudgets.isNotEmpty) ...[
            AppSectionTitle(context.l10n.savedBudgets),
            Text(
              context.l10n.savedBudgetsReadOnly,
              style: context.textTheme.bodySmall,
            ),
            AppEmbeddedList(
              items: savedBudgets.entries,
              itemBuilder: (context, group) => Column(
                crossAxisAlignment: .stretch,
                children: [
                  Padding(
                    padding: const .symmetric(vertical: AppSpacing.md),
                    child: Text(
                      DateFormat.yMMMM(context.localeName).format(group.key),
                      style: context.textTheme.titleSmall,
                    ),
                  ),
                  AppEmbeddedList(
                    items: group.value,
                    itemBuilder: (context, progress) => Padding(
                      padding: const .only(bottom: AppSpacing.sm),
                      child: _BudgetCard(
                        ledger: state.ledger,
                        progress: progress,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      );
    }

    final budgets = state.budgetProgress;
    final budgetMonth = state.budgetMonth;
    return Column(
      crossAxisAlignment: .start,
      children: [
        PeriodPicker(
          period: state.period,
          yearly: state.yearly,
          onPeriod: (value) => bloc.add(AnalyticsPeriodSelected(value)),
          onYearly: (value) => bloc.add(AnalyticsPeriodModeSelected(value)),
        ),
        const SizedBox(height: AppSpacing.lg),
        if (state.partial)
          Padding(
            padding: const .only(bottom: 16),
            child: Row(
              children: [
                const Icon(
                  Icons.info_outline,
                  size: 18,
                  color: AppColors.brand,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    context.l10n.thisPeriodIsStillInProgress,
                    style: context.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        _ComparisonSection(
          ledger: state.ledger,
          comparison: state.comparison!,
          yearly: state.yearly,
        ),
        AppSectionTitle(context.l10n.yearAtAGlance),
        _AnnualChartSection(
          ledger: state.ledger,
          year: state.period.year,
          monthly: state.annual,
          maxValue: state.annualChartMax,
        ),
        AppSectionTitle(
          context.l10n.categoryBudgets,
          trailing: IconButton(
            tooltip: context.l10n.addBudget,
            icon: const Icon(Icons.add_circle_outline),
            onPressed: state.busy
                ? null
                : () => bloc.add(const BudgetEditorRequested(null)),
          ),
        ),
        Row(
          children: [
            IconButton(
              tooltip: context.l10n.previousMonth,
              onPressed:
                  state.busy ||
                      (budgetMonth.year <= 1900 && budgetMonth.month == 1)
                  ? null
                  : () => bloc.add(
                      BudgetMonthSelected(
                        DateTime(budgetMonth.year, budgetMonth.month - 1),
                      ),
                    ),
              icon: const Icon(Icons.chevron_left),
            ),
            Expanded(
              child: Text(
                DateFormat.yMMMM(context.localeName).format(budgetMonth),
                textAlign: .center,
                style: const TextStyle(fontWeight: .w600),
              ),
            ),
            IconButton(
              tooltip: context.l10n.nextMonth,
              onPressed:
                  state.busy ||
                      (budgetMonth.year >= 2200 && budgetMonth.month == 12)
                  ? null
                  : () => bloc.add(
                      BudgetMonthSelected(
                        DateTime(budgetMonth.year, budgetMonth.month + 1),
                      ),
                    ),
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (budgets.isEmpty)
          AppEmptyState(
            icon: Icons.pie_chart_outline,
            title: context.l10n.aPlanStartsHere,
            message: context.l10n.chooseACategoryAndAMonthlySpending,
            action: AppPrimaryButton(
              onPressed: state.busy
                  ? null
                  : () => bloc.add(const BudgetEditorRequested(null)),
              child: Text(context.l10n.createBudget),
            ),
          ),
        AppEmbeddedList(
          items: budgets,
          itemBuilder: (context, progress) => Column(
            crossAxisAlignment: .stretch,
            children: [
              const SizedBox(height: 10),
              _BudgetCard(
                ledger: state.ledger,
                progress: progress,
                onTap: state.busy
                    ? null
                    : () => bloc.add(BudgetEditorRequested(progress.budget)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.centerLeft,
          child: AppTextButton.icon(
            onPressed: state.busy
                ? null
                : () => bloc.add(const PreviousBudgetsCopyRequested()),
            icon: const Icon(Icons.copy_outlined, size: 18),
            label: Text(context.l10n.copyPreviousMonth),
          ),
        ),
      ],
    );
  }
}

class _ComparisonChangeRow extends StatelessWidget {
  const _ComparisonChangeRow({
    required this.ledger,
    required this.label,
    required this.metric,
  });

  final Ledger ledger;
  final String label;

  final MetricChange metric;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .symmetric(vertical: 10),
    child: Row(
      children: [
        Expanded(child: Text(label)),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: .end,
            children: [
              Text(
                ledger.currency.format(metric.current, context.localeName),
                textAlign: .right,
                style: const TextStyle(fontWeight: .w700),
              ),
              Text(
                metric.deltaLabel(ledger.currency, context.localeName),
                textAlign: .right,
                style: context.textTheme.bodySmall,
              ),
              if (metric.percentage == null)
                Text(
                  context.l10n.noPreviousAmount,
                  textAlign: .right,
                  style: context.textTheme.labelSmall,
                ),
            ],
          ),
        ),
      ],
    ),
  );
}
