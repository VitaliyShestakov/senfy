import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/features/companion/domain/companion.dart';
import 'package:senfy/features/companion/domain/companion_repository.dart';
import 'package:senfy/features/companion/presentation/room/bloc/room_bloc.dart';
import 'package:senfy/features/companion/presentation/shared/companion_room.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';
import 'package:senfy/features/subscription/presentation/bloc/subscription_bloc.dart';
import 'package:senfy/features/subscription/presentation/paywall/paywall_screen.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:senfy/shared/ui_kit/buttons/app_text_button.dart';
import 'package:senfy/shared/ui_kit/feedback/app_message.dart';
import 'package:senfy/shared/ui_kit/layout/app_card.dart';

class RoomScreen extends StatelessWidget {
  const RoomScreen({super.key, required this.progress, this.onPet});

  final CompanionProgress progress;
  final VoidCallback? onPet;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => RoomBloc(
      repository: context.read<CompanionRepository>(),
      access: context.read<PremiumAccessPolicy>(),
      now: context.read<CompanionClock>(),
      progress: progress,
    ),
    child: _RoomView(onPet: onPet),
  );
}

class _RoomView extends StatefulWidget {
  const _RoomView({required this.onPet});

  final VoidCallback? onPet;

  @override
  State<_RoomView> createState() => _RoomViewState();
}

class _RoomViewState extends State<_RoomView> {
  final ScrollController _scroll = ScrollController();

  void _preview(RoomItem item) {
    context.read<RoomBloc>().add(RoomItemPreviewed(item));
    if (_scroll.hasClients) {
      if (MediaQuery.disableAnimationsOf(context)) {
        _scroll.jumpTo(0);
      } else {
        _scroll.animateTo(
          0,
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOut,
        );
      }
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final premium = context.watch<SubscriptionBloc>().state.status;
    return BlocConsumer<RoomBloc, RoomState>(
      listenWhen: (previous, current) =>
          current.failure != null && previous.failure != current.failure,
      listener: (context, state) {
        switch (state.failure) {
          case .premiumRequired:
            showPremium(context, feature: .roomDecor);
          case .unavailable:
            showAppMessage(context, context.l10n.subscriptionUnknown);
          case .storage:
            showAppMessage(context, context.l10n.errorGeneric);
          case null:
            break;
        }
      },
      builder: (context, state) {
        final item = state.preview;
        final owned = item != null && state.progress.room[item.slot] == item;
        final available =
            item != null &&
            (item.premium || item.unlocked(state.progress.careMarks));
        return Scaffold(
          appBar: AppBar(title: Text(context.l10n.companionRoom)),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
              child: CustomScrollView(
                controller: _scroll,
                slivers: [
                  SliverPadding(
                    padding: const .all(AppSpacing.lg),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: .stretch,
                        children: [
                          CompanionRoom(
                            progress: state.previewProgress,
                            onPet: widget.onPet,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Text(
                            context.l10n.companionCareMarks(
                              state.progress.careMarks,
                            ),
                            style: context.textTheme.titleMedium,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            context.l10n.companionRewardDescription,
                            style: context.textTheme.bodySmall,
                          ),
                          if (item != null) ...[
                            const SizedBox(height: AppSpacing.lg),
                            Text(
                              context.l10n.companionPreview,
                              style: context.textTheme.labelLarge,
                            ),
                            Text(
                              context.l10n.companionItem(item.code),
                              style: context.textTheme.titleLarge,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            AppPrimaryButton(
                              onPressed:
                                  state.saving ||
                                      owned ||
                                      !available ||
                                      (item.premium && premium == .unknown)
                                  ? null
                                  : () => context.read<RoomBloc>().add(
                                      const RoomItemEquipped(),
                                    ),
                              child: Text(
                                owned
                                    ? context.l10n.companionCompleted
                                    : !available
                                    ? context.l10n.companionUnlockAt(item.marks)
                                    : item.premium && premium == .unknown
                                    ? context.l10n.subscriptionUnknown
                                    : item.premium && premium != .active
                                    ? context.l10n.explorePremium
                                    : context.l10n.companionEquip,
                              ),
                            ),
                            if (owned && item != .simpleBed)
                              AppTextButton(
                                onPressed: state.saving
                                    ? null
                                    : () => context.read<RoomBloc>().add(
                                        RoomSlotCleared(item.slot),
                                      ),
                                child: Text(context.l10n.companionRemove),
                              ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const .fromLTRB(
                      AppSpacing.lg,
                      0,
                      AppSpacing.lg,
                      AppSpacing.xxl,
                    ),
                    sliver: SliverList.separated(
                      itemCount: RoomItem.values.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: AppSpacing.sm),
                      itemBuilder: (context, index) => _RoomItemCard(
                        item: RoomItem.values[index],
                        marks: state.progress.careMarks,
                        selected: item == RoomItem.values[index],
                        onTap: state.saving
                            ? null
                            : () => _preview(RoomItem.values[index]),
                      ),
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
}

class _RoomItemCard extends StatelessWidget {
  const _RoomItemCard({
    required this.item,
    required this.marks,
    required this.selected,
    required this.onTap,
  });

  final RoomItem item;
  final int marks;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: .zero,
    border: selected
        ? BorderSide(color: context.colorScheme.primary, width: 2)
        : null,
    child: ListTile(
      contentPadding: const .all(AppSpacing.md),
      leading: SizedBox.square(
        dimension: 58,
        child: Image.asset(
          'assets/companion/${item.code}.png',
          cacheWidth: 160,
          excludeFromSemantics: true,
        ),
      ),
      title: Text(context.l10n.companionItem(item.code)),
      subtitle: Text(
        item.premium
            ? context.l10n.senfyPremium
            : item.unlocked(marks)
            ? context.l10n.companionPreview
            : context.l10n.companionUnlockAt(item.marks),
      ),
      trailing: Icon(
        item.premium
            ? Icons.diamond_outlined
            : item.unlocked(marks)
            ? Icons.chevron_right_rounded
            : Icons.lock_outline_rounded,
      ),
      onTap: onTap,
    ),
  );
}
