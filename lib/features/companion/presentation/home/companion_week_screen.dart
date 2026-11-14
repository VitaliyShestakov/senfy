import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/features/companion/presentation/home/bloc/companion_bloc.dart';
import 'package:senfy/features/ledger/presentation/shared/category_visuals.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/formatting/formatters.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:senfy/shared/ui_kit/layout/app_card.dart';

class CompanionWeekScreen extends StatelessWidget {
  const CompanionWeekScreen({super.key});

  @override
  Widget build(
    BuildContext context,
  ) => BlocBuilder<CompanionBloc, CompanionState>(
    builder: (context, state) {
      final week = state.week;
      final currency = state.ledger.currency;
      final category = week.largestCategoryId;
      final date = DateFormat.yMMMd(context.localeName);
      return Scaffold(
        appBar: AppBar(title: Text(context.l10n.companionWeekly)),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
            child: ListView(
              padding: AppSpacing.page,
              children: [
                Text(
                  '${date.format(week.startDate)} – ${date.format(week.endDate)}',
                  style: context.textTheme.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(context.l10n.companionWeeklyDescription),
                const SizedBox(height: AppSpacing.xxl),
                AppCard(
                  child: Column(
                    crossAxisAlignment: .stretch,
                    children: [
                      Text(
                        context.l10n.income,
                        style: context.textTheme.bodySmall,
                      ),
                      Text(
                        currency.format(week.income, context.localeName),
                        style: context.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        context.l10n.expenses,
                        style: context.textTheme.bodySmall,
                      ),
                      Text(
                        currency.format(week.expense, context.localeName),
                        style: context.textTheme.headlineSmall,
                      ),
                      if (category != null) ...[
                        const SizedBox(height: AppSpacing.lg),
                        Text(
                          context.l10n.companionWeekCategory,
                          style: context.textTheme.bodySmall,
                        ),
                        Text(
                          state.ledger.category(category).label(context.l10n),
                          style: context.textTheme.titleLarge,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                AppPrimaryButton(
                  onPressed: state.saving || state.weeklyDone
                      ? null
                      : () => context.read<CompanionBloc>().add(
                          CompanionWeekReviewed(week.key),
                        ),
                  child: Text(
                    state.weeklyDone
                        ? context.l10n.companionCompleted
                        : context.l10n.pickerDone,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
