import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/app/app_bloc.dart';
import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/features/ledger/domain/ledger_repository.dart';
import 'package:senfy/features/ledger/presentation/categories/bloc/categories_bloc.dart';
import 'package:senfy/features/ledger/presentation/categories/category_allowance_notice.dart';
import 'package:senfy/features/ledger/presentation/categories/category_collection.dart';
import 'package:senfy/features/ledger/presentation/categories/form/category_editor.dart';
import 'package:senfy/features/ledger/presentation/categories/theme/category_management_tokens.dart';
import 'package:senfy/features/ledger/presentation/shared/category_visuals.dart';
import 'package:senfy/features/ledger/presentation/shared/ledger_widgets.dart';
import 'package:senfy/features/subscription/presentation/bloc/subscription_bloc.dart';
import 'package:senfy/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:senfy/features/subscription/presentation/paywall/paywall_screen.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/feedback/friendly_error.dart';
import 'package:senfy/shared/feedback/notice_text.dart';
import 'package:senfy/shared/presentation/effects/presentation_effect.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/neutral_surface_theme.dart';
import 'package:senfy/shared/ui_kit/buttons/app_secondary_button.dart';
import 'package:senfy/shared/ui_kit/buttons/app_text_button.dart';
import 'package:senfy/shared/ui_kit/buttons/floating_glass_action_button.dart';
import 'package:senfy/shared/ui_kit/feedback/app_empty_state.dart';
import 'package:senfy/shared/ui_kit/feedback/app_message.dart';
import 'package:senfy/shared/ui_kit/feedback/notice_snack_bar.dart';
import 'package:senfy/shared/ui_kit/layout/app_card.dart';
import 'package:senfy/shared/ui_kit/selection/app_segmented_control.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({
    super.key,
    this.collection = .active,
    this.initialType = .expense,
  });

  final CategoryCollection collection;
  final EntryType initialType;

  @override
  Widget build(BuildContext context) => BlocProvider<CategoriesBloc>(
    create: (context) => CategoriesBloc(
      repository: context.read<LedgerRepository>(),
      ledger: context.read<AppBloc>().state.ledger!,
      initialType: initialType,
    ),
    child: _CategoriesScreenView(collection: collection),
  );
}

class _CategoriesScreenView extends StatefulWidget {
  const _CategoriesScreenView({required this.collection});

  final CategoryCollection collection;

  @override
  State<_CategoriesScreenView> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<_CategoriesScreenView> {
  bool _archiveOpen = false;

  CategoriesBloc get bloc => context.read<CategoriesBloc>();

  EntryType get type => bloc.state.type;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppBloc, AppState>(
      listenWhen: (previous, current) =>
          current.ledger != null && previous.ledger != current.ledger,
      listener: (context, state) =>
          bloc.add(CategoriesLedgerUpdated(state.ledger!)),
      child: BlocConsumer<CategoriesBloc, CategoriesState>(
        listenWhen: (previous, current) =>
            current.effect != null && previous.effect?.id != current.effect?.id,
        listener: (context, state) {
          final effect = state.effect!;
          bloc.add(CategoriesEffectHandled(effect.id));
          if (effect is PaywallRequestedEffect) {
            showPremium(context, feature: effect.feature);
          }
          if (effect is NoticeEffect) {
            showAppNoticeSnackBar(
              context,
              noticeText(context, effect.notice),
              icon: switch (effect.notice) {
                .categoryArchived => Icons.archive_outlined,
                .categoryRestored => Icons.unarchive_outlined,
                _ => Icons.check_rounded,
              },
            );
          }
          if (effect is FailureEffect) {
            showAppMessage(context, friendlyError(context, effect.failure));
          }
        },
        builder: (context, state) {
          final items = switch (widget.collection) {
            .active => state.active,
            .archived => state.archived,
          };
          final archiveCount = state.ledger.categories
              .where((category) => category.archived)
              .length;
          return Scaffold(
            appBar: AppBar(
              title: Text(switch (widget.collection) {
                .active => context.l10n.categories,
                .archived => context.l10n.categoryArchiveTitle,
              }),
              actions: widget.collection == .active
                  ? <Widget>[
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          end: AppSpacing.sm,
                        ),
                        child: AppTextButton.icon(
                          onPressed: state.busy ? null : _openArchive,
                          icon: const Icon(Icons.inventory_2_outlined),
                          label: Text(
                            context.l10n.categoryArchiveCount(archiveCount),
                          ),
                        ),
                      ),
                    ]
                  : null,
            ),
            floatingActionButton: widget.collection == .active
                ? AppFloatingGlassActionButton(
                    onPressed: state.busy
                        ? null
                        : () => _edit(context, state.ledger),
                    label: context.l10n.newCategory,
                  )
                : null,
            body: SafeArea(
              top: false,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppSizes.sheetWidth,
                  ),
                  child: CustomScrollView(
                    key: PageStorageKey<(CategoryCollection, EntryType)>((
                      widget.collection,
                      state.type,
                    )),
                    slivers: [
                      SliverPadding(
                        padding: const .fromLTRB(
                          AppSpacing.xl,
                          AppSpacing.md,
                          AppSpacing.xl,
                          AppSpacing.lg,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: Column(
                            crossAxisAlignment: .stretch,
                            children: [
                              AppSegmentedControl<EntryType>(
                                segments: [
                                  ButtonSegment(
                                    value: .expense,
                                    label: Text(context.l10n.expenses),
                                  ),
                                  ButtonSegment(
                                    value: .income,
                                    label: Text(context.l10n.income),
                                  ),
                                ],
                                selected: <EntryType>{state.type},
                                onSelectionChanged: state.busy
                                    ? null
                                    : (value) => bloc.add(
                                        CategoriesTypeSelected(value.first),
                                      ),
                              ),
                              if (widget.collection == .active &&
                                  context
                                      .read<SubscriptionBloc>()
                                      .state
                                      .subscriptionsEnabled) ...[
                                const SizedBox(height: AppSpacing.md),
                                CategoryAllowanceNotice(
                                  used: state.ledger.activeCustomCategoryCount,
                                  isPremium: context
                                      .select<SubscriptionBloc, bool>(
                                        (bloc) => bloc.state.isPremium,
                                      ),
                                ),
                              ],
                              if (widget.collection == .archived) ...[
                                const SizedBox(height: AppSpacing.md),
                                Text(
                                  context.l10n.categoryArchiveDescription,
                                  style: context.textTheme.bodySmall,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: .fromLTRB(
                          AppSpacing.xl,
                          0,
                          AppSpacing.xl,
                          widget.collection == .active ? 100 : AppSpacing.xxl,
                        ),
                        sliver: items.isEmpty
                            ? SliverToBoxAdapter(
                                child: AppEmptyState(
                                  icon: widget.collection == .archived
                                      ? Icons.inventory_2_outlined
                                      : Icons.category_outlined,
                                  title: switch (widget.collection) {
                                    .active => context.l10n.nothingHereYet,
                                    .archived =>
                                      context.l10n.categoryArchiveEmpty,
                                  },
                                  message: switch (widget.collection) {
                                    .active =>
                                      context.l10n.categoryListEmptyDescription,
                                    .archived =>
                                      context
                                          .l10n
                                          .categoryArchiveEmptyDescription,
                                  },
                                ),
                              )
                            : SliverList.separated(
                                itemCount: items.length,
                                separatorBuilder: (context, index) =>
                                    const SizedBox(height: AppSpacing.sm),
                                itemBuilder: (context, index) =>
                                    _CategoryManagementTile(
                                      key: ValueKey<String>(items[index].id),
                                      category: items[index],
                                      busy: state.busy,
                                      onEdit: items[index].builtIn
                                          ? null
                                          : () => _edit(
                                              context,
                                              state.ledger,
                                              items[index],
                                            ),
                                      onArchive: () => bloc.add(
                                        CategoryArchiveToggled(items[index]),
                                      ),
                                    ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _openArchive() async {
    if (_archiveOpen || bloc.state.busy) {
      return;
    }
    _archiveOpen = true;
    final state = bloc.state;
    final initialType = state.archived.isNotEmpty
        ? state.type
        : state.ledger.categories
                  .where((category) => category.archived)
                  .firstOrNull
                  ?.type ??
              state.type;
    try {
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) =>
              CategoriesScreen(collection: .archived, initialType: initialType),
        ),
      );
    } finally {
      _archiveOpen = false;
    }
  }

  Future<void> _edit(
    BuildContext context,
    Ledger ledger, [
    Category? category,
  ]) async {
    ModalRoute<CategoryEditorResult>? sheetRoute;
    final result = await showModalBottomSheet<CategoryEditorResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppNeutralSurfaceTheme.backgroundFor(
        context.theme.brightness,
      ),
      elevation: 0,
      constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
      builder: (sheetContext) {
        sheetRoute = ModalRoute.of<CategoryEditorResult>(sheetContext);
        return CategoryEditor(type: category?.type ?? type, category: category);
      },
    );
    await sheetRoute?.completed;
    if (context.mounted && result == .created) {
      showAppNoticeSnackBar(
        context,
        context.l10n.categoryAdded,
        icon: Icons.check_rounded,
      );
    }
  }
}

class _CategoryManagementTile extends StatelessWidget {
  const _CategoryManagementTile({
    super.key,
    required this.category,
    required this.busy,
    required this.onEdit,
    required this.onArchive,
  });

  final Category category;
  final bool busy;
  final VoidCallback? onEdit;
  final VoidCallback onArchive;

  @override
  Widget build(BuildContext context) {
    final label = category.archived
        ? context.l10n.restoreCategory
        : context.l10n.archiveCategory;
    final measure = TextPainter(
      text: TextSpan(
        text: label,
        style: AppCategoryManagementTokens.actionLabelFor(context),
      ),
      textDirection: Directionality.of(context),
      textScaler: context.textScaler,
      maxLines: 1,
    )..layout();
    final actionWidth =
        measure.width +
        AppCategoryManagementTokens.actionIconSize +
        AppSpacing.sm +
        AppSpacing.md * 2 +
        2;
    measure.dispose();
    final action = AppSecondaryButton.icon(
      onPressed: busy ? null : onArchive,
      style: AppCategoryManagementTokens.actionStyleFor(context),
      icon: Icon(
        category.archived ? Icons.unarchive_outlined : Icons.archive_outlined,
        size: AppCategoryManagementTokens.actionIconSize,
      ),
      label: Text(label, textAlign: .center),
    );
    final info = Row(
      children: [
        CategoryAvatar(category),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                category.label(context.l10n),
                style: context.textTheme.titleSmall,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                category.builtIn ? context.l10n.builtIn : context.l10n.custom,
                style: context.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ],
    );
    return AppCard(
      padding: .zero,
      child: InkWell(
        onTap: busy ? null : onEdit,
        child: Padding(
          padding: const .all(AppSpacing.lg),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final minWidth =
                  AppSizes.listLeadingSize +
                  AppSpacing.md +
                  AppCategoryManagementTokens.minTitleWidth *
                      context.textScaler.scale(14) /
                      14 +
                  AppSpacing.md +
                  actionWidth;
              if (!category.archived && constraints.maxWidth >= minWidth) {
                return Row(
                  children: [
                    Expanded(child: info),
                    const SizedBox(width: AppSpacing.md),
                    action,
                  ],
                );
              }
              return Column(
                crossAxisAlignment: .stretch,
                children: [
                  info,
                  const SizedBox(height: AppSpacing.md),
                  action,
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
