import 'package:cashify/shared/ui_kit/embedded_list.dart';
import 'package:flutter/material.dart';

import '../../../shared/formatting/formatters.dart';
import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/app_typography.dart';
import '../../../shared/theme/chart_tokens.dart';
import '../../../shared/theme/summary_card_tokens.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../../../shared/ui_kit/donut_chart.dart';
import '../domain/ledger.dart';
import '../domain/reports.dart';
import 'spending_category_tile.dart';

class SummaryCards extends StatelessWidget {
  const SummaryCards({super.key, required this.ledger, required this.summary});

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
            itemBuilder: (context, share) => SpendingCategoryTile(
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
