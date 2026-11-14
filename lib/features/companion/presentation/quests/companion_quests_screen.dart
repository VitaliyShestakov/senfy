import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/core/calendar.dart';
import 'package:senfy/features/companion/domain/companion.dart';
import 'package:senfy/features/companion/presentation/home/bloc/companion_bloc.dart';
import 'package:senfy/features/companion/presentation/home/companion_plan_dialog.dart';
import 'package:senfy/features/companion/presentation/home/companion_week_screen.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:senfy/shared/ui_kit/feedback/app_confirmation.dart';
import 'package:senfy/shared/ui_kit/layout/app_card.dart';

class CompanionQuestsScreen extends StatelessWidget {
  const CompanionQuestsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.companionTasks)),
    body: SafeArea(
      child: BlocBuilder<CompanionBloc, CompanionState>(
        builder: (context, state) {
          final progress = state.progress;
          if (progress == null) {
            return const SizedBox.shrink();
          }
          final quests = progress.quests;
          final rewards = RoomItem.values
              .where(
                (item) => !item.premium && !item.unlocked(progress.careMarks),
              )
              .toList();
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSizes.contentWidth,
              ),
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: AppSpacing.page,
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: .stretch,
                        children: [
                          Text(
                            context.l10n.companionLevel(progress.level),
                            style: context.textTheme.headlineMedium,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            context.l10n.companionCareMarks(progress.careMarks),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          LinearProgressIndicator(
                            value: progress.levelMarks / 10,
                            minHeight: 8,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            context.l10n.companionQuestProgress(
                              progress.levelMarks,
                              10,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          Text(context.l10n.companionJourneyDescription),
                          const SizedBox(height: AppSpacing.xl),
                          _DailyCare(state: state),
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const .symmetric(horizontal: AppSpacing.lg),
                    sliver: SliverList.builder(
                      itemCount: quests.length,
                      itemBuilder: (context, index) => Padding(
                        padding: const .only(bottom: AppSpacing.md),
                        child: _QuestCard(
                          quest: quests[index],
                          saving: state.saving,
                        ),
                      ),
                    ),
                  ),
                  if (rewards.isNotEmpty) ...[
                    SliverPadding(
                      padding: AppSpacing.page,
                      sliver: SliverToBoxAdapter(
                        child: Text(
                          context.l10n.companionNextRewards,
                          style: context.textTheme.titleLarge,
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: AppSpacing.page,
                      sliver: SliverList.builder(
                        itemCount: rewards.length,
                        itemBuilder: (context, index) => Padding(
                          padding: const .only(bottom: AppSpacing.sm),
                          child: AppCard(
                            padding: .zero,
                            child: ListTile(
                              leading: Image.asset(
                                'assets/companion/${rewards[index].code}.png',
                                width: 60,
                                height: 60,
                                cacheWidth: 240,
                              ),
                              title: Text(
                                context.l10n.companionItem(rewards[index].code),
                              ),
                              subtitle: Text(
                                context.l10n.companionUnlockAt(
                                  rewards[index].marks,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    ),
  );
}

class _QuestCard extends StatelessWidget {
  const _QuestCard({required this.quest, required this.saving});

  final CompanionQuest quest;
  final bool saving;

  @override
  Widget build(BuildContext context) => AppCard(
    child: Column(
      crossAxisAlignment: .stretch,
      children: [
        Row(
          crossAxisAlignment: .start,
          children: [
            Icon(switch (quest.track) {
              .expenses => Icons.receipt_long_rounded,
              .income => Icons.savings_outlined,
              .recordDays => Icons.edit_calendar_rounded,
              .dailyReviews => Icons.today_rounded,
              .weeklyReviews => Icons.date_range_rounded,
              .petDays => Icons.pets_rounded,
              .decorationDays => Icons.chair_outlined,
              .backupDays => Icons.cloud_upload_outlined,
              .planMonths => Icons.calendar_month_rounded,
            }, color: context.colorScheme.primary),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                context.l10n.companionQuest(quest.track.code, quest.target),
                style: context.textTheme.titleMedium,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        LinearProgressIndicator(value: quest.fraction),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          alignment: .spaceBetween,
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.sm,
          children: [
            Text(
              context.l10n.companionQuestProgress(quest.current, quest.target),
            ),
            Text(context.l10n.companionCareMarks(quest.reward)),
          ],
        ),
        if (quest.track == .expenses) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            quest.track.milestones.join(' → '),
            style: context.textTheme.bodySmall,
          ),
        ],
        if (quest.ready) ...[
          const SizedBox(height: AppSpacing.md),
          AppPrimaryButton(
            onPressed: saving
                ? null
                : () => context.read<CompanionBloc>().add(
                    CompanionQuestClaimed(quest.track, quest.stage),
                  ),
            child: Text(context.l10n.companionClaimReward),
          ),
        ],
      ],
    ),
  );
}

class _DailyCare extends StatelessWidget {
  const _DailyCare({required this.state});

  final CompanionState state;

  Future<void> _reviewDay(BuildContext context) async {
    final bloc = context.read<CompanionBloc>();
    final confirmed = await showAppConfirmation(
      context,
      context.l10n.companionDaily,
      context.l10n.companionDailyDescription,
      action: state.hasTodayEntries
          ? context.l10n.companionRecorded
          : context.l10n.companionNoActivity,
    );
    if (confirmed && !bloc.isClosed) {
      bloc.add(
        CompanionDayReviewed(
          state.hasTodayEntries ? .recorded : .noActivity,
          dateKey(state.now),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) => AppCard(
    padding: .zero,
    child: Column(
      children: [
        _CareTask(
          title: context.l10n.companionDaily,
          subtitle: context.l10n.companionDailyDescription,
          done: state.dailyDone,
          onTap: state.saving || state.dailyDone
              ? null
              : () => _reviewDay(context),
        ),
        const Divider(indent: AppSpacing.lg, endIndent: AppSpacing.lg),
        _CareTask(
          title: context.l10n.companionWeekly,
          subtitle: context.l10n.companionWeeklyDescription,
          done: state.weeklyDone,
          onTap: state.saving
              ? null
              : () => Navigator.of(context).push<void>(
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: context.read<CompanionBloc>(),
                      child: const CompanionWeekScreen(),
                    ),
                  ),
                ),
        ),
        const Divider(indent: AppSpacing.lg, endIndent: AppSpacing.lg),
        _CareTask(
          title: context.l10n.companionFirstPlan,
          subtitle: context.l10n.companionFirstPlanDescription,
          done: state.progress!.firstPlanCompleted,
          onTap: state.saving ? null : () => showCompanionPlanDialog(context),
        ),
      ],
    ),
  );
}

class _CareTask extends StatelessWidget {
  const _CareTask({
    required this.title,
    required this.subtitle,
    required this.done,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool done;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: const .all(AppSpacing.lg),
    leading: Icon(
      done ? Icons.check_circle_rounded : Icons.favorite_border_rounded,
      color: context.colorScheme.primary,
    ),
    title: Text(title),
    subtitle: Text(done ? context.l10n.companionCompleted : subtitle),
    trailing: onTap == null ? null : const Icon(Icons.chevron_right_rounded),
    onTap: onTap,
  );
}
