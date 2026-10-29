import 'package:cashify/shared/localization.dart';
import 'package:cashify/shared/theme/app_tokens.dart';
import 'package:cashify/shared/ui_kit/app_widgets.dart';
import 'package:cashify/shared/ui_kit/embedded_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'analytics_bloc/analytics_bloc.dart';
import 'analytics_premium_preview.dart';
import 'analytics_sections.dart';
import 'period_picker.dart';

class AnalyticsView extends StatelessWidget {
  const AnalyticsView({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<AnalyticsBloc, AnalyticsState>(builder: _content);

  Widget _content(BuildContext context, AnalyticsState state) {
    final bloc = context.read<AnalyticsBloc>();
    if (!state.isPremium) {
      final savedBudgets = state.savedBudgetGroups;
      return Column(
        crossAxisAlignment: .stretch,
        children: [
          AnalyticsPremiumPreview(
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
                      child: BudgetCard(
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
        ComparisonSection(
          ledger: state.ledger,
          comparison: state.comparison!,
          yearly: state.yearly,
        ),
        AppSectionTitle(context.l10n.yearAtAGlance),
        AnnualChartSection(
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
              BudgetCard(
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
