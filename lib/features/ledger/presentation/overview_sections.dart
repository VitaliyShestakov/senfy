import 'package:cashify/shared/ui_kit/embedded_list.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../shared/formatting/formatters.dart';
import '../../../shared/localization.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../domain/ledger.dart';
import '../domain/reports.dart';
import 'category_visuals.dart';
import 'ledger_widgets.dart';

class SummaryCards extends StatelessWidget {
  const SummaryCards({super.key, required this.ledger, required this.summary});

  final Ledger ledger;
  final PeriodSummary summary;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const .all(20),
    child: Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                context.l10n.remainingThisPeriod,
                style: context.textTheme.bodyMedium,
              ),
            ),
            Icon(
              Icons.account_balance_wallet_outlined,
              size: 20,
              color: context.colorScheme.primary,
            ),
          ],
        ),
        const SizedBox(height: 8),
        AppMoneyText(
          ledger.currency.format(summary.remaining, context.localeName),
          style: context.textTheme.headlineLarge,
        ),
        const SizedBox(height: 16),
        const Divider(),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: .start,
          children: [
            Expanded(
              child: _SummaryMetric(
                label: context.l10n.income,
                value: ledger.currency.format(
                  summary.income,
                  context.localeName,
                ),
                icon: Icons.south_west_rounded,
                color: context.colors.income,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _SummaryMetric(
                label: context.l10n.expenses,
                value: ledger.currency.format(
                  summary.expense,
                  context.localeName,
                ),
                icon: Icons.north_east_rounded,
                color: context.colors.expense,
              ),
            ),
          ],
        ),
      ],
    ),
  );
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
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: .start,
    children: [
      Row(
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Expanded(child: Text(label, style: context.textTheme.bodySmall)),
        ],
      ),
      const SizedBox(height: 4),
      AppMoneyText(value, style: context.textTheme.titleMedium),
    ],
  );
}

class SpendingChart extends StatelessWidget {
  const SpendingChart({
    super.key,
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
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            context.l10n.whereItAllGoes,
            style: context.textTheme.titleMedium?.copyWith(fontWeight: .w700),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 188,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    centerSpaceRadius: 66,
                    sectionsSpace: 3,
                    startDegreeOffset: -90,
                    pieTouchData: PieTouchData(
                      touchCallback: (event, response) {
                        if (event is! FlTapUpEvent ||
                            response?.touchedSection == null) {
                          return;
                        }
                        final index =
                            response!.touchedSection!.touchedSectionIndex;
                        if (index >= 0 && index < sorted.length) {
                          onCategory(sorted[index].categoryId);
                        }
                      },
                    ),
                    sections: sorted.isEmpty
                        ? [
                            PieChartSectionData(
                              value: 1,
                              radius: 22,
                              showTitle: false,
                              color: context.colorScheme.outlineVariant
                                  .withValues(alpha: .45),
                            ),
                          ]
                        : [
                            ...List.generate((sorted).length, (index) {
                              final e = (sorted).elementAt(index);
                              return PieChartSectionData(
                                value: e.amount.toDouble(),
                                radius: 22,
                                color: Color(
                                  ledger.category(e.categoryId).color,
                                ),
                                showTitle: false,
                              );
                            }, growable: false),
                          ],
                  ),
                ),
                SizedBox(
                  width: 122,
                  child: Column(
                    mainAxisSize: .min,
                    children: [
                      Text(
                        context.l10n.totalSpent,
                        textAlign: .center,
                        style: context.textTheme.labelSmall,
                      ),
                      const SizedBox(height: 8),
                      FittedBox(
                        fit: .scaleDown,
                        child: Text(
                          ledger.currency.format(total, context.localeName),
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: .w800,
                            letterSpacing: -.6,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        context.l10n.categoriesCount(sorted.length),
                        style: context.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (sorted.isEmpty)
            Padding(
              padding: const .symmetric(vertical: 8),
              child: Text(
                context.l10n.yourFirstExpenseWillBringThisChart,
                textAlign: .center,
              ),
            ),
          AppEmbeddedList(
            items: sorted,
            itemBuilder: (context, e) => InkWell(
              borderRadius: .circular(12),
              onTap: () => onCategory(e.categoryId),
              child: Padding(
                padding: const .symmetric(vertical: 10),
                child: Row(
                  children: [
                    CategoryAvatar(ledger.category(e.categoryId), size: 38),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        ledger.category(e.categoryId).label(context.l10n),
                        style: const TextStyle(fontWeight: .w500),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .end,
                        children: [
                          Text(
                            ledger.currency.format(
                              e.amount,
                              context.localeName,
                            ),
                            textAlign: .right,
                            style: const TextStyle(fontWeight: .w700),
                          ),
                          Text(
                            '${e.percentage.toStringAsFixed(1)}%',
                            textAlign: .right,
                            style: context.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 24,
                      child: Icon(Icons.chevron_right, size: 18),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
