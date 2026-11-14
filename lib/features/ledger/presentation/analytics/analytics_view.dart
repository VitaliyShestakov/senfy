import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/features/ledger/domain/reports.dart';
import 'package:senfy/features/ledger/presentation/analytics/bloc/analytics_bloc.dart';
import 'package:senfy/features/ledger/presentation/analytics/theme/analytics_tokens.dart';
import 'package:senfy/features/ledger/presentation/home/bloc/home_bloc.dart';
import 'package:senfy/features/ledger/presentation/shared/category_visuals.dart';
import 'package:senfy/features/ledger/presentation/shared/ledger_widgets.dart';
import 'package:senfy/features/ledger/presentation/shared/period_picker.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/formatting/formatters.dart';
import 'package:senfy/shared/theme/components/chart_tokens.dart';
import 'package:senfy/shared/theme/components/outlined_action_tokens.dart';
import 'package:senfy/shared/theme/components/premium_glass_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_typography.dart';
import 'package:senfy/shared/ui_kit/buttons/app_secondary_button.dart';
import 'package:senfy/shared/ui_kit/buttons/app_text_button.dart';
import 'package:senfy/shared/ui_kit/buttons/premium_glass_button.dart';
import 'package:senfy/shared/ui_kit/charts/donut_chart.dart';
import 'package:senfy/shared/ui_kit/feedback/app_empty_state.dart';
import 'package:senfy/shared/ui_kit/layout/app_card.dart';
import 'package:senfy/shared/ui_kit/layout/app_money_text.dart';
import 'package:senfy/shared/ui_kit/layout/app_section_title.dart';
import 'package:senfy/shared/ui_kit/layout/embedded_list.dart';
import 'package:senfy/shared/ui_kit/layout/premium_panel.dart';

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
    required this.period,
    required this.yearly,
  });

  final Ledger ledger;
  final PeriodComparison comparison;
  final DateTime period;
  final bool yearly;

  @override
  Widget build(BuildContext context) {
    final format = yearly
        ? DateFormat.y(context.localeName)
        : DateFormat.yMMM(context.localeName);
    final currentPeriod = format.format(period);
    final previousPeriod = format.format(comparison.previousPeriod);
    final balance = comparison.income.current - comparison.expense.current;
    return AppCard(
      padding: const .all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Text(
            context.l10n.comparedWithThePreviousPeriod,
            style: AppAnalyticsTokens.titleFor(context),
          ),
          const SizedBox(height: AppSpacing.xxl),
          _MetricTile(
            ledger: ledger,
            metric: comparison.expense,
            type: .expense,
            currentPeriod: currentPeriod,
            previousPeriod: previousPeriod,
          ),
          const Divider(height: AppSpacing.section),
          _MetricTile(
            ledger: ledger,
            metric: comparison.income,
            type: .income,
            currentPeriod: currentPeriod,
            previousPeriod: previousPeriod,
          ),
          const SizedBox(height: AppSpacing.xl),
          DecoratedBox(
            decoration: AppAnalyticsTokens.balanceSummaryFor(context, balance),
            child: Padding(
              padding: const .all(AppSpacing.md),
              child: Wrap(
                alignment: .spaceBetween,
                crossAxisAlignment: .center,
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.sm,
                children: [
                  Text(
                    context.l10n.remainingThisPeriod,
                    style: AppAnalyticsTokens.detailFor(context),
                  ),
                  AppMoneyText(
                    ledger.currency.format(balance, context.localeName),
                    style: AppAnalyticsTokens.balanceAmountFor(
                      context,
                      balance,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.ledger,
    required this.metric,
    required this.type,
    required this.currentPeriod,
    required this.previousPeriod,
  });

  final Ledger ledger;
  final MetricChange metric;
  final EntryType type;
  final String currentPeriod;
  final String previousPeriod;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: .stretch,
    children: [
      Row(
        children: [
          ExcludeSemantics(
            child: DecoratedBox(
              decoration: AppAnalyticsTokens.metricIconFor(context, type),
              child: Padding(
                padding: const .all(AppSpacing.sm),
                child: Icon(
                  switch (type) {
                    .expense => Icons.north_east_rounded,
                    .income => Icons.south_west_rounded,
                  },
                  size: AppAnalyticsTokens.metricIconSize,
                  color: AppAnalyticsTokens.metricColorFor(context, type),
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(switch (type) {
              .expense => context.l10n.expenses,
              .income => context.l10n.income,
            }, style: AppAnalyticsTokens.titleFor(context)),
          ),
        ],
      ),
      const SizedBox(height: AppSpacing.md),
      LayoutBuilder(
        builder: (context, constraints) {
          final currentAmount = ledger.currency.format(
            metric.current,
            context.localeName,
          );
          final previousAmount = ledger.currency.format(
            metric.previous,
            context.localeName,
          );
          final currentStyle = AppAnalyticsTokens.comparisonAmountFor(
            context,
            type: type,
          );
          final previousStyle = AppAnalyticsTokens.comparisonPreviousAmountFor(
            context,
          );
          final current = _ComparisonPeriodAmount(
            period: currentPeriod,
            accessibilityLabel: context.l10n.currentPeriod,
            amount: currentAmount,
            style: currentStyle,
          );
          final previous = _ComparisonPeriodAmount(
            period: previousPeriod,
            accessibilityLabel: context.l10n.previousPeriod,
            amount: previousAmount,
            style: previousStyle,
          );
          final columnWidth = (constraints.maxWidth - AppSpacing.xxl) / 2;
          var stack = false;
          for (final value in <(String, TextStyle)>[
            (currentAmount, currentStyle),
            (previousAmount, previousStyle),
            (currentPeriod, AppAnalyticsTokens.detailFor(context)),
            (previousPeriod, AppAnalyticsTokens.detailFor(context)),
          ]) {
            final painter = TextPainter(
              text: TextSpan(text: value.$1, style: value.$2),
              textDirection: Directionality.of(context),
              textScaler: context.textScaler,
            )..layout();
            stack = stack || painter.width > columnWidth;
            painter.dispose();
          }
          if (stack) {
            return Column(
              crossAxisAlignment: .stretch,
              children: [
                current,
                const SizedBox(height: AppSpacing.md),
                previous,
              ],
            );
          }
          return Row(
            crossAxisAlignment: .start,
            children: [
              Expanded(child: current),
              const SizedBox(width: AppSpacing.xxl),
              Expanded(child: previous),
            ],
          );
        },
      ),
      const SizedBox(height: AppSpacing.md),
      _MetricDelta(
        ledger: ledger,
        metric: metric,
        type: type,
        separatePercentage: true,
      ),
    ],
  );
}

class _ComparisonPeriodAmount extends StatelessWidget {
  const _ComparisonPeriodAmount({
    required this.period,
    required this.accessibilityLabel,
    required this.amount,
    required this.style,
  });

  final String period;
  final String accessibilityLabel;
  final String amount;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => Semantics(
    label: '$accessibilityLabel: $period, $amount',
    excludeSemantics: true,
    child: Column(
      crossAxisAlignment: .start,
      children: [
        Text(period, style: AppAnalyticsTokens.detailFor(context)),
        const SizedBox(height: AppSpacing.xs),
        AppMoneyText(amount, style: style),
      ],
    ),
  );
}

class _MetricDelta extends StatelessWidget {
  const _MetricDelta({
    required this.ledger,
    required this.metric,
    required this.type,
    this.separatePercentage = false,
  });

  final Ledger ledger;
  final MetricChange metric;
  final EntryType type;
  final bool separatePercentage;

  @override
  Widget build(BuildContext context) {
    final hasPrevious = metric.previous != 0;
    final color = AppAnalyticsTokens.changeColorFor(
      context,
      type: type,
      delta: metric.delta,
      hasPrevious: hasPrevious,
    );
    final String label;
    final IconData icon;
    String? percentage;
    if (metric.delta == 0) {
      label = context.l10n.analyticsAmountUnchanged;
      icon = Icons.horizontal_rule_rounded;
    } else if (!hasPrevious) {
      label = switch (type) {
        .expense => context.l10n.analyticsNoPreviousExpenses,
        .income => context.l10n.analyticsNoPreviousIncome,
      };
      icon = Icons.info_outline_rounded;
    } else {
      final amount = ledger.currency.format(
        metric.delta.abs(),
        context.localeName,
      );
      final description = metric.delta > 0
          ? context.l10n.analyticsAmountIncreased(amount)
          : context.l10n.analyticsAmountDecreased(amount);
      percentage = NumberFormat.decimalPercentPattern(
        locale: context.localeName,
        decimalDigits: 1,
      ).format(metric.percentage!.abs() / 100);
      label = separatePercentage ? description : '$description · $percentage';
      if (separatePercentage) {
        percentage = '${metric.delta > 0 ? '+' : '−'}$percentage';
      }
      icon = metric.delta > 0
          ? Icons.trending_up_rounded
          : Icons.trending_down_rounded;
    }
    return Row(
      children: [
        ExcludeSemantics(
          child: Icon(icon, size: AppAnalyticsTokens.iconSize, color: color),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: separatePercentage && percentage != null
              ? Wrap(
                  alignment: .spaceBetween,
                  crossAxisAlignment: .center,
                  spacing: AppSpacing.md,
                  runSpacing: AppSpacing.xs,
                  children: [
                    Text(
                      label,
                      style: AppAnalyticsTokens.changeFor(context, color),
                    ),
                    Text(
                      percentage,
                      style: AppAnalyticsTokens.changeFor(context, color),
                    ),
                  ],
                )
              : Text(
                  label,
                  style: AppAnalyticsTokens.changeFor(context, color),
                ),
        ),
      ],
    );
  }
}

class _CategoryComparisonSection extends StatelessWidget {
  const _CategoryComparisonSection({
    required this.ledger,
    required this.comparison,
    required this.period,
    required this.yearly,
  });

  final Ledger ledger;
  final PeriodComparison comparison;
  final DateTime period;
  final bool yearly;

  @override
  Widget build(BuildContext context) {
    final entries = comparison.categories.entries.toList(growable: false)
      ..sort((first, second) {
        final amount = second.value.current.compareTo(first.value.current);
        return amount == 0 ? first.key.compareTo(second.key) : amount;
      });
    final format = yearly
        ? DateFormat.y(context.localeName)
        : DateFormat.yMMM(context.localeName);
    final currentPeriod = format.format(period);
    final previousPeriod = format.format(comparison.previousPeriod);
    return AppCard(
      padding: .zero,
      child: AppEmbeddedList<MapEntry<String, MetricChange>>(
        items: entries,
        separatorBuilder: (context, index) => const Divider(
          height: 1,
          indent: AppSpacing.lg,
          endIndent: AppSpacing.lg,
        ),
        itemBuilder: (context, entry) => _CategoryComparisonRow(
          ledger: ledger,
          category: ledger.category(entry.key),
          metric: entry.value,
          currentPeriod: currentPeriod,
          previousPeriod: previousPeriod,
        ),
      ),
    );
  }
}

class _CategoryComparisonRow extends StatelessWidget {
  const _CategoryComparisonRow({
    required this.ledger,
    required this.category,
    required this.metric,
    required this.currentPeriod,
    required this.previousPeriod,
  });

  final Ledger ledger;
  final Category category;
  final MetricChange metric;
  final String currentPeriod;
  final String previousPeriod;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .all(AppSpacing.lg),
    child: Column(
      crossAxisAlignment: .stretch,
      children: [
        Row(
          children: [
            ExcludeSemantics(
              child: CategoryAvatar(
                category,
                size: AppAnalyticsTokens.categoryAvatarSize,
                iconSize: AppAnalyticsTokens.iconSize,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                category.label(context.l10n),
                style: AppAnalyticsTokens.titleFor(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        _CategoryPeriodValue(
          label: currentPeriod,
          accessibilityLabel: context.l10n.currentPeriod,
          amount: ledger.currency.format(metric.current, context.localeName),
          style: AppAnalyticsTokens.categoryCurrentAmountFor(context),
        ),
        const SizedBox(height: AppSpacing.sm),
        _CategoryPeriodValue(
          label: previousPeriod,
          accessibilityLabel: context.l10n.previousPeriod,
          amount: ledger.currency.format(metric.previous, context.localeName),
          style: AppAnalyticsTokens.categoryPreviousAmountFor(context),
        ),
        const SizedBox(height: AppSpacing.md),
        _MetricDelta(ledger: ledger, metric: metric, type: .expense),
      ],
    ),
  );
}

class _CategoryPeriodValue extends StatelessWidget {
  const _CategoryPeriodValue({
    required this.label,
    required this.accessibilityLabel,
    required this.amount,
    required this.style,
  });

  final String label;
  final String accessibilityLabel;
  final String amount;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => Semantics(
    label: '$accessibilityLabel · $label · $amount',
    excludeSemantics: true,
    child: Wrap(
      alignment: .spaceBetween,
      crossAxisAlignment: .center,
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.xs,
      children: [
        Text(label, style: AppAnalyticsTokens.detailFor(context)),
        AppMoneyText(amount, style: style),
      ],
    ),
  );
}

class _AnnualChartSection extends StatelessWidget {
  const _AnnualChartSection({
    required this.ledger,
    required this.year,
    required this.monthly,
  });

  final Ledger ledger;
  final int year;
  final List<PeriodSummary> monthly;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const .all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '$year',
                  style: AppAnalyticsTokens.titleFor(context),
                ),
              ),
              Text(
                ledger.currency.code,
                style: AppAnalyticsTokens.detailFor(context),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.lg,
            runSpacing: AppSpacing.sm,
            children: [
              _ChartLegend(
                color: context.colors.income,
                label: context.l10n.income,
              ),
              _ChartLegend(
                color: context.colors.expense,
                label: context.l10n.expenses,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          if (monthly.every((month) => month.income == 0 && month.expense == 0))
            Padding(
              padding: const .symmetric(vertical: AppSpacing.section),
              child: Column(
                children: [
                  Icon(
                    Icons.bar_chart_rounded,
                    size: AppSizes.listLeadingSize,
                    color: context.colorScheme.outline,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    context.l10n.nothingHereYet,
                    style: context.textTheme.titleSmall,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    context.l10n.addYourFirstExpenseOrIncomeTo,
                    textAlign: .center,
                    style: AppAnalyticsTokens.detailFor(context),
                  ),
                ],
              ),
            )
          else
            _AnnualBarChart(ledger: ledger, year: year, monthly: monthly),
        ],
      ),
    );
  }
}

class _AnnualBarChart extends StatelessWidget {
  const _AnnualBarChart({
    required this.ledger,
    required this.year,
    required this.monthly,
  });

  final Ledger ledger;
  final int year;
  final List<PeriodSummary> monthly;

  @override
  Widget build(BuildContext context) {
    final maxValue = monthly.fold<double>(
      1,
      (value, month) =>
          math.max(value, math.max(month.income, month.expense).toDouble()),
    );
    final rawInterval = maxValue / AppAnalyticsTokens.chartTargetIntervals;
    final magnitude = math
        .pow(10, (math.log(rawInterval) / math.ln10).floor())
        .toDouble();
    final normalized = rawInterval / magnitude;
    final step = switch (normalized) {
      <= 1 => 1.0,
      <= 2 => 2.0,
      <= 2.5 => 2.5,
      <= 5 => 5.0,
      _ => 10.0,
    };
    // Keep ticks in whole minor units, including very small currency amounts.
    final interval = math.max(1.0, step * magnitude).ceilToDouble();
    final intervals = (maxValue * 1.05 / interval).ceil();
    final maxY = interval * intervals;
    final divisor = math.pow(10, ledger.currency.digits);
    final axisFormat = NumberFormat.compact(locale: context.localeName);
    final axisLabels = List<String>.generate(
      intervals + 1,
      (index) => axisFormat.format(index * interval / divisor),
      growable: false,
    );
    final monthFormat = DateFormat.MMM(context.localeName);
    final monthLabels = List<String>.generate(
      12,
      (index) => monthFormat.format(DateTime(year, index + 1)),
      growable: false,
    );
    final labelStyle = AppAnalyticsTokens.chartLabelFor(context);
    final axisMetrics = _ChartLabelMetrics.measure(
      context,
      axisLabels,
      labelStyle,
    );
    final monthMetrics = _ChartLabelMetrics.measure(
      context,
      monthLabels,
      labelStyle,
    );
    final axisWidth = axisMetrics.width.ceilToDouble() + AppSpacing.md;
    return LayoutBuilder(
      builder: (context, constraints) {
        final plotWidth = math.max(1.0, constraints.maxWidth - axisWidth);
        final groupWidth = plotWidth / 12;
        final monthStride = math.max(
          1,
          ((monthMetrics.width + AppSpacing.sm) / groupWidth).ceil(),
        );
        final rodWidth = math.min(
          AppAnalyticsTokens.chartBarWidth,
          groupWidth / 3,
        );
        return SizedBox(
          height:
              AppAnalyticsTokens.chartHeight *
              context.textScaler.scale(12) /
              12,
          child: BarChart(
            BarChartData(
              maxY: maxY,
              minY: 0,
              alignment: .spaceAround,
              barTouchData: BarTouchData(
                touchTooltipData: BarTouchTooltipData(
                  fitInsideHorizontally: true,
                  fitInsideVertically: true,
                  tooltipBorderRadius: .circular(AppRadii.control),
                  maxContentWidth: math.max(
                    40,
                    math.min(240, plotWidth - AppSpacing.xxl),
                  ),
                  getTooltipColor: (_) => context.colorScheme.inverseSurface,
                  getTooltipItem: (group, groupIndex, rod, rodIndex) {
                    final month = monthly[group.x];
                    final amount = rodIndex == 0 ? month.income : month.expense;
                    final type = rodIndex == 0
                        ? context.l10n.income
                        : context.l10n.expenses;
                    return BarTooltipItem(
                      '${monthLabels[group.x]} · $type\n${ledger.currency.format(amount, context.localeName)}',
                      AppAnalyticsTokens.chartTooltipFor(context),
                    );
                  },
                ),
              ),
              borderData: FlBorderData(show: false),
              gridData: FlGridData(
                drawVerticalLine: false,
                horizontalInterval: interval,
                getDrawingHorizontalLine: (value) => FlLine(
                  color: AppAnalyticsTokens.gridColorFor(context),
                  strokeWidth: 1,
                  dashArray: value == 0 ? null : const [3, 5],
                ),
              ),
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: axisWidth,
                    interval: interval,
                    getTitlesWidget: (value, meta) => SideTitleWidget(
                      meta: meta,
                      space: AppSpacing.md,
                      fitInside: SideTitleFitInsideData.fromTitleMeta(
                        meta,
                        distanceFromEdge: 0,
                      ),
                      child: Text(
                        axisFormat.format(value / divisor),
                        maxLines: 1,
                        softWrap: false,
                        style: labelStyle,
                      ),
                    ),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: monthMetrics.height + AppSpacing.lg,
                    getTitlesWidget: (value, meta) {
                      final index = value.toInt();
                      final show =
                          index == 11 ||
                          (index % monthStride == 0 &&
                              (11 - index) * groupWidth >=
                                  monthMetrics.width + AppSpacing.sm);
                      if (!show) {
                        return const SizedBox.shrink();
                      }
                      return SideTitleWidget(
                        meta: meta,
                        fitInside: SideTitleFitInsideData.fromTitleMeta(
                          meta,
                          distanceFromEdge: 0,
                        ),
                        child: Text(
                          monthLabels[index],
                          maxLines: 1,
                          softWrap: false,
                          style: labelStyle,
                        ),
                      );
                    },
                  ),
                ),
              ),
              barGroups: List<BarChartGroupData>.generate(
                12,
                (index) => BarChartGroupData(
                  x: index,
                  barsSpace: math.min(
                    AppAnalyticsTokens.chartBarsGap,
                    groupWidth * .16,
                  ),
                  barRods: [
                    BarChartRodData(
                      toY: monthly[index].income.toDouble(),
                      color: context.colors.income,
                      width: rodWidth,
                      borderRadius: const .vertical(top: .circular(4)),
                    ),
                    BarChartRodData(
                      toY: monthly[index].expense.toDouble(),
                      color: context.colors.expense,
                      width: rodWidth,
                      borderRadius: const .vertical(top: .circular(4)),
                    ),
                  ],
                ),
                growable: false,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ChartLabelMetrics {
  const _ChartLabelMetrics({required this.width, required this.height});

  factory _ChartLabelMetrics.measure(
    BuildContext context,
    List<String> labels,
    TextStyle style,
  ) {
    var width = 0.0;
    var height = 0.0;
    for (final label in labels) {
      final painter = TextPainter(
        text: TextSpan(text: label, style: style),
        textDirection: Directionality.of(context),
        textScaler: context.textScaler,
        maxLines: 1,
      )..layout();
      width = math.max(width, painter.width);
      height = math.max(height, painter.height);
      painter.dispose();
    }
    return .new(width: width, height: height);
  }

  final double width;
  final double height;
}

class _ChartLegend extends StatelessWidget {
  const _ChartLegend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: .min,
    children: [
      DecoratedBox(
        decoration: BoxDecoration(color: color, shape: .circle),
        child: const SizedBox.square(dimension: AppSpacing.sm),
      ),
      const SizedBox(width: AppSpacing.sm),
      Flexible(
        child: Text(label, style: AppAnalyticsTokens.detailFor(context)),
      ),
    ],
  );
}

class _BudgetCard extends StatelessWidget {
  const _BudgetCard({required this.ledger, required this.progress, this.onTap});

  final Ledger ledger;
  final BudgetProgress progress;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final budget = progress.budget;
    final ratio = progress.ratio;
    final color = switch (progress.level) {
      .exhausted => context.colors.expense,
      .warning => context.colors.warning,
      .normal => context.colors.income,
    };
    return AppCard(
      padding: .zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: .circular(AppRadii.card),
        child: Padding(
          padding: const .all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              Row(
                children: [
                  CategoryAvatar(ledger.category(budget.categoryId)),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      ledger.category(budget.categoryId).label(context.l10n),
                      style: context.textTheme.titleSmall,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: DecoratedBox(
                        decoration: AppAnalyticsTokens.changeSurfaceFor(color),
                        child: Padding(
                          padding: const .symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: AppSpacing.xs,
                          ),
                          child: Text(
                            '${progress.percentage}%',
                            style: AppAnalyticsTokens.changeFor(context, color),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (onTap != null) ...[
                    const SizedBox(width: AppSpacing.xs),
                    Icon(
                      Icons.chevron_right_rounded,
                      size: AppAnalyticsTokens.iconSize,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ],
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              AppMoneyText(
                ledger.currency.format(progress.spent, context.localeName),
                style: AppAnalyticsTokens.amountFor(context),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${context.l10n.budget} · ${ledger.currency.format(budget.amount, context.localeName)}',
                style: AppAnalyticsTokens.detailFor(context),
              ),
              const SizedBox(height: AppSpacing.md),
              LinearProgressIndicator(
                value: ratio.clamp(0, 1),
                color: color,
                backgroundColor: color.withValues(alpha: .12),
                minHeight: AppAnalyticsTokens.progressHeight,
                borderRadius: .circular(AppRadii.control),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                ratio > 1
                    ? context.l10n.overBudgetBy(
                        ledger.currency.format(
                          progress.spent - budget.amount,
                          context.localeName,
                        ),
                      )
                    : context.l10n.left(
                        ledger.currency.format(
                          progress.remaining,
                          context.localeName,
                        ),
                      ),
                style: AppAnalyticsTokens.changeFor(context, color),
              ),
            ],
          ),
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
            Icon(
              Icons.diamond_outlined,
              color: AppPremiumGlassTokens.accentFor(context),
              size: AppPremiumGlassTokens.iconSizeFor(.badge),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                context.l10n.senfyPremium,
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

class _AnalyticsContent extends StatelessWidget {
  const _AnalyticsContent({required this.state});

  final AnalyticsState state;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: .stretch,
    children: [
      _RecordedOverview(state: state),
      const SizedBox(height: AppSpacing.xl),
      if (state.isPremium)
        _PremiumAnalyticsContent(state: state)
      else
        _FreeAnalyticsContent(state: state),
    ],
  );
}

class _FreeAnalyticsContent extends StatelessWidget {
  const _FreeAnalyticsContent({required this.state});

  final AnalyticsState state;

  @override
  Widget build(BuildContext context) {
    final savedBudgets = state.savedBudgetGroups;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        _AnalyticsPremiumPreview(
          onExplore: () => context.read<AnalyticsBloc>().add(
            const ComparisonAccessRequested(),
          ),
        ),
        if (savedBudgets.isNotEmpty) ...[
          AppSectionTitle(context.l10n.savedBudgets),
          Text(
            context.l10n.savedBudgetsReadOnly,
            style: AppAnalyticsTokens.detailFor(context),
          ),
          AppEmbeddedList<MapEntry<DateTime, List<BudgetProgress>>>(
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
                AppEmbeddedList<BudgetProgress>(
                  items: group.value,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (context, progress) =>
                      _BudgetCard(ledger: state.ledger, progress: progress),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _PremiumAnalyticsContent extends StatelessWidget {
  const _PremiumAnalyticsContent({required this.state});

  final AnalyticsState state;

  @override
  Widget build(BuildContext context) {
    final comparison = state.comparison!;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        if (state.partial) ...[
          const _IncompletePeriodNote(),
          const SizedBox(height: AppSpacing.md),
        ],
        _ComparisonSection(
          ledger: state.ledger,
          comparison: comparison,
          period: state.period,
          yearly: state.yearly,
        ),
        if (comparison.categories.isNotEmpty) ...[
          AppSectionTitle(
            context.l10n.byCategory,
            style: AppTypography.compactSectionTitleFor(context),
          ),
          _CategoryComparisonSection(
            ledger: state.ledger,
            comparison: comparison,
            period: state.period,
            yearly: state.yearly,
          ),
        ],
        AppSectionTitle(
          context.l10n.yearAtAGlance,
          style: AppTypography.compactSectionTitleFor(context),
        ),
        _AnnualChartSection(
          ledger: state.ledger,
          year: state.period.year,
          monthly: state.annual,
        ),
        _BudgetsSection(state: state),
      ],
    );
  }
}

class _IncompletePeriodNote extends StatelessWidget {
  const _IncompletePeriodNote();

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: .start,
    children: [
      Icon(
        Icons.schedule_rounded,
        size: AppAnalyticsTokens.iconSize,
        color: context.colorScheme.onSurfaceVariant,
      ),
      const SizedBox(width: AppSpacing.sm),
      Expanded(
        child: Text(
          context.l10n.thisPeriodIsStillInProgress,
          style: AppAnalyticsTokens.detailFor(context),
        ),
      ),
    ],
  );
}

class _BudgetsSection extends StatelessWidget {
  const _BudgetsSection({required this.state});

  final AnalyticsState state;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<AnalyticsBloc>();
    final budgets = state.budgetProgress;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        AppSectionTitle(
          context.l10n.categoryBudgets,
          style: AppTypography.compactSectionTitleFor(context),
          trailing: Padding(
            padding: const EdgeInsetsDirectional.only(start: AppSpacing.md),
            child: Tooltip(
              message: context.l10n.addBudget,
              child: AppSecondaryButton(
                style: AppAnalyticsTokens.addBudgetStyleFor(context),
                onPressed: state.busy
                    ? null
                    : () => bloc.add(const BudgetEditorRequested(null)),
                child: Text(context.l10n.addBudgetShort),
              ),
            ),
          ),
        ),
        _BudgetMonthPicker(
          month: state.budgetMonth,
          busy: state.busy,
          onSelected: (month) => bloc.add(BudgetMonthSelected(month)),
        ),
        const SizedBox(height: AppSpacing.md),
        if (budgets.isEmpty)
          AppEmptyState(
            icon: Icons.donut_large_rounded,
            title: context.l10n.aPlanStartsHere,
            message: context.l10n.chooseACategoryAndAMonthlySpending,
            action: AppSecondaryButton.icon(
              onPressed: state.busy
                  ? null
                  : () => bloc.add(const BudgetEditorRequested(null)),
              style: AppOutlinedActionTokens.styleFor(context),
              icon: const Icon(Icons.add_rounded),
              label: Text(context.l10n.createBudget),
            ),
          )
        else
          AppEmbeddedList<BudgetProgress>(
            items: budgets,
            separatorBuilder: (context, index) =>
                const SizedBox(height: AppSpacing.md),
            itemBuilder: (context, progress) => _BudgetCard(
              ledger: state.ledger,
              progress: progress,
              onTap: state.busy
                  ? null
                  : () => bloc.add(BudgetEditorRequested(progress.budget)),
            ),
          ),
        const SizedBox(height: AppSpacing.sm),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppTextButton.icon(
            onPressed: state.busy
                ? null
                : () => bloc.add(const PreviousBudgetsCopyRequested()),
            icon: const Icon(
              Icons.copy_outlined,
              size: AppAnalyticsTokens.iconSize,
            ),
            label: Text(context.l10n.copyPreviousMonth),
          ),
        ),
      ],
    );
  }
}

class _BudgetMonthPicker extends StatelessWidget {
  const _BudgetMonthPicker({
    required this.month,
    required this.busy,
    required this.onSelected,
  });

  final DateTime month;
  final bool busy;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const .symmetric(
      horizontal: AppSpacing.sm,
      vertical: AppSpacing.xs,
    ),
    child: Row(
      children: [
        IconButton(
          tooltip: context.l10n.previousMonth,
          onPressed: busy || (month.year <= 1900 && month.month == 1)
              ? null
              : () => onSelected(DateTime(month.year, month.month - 1)),
          icon: const Icon(Icons.chevron_left_rounded),
        ),
        Expanded(
          child: Text(
            DateFormat.yMMMM(context.localeName).format(month),
            textAlign: .center,
            style: context.textTheme.titleSmall,
          ),
        ),
        IconButton(
          tooltip: context.l10n.nextMonth,
          onPressed: busy || (month.year >= 2200 && month.month == 12)
              ? null
              : () => onSelected(DateTime(month.year, month.month + 1)),
          icon: const Icon(Icons.chevron_right_rounded),
        ),
      ],
    ),
  );
}

class _RecordedOverview extends StatelessWidget {
  const _RecordedOverview({required this.state});

  final AnalyticsState state;

  @override
  Widget build(BuildContext context) {
    final home = context.watch<HomeBloc>();
    final ledger = state.ledger;
    final period = state.isPremium
        ? state.period
        : home.state.overviewPeriod.date;
    final yearly = state.isPremium
        ? state.yearly
        : home.state.overviewPeriod.yearly;
    final summary = PeriodSummary(ledger.inPeriod(period, yearly));
    final formatter = yearly
        ? DateFormat.y(context.localeName)
        : DateFormat.yMMMM(context.localeName);
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        PeriodPicker(
          period: period,
          yearly: yearly,
          onPeriod: (value) {
            if (state.isPremium) {
              context.read<AnalyticsBloc>().add(AnalyticsPeriodSelected(value));
            } else {
              home.add(HomePeriodSelected(value, tab: .overview));
            }
          },
          onYearly: (value) {
            if (state.isPremium) {
              context.read<AnalyticsBloc>().add(
                AnalyticsPeriodModeSelected(value),
              );
            } else {
              home.add(HomePeriodModeSelected(value, tab: .overview));
            }
          },
        ),
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              Text(
                formatter.format(period),
                style: context.textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(context.l10n.income, style: context.textTheme.bodySmall),
              AppMoneyText(
                ledger.currency.format(summary.income, context.localeName),
                style: context.textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(context.l10n.expenses, style: context.textTheme.bodySmall),
              AppMoneyText(
                ledger.currency.format(summary.expense, context.localeName),
                style: context.textTheme.headlineSmall,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        _SpendingChart(
          ledger: ledger,
          summary: summary,
          onCategory: (category) {
            home.add(HomePeriodSelected(period, tab: .overview));
            home.add(HomePeriodModeSelected(yearly, tab: .overview));
            home.add(HomeCategoryDrilledDown(category));
          },
        ),
      ],
    );
  }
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
