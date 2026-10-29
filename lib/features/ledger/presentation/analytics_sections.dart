import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../shared/formatting/formatters.dart';
import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../domain/ledger.dart';
import '../domain/reports.dart';
import 'category_visuals.dart';
import 'ledger_widgets.dart';
import 'report_formatters.dart';

class ComparisonSection extends StatelessWidget {
  const ComparisonSection({
    super.key,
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
          _changeRow(context, context.l10n.expenses, comparison.expense),
          _changeRow(context, context.l10n.income, comparison.income),
          if (comparison.categories.isNotEmpty) ...[
            const Divider(height: 30),
            Text(context.l10n.byCategory, style: context.textTheme.labelSmall),
            const SizedBox(height: 8),
            ...List.generate((comparison.categories.entries).length, (index) {
              final entry = (comparison.categories.entries).elementAt(index);
              return _changeRow(
                context,
                ledger.category(entry.key).label(context.l10n),
                entry.value,
              );
            }, growable: false),
          ],
        ],
      ),
    );
  }

  Widget _changeRow(BuildContext context, String label, MetricChange metric) =>
      Padding(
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

class AnnualChartSection extends StatelessWidget {
  const AnnualChartSection({
    super.key,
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
                  ...List.generate(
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

class BudgetCard extends StatelessWidget {
  const BudgetCard({
    super.key,
    required this.ledger,
    required this.progress,
    this.onTap,
  });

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
