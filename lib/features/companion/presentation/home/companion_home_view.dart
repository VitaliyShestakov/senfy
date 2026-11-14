import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/core/calendar.dart';
import 'package:senfy/features/companion/domain/companion.dart';
import 'package:senfy/features/companion/presentation/backup/companion_backup_screen.dart';
import 'package:senfy/features/companion/presentation/home/bloc/companion_bloc.dart';
import 'package:senfy/features/companion/presentation/home/companion_plan_dialog.dart';
import 'package:senfy/features/companion/presentation/profile/pet_profile_screen.dart';
import 'package:senfy/features/companion/presentation/quests/companion_quests_screen.dart';
import 'package:senfy/features/companion/presentation/room/room_screen.dart';
import 'package:senfy/features/companion/presentation/shared/companion_room.dart';
import 'package:senfy/features/companion/presentation/spine_prototype/spine_prototype_screen.dart';
import 'package:senfy/features/ledger/domain/reports.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/formatting/formatters.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:senfy/shared/ui_kit/buttons/app_secondary_button.dart';
import 'package:senfy/shared/ui_kit/buttons/app_text_button.dart';
import 'package:senfy/shared/ui_kit/layout/app_card.dart';

class CompanionHomeView extends StatelessWidget {
  const CompanionHomeView({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<CompanionBloc, CompanionState>(
        builder: (context, state) {
          if (state.loading) {
            return const Center(
              child: Padding(
                padding: .all(AppSpacing.section),
                child: CircularProgressIndicator(),
              ),
            );
          }
          final progress = state.progress;
          if (progress == null) {
            return AppCard(
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  Text(context.l10n.companionProgressError),
                  const SizedBox(height: AppSpacing.lg),
                  AppPrimaryButton(
                    onPressed: () => context.read<CompanionBloc>().add(
                      const CompanionStarted(),
                    ),
                    child: Text(context.l10n.retry),
                  ),
                  AppTextButton(
                    onPressed: () => Navigator.of(context).push<void>(
                      MaterialPageRoute(
                        builder: (_) => const CompanionBackupScreen(),
                      ),
                    ),
                    child: Text(context.l10n.companionBackup),
                  ),
                ],
              ),
            );
          }
          if (!progress.hasPet) {
            return _PetInvitation(progress: progress);
          }
          return Column(
            crossAxisAlignment: .stretch,
            children: [
              Wrap(
                alignment: .spaceBetween,
                crossAxisAlignment: .center,
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.sm,
                children: [
                  Text(progress.name, style: context.textTheme.headlineLarge),
                  Tooltip(
                    message: context.l10n.companionRewardDescription,
                    child: Chip(
                      avatar: Icon(
                        Icons.favorite_rounded,
                        size: 18,
                        color: context.colors.expense,
                      ),
                      label: Text(context.l10n.companionLevel(progress.level)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              CompanionRoom(
                progress: progress,
                mood: state.mood,
                showPet: progress.species != .cat,
                onPet: () => _pet(context),
              ),
              const SizedBox(height: AppSpacing.md),
              Semantics(
                liveRegion: true,
                child: Text(
                  context.l10n.companionMood(state.mood.code),
                  style: context.textTheme.bodyLarge,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.sm,
                children: [
                  AppSecondaryButton.icon(
                    icon: const Icon(Icons.chair_outlined),
                    label: Text(context.l10n.companionDecorate),
                    onPressed: state.saving
                        ? null
                        : () => Navigator.of(context).push<void>(
                            MaterialPageRoute(
                              builder: (_) => RoomScreen(
                                progress: progress,
                                onPet: () => _pet(context),
                              ),
                            ),
                          ),
                  ),
                  AppTextButton(
                    onPressed: () => Navigator.of(context).push<void>(
                      MaterialPageRoute(
                        builder: (_) => const SpinePrototypeScreen(),
                      ),
                    ),
                    child: Text(context.l10n.companionSpinePrototype),
                  ),
                  AppTextButton(
                    onPressed: state.saving
                        ? null
                        : () => Navigator.of(context).push<void>(
                            MaterialPageRoute(
                              builder: (_) =>
                                  PetProfileScreen(progress: progress),
                            ),
                          ),
                    child: Text(context.l10n.companionProfile),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxl),
              _MonthlyPlanCard(state: state),
              const SizedBox(height: AppSpacing.lg),
              _HomeMoneySummary(state: state),
              const SizedBox(height: AppSpacing.lg),
              AppSecondaryButton.icon(
                icon: const Icon(Icons.task_alt_rounded),
                label: Text(context.l10n.companionTasks),
                onPressed: () => Navigator.of(context).push<void>(
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: context.read<CompanionBloc>(),
                      child: const CompanionQuestsScreen(),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      );

  void _pet(BuildContext context) {
    final bloc = context.read<CompanionBloc>();
    if (!bloc.isClosed) {
      bloc.add(CompanionPetInteracted(dateKey(bloc.now())));
    }
  }
}

class _PetInvitation extends StatelessWidget {
  const _PetInvitation({required this.progress});

  final CompanionProgress progress;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: .stretch,
    children: [
      CompanionRoom(progress: progress, interactive: false),
      const SizedBox(height: AppSpacing.xxl),
      Text(
        context.l10n.companionIntroTitle,
        style: context.textTheme.headlineMedium,
      ),
      const SizedBox(height: AppSpacing.md),
      Text(context.l10n.companionIntroDescription),
      const SizedBox(height: AppSpacing.xl),
      AppPrimaryButton(
        onPressed: () => Navigator.of(context).push<void>(
          MaterialPageRoute(
            builder: (_) => PetProfileScreen(progress: progress),
          ),
        ),
        child: Text(context.l10n.companionProfile),
      ),
    ],
  );
}

class _MonthlyPlanCard extends StatelessWidget {
  const _MonthlyPlanCard({required this.state});

  final CompanionState state;

  @override
  Widget build(BuildContext context) {
    final budget = state.budget;
    final currency = state.ledger.currency;
    final plan = budget.plan;
    return AppCard(
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Text(
            DateFormat.yMMMM(context.localeName).format(state.now),
            style: context.textTheme.labelLarge,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(context.l10n.companionPlan, style: context.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.md),
          if (plan == null)
            Text(context.l10n.companionPlanDescription)
          else ...[
            _PlanMetric(
              label: context.l10n.spendingLimit,
              value: currency.format(plan.limit, context.localeName),
            ),
            _PlanMetric(
              label: context.l10n.expenses,
              value: currency.format(budget.spent, context.localeName),
            ),
            const Divider(height: AppSpacing.xxl),
            _PlanMetric(
              label: context.l10n.companionRemaining,
              value: currency.format(budget.remaining!, context.localeName),
            ),
            const SizedBox(height: AppSpacing.md),
            ClipRRect(
              borderRadius: .circular(AppRadii.control),
              child: LinearProgressIndicator(
                minHeight: 8,
                value: (budget.spent / plan.limit).clamp(0, 1),
                color: budget.abovePace
                    ? context.colors.warning
                    : context.colorScheme.primary,
                semanticsLabel: context.l10n.companionPlan,
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          Text(
            context.l10n.companionBudgetBasis,
            style: context.textTheme.bodySmall,
          ),
          const SizedBox(height: AppSpacing.md),
          AppSecondaryButton(
            onPressed: state.saving
                ? null
                : () => showCompanionPlanDialog(context),
            child: Text(
              plan == null
                  ? context.l10n.companionFirstPlan
                  : context.l10n.saveBudget,
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanMetric extends StatelessWidget {
  const _PlanMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .symmetric(vertical: AppSpacing.xs),
    child: Column(
      crossAxisAlignment: .start,
      children: [
        Text(label, style: context.textTheme.bodySmall),
        Text(value, style: context.textTheme.titleLarge),
      ],
    ),
  );
}

class _HomeMoneySummary extends StatelessWidget {
  const _HomeMoneySummary({required this.state});

  final CompanionState state;

  @override
  Widget build(BuildContext context) {
    final summary = PeriodSummary(
      state.ledger.entries.where(
        (entry) =>
            entry.date.startsWith('${monthKey(state.now)}-') &&
            entry.date.compareTo(dateKey(state.now)) <= 0,
      ),
    );
    final currency = state.ledger.currency;
    return AppCard(
      child: Wrap(
        spacing: AppSpacing.section,
        runSpacing: AppSpacing.lg,
        children: [
          _PlanMetric(
            label: context.l10n.income,
            value: currency.format(summary.income, context.localeName),
          ),
          _PlanMetric(
            label: context.l10n.expenses,
            value: currency.format(summary.expense, context.localeName),
          ),
        ],
      ),
    );
  }
}
