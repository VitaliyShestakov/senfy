import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/app/app_bloc.dart';
import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/features/ledger/domain/ledger_repository.dart';
import 'package:senfy/features/ledger/presentation/categories/category_allowance_notice.dart';
import 'package:senfy/features/ledger/presentation/categories/form/bloc/category_form_bloc.dart';
import 'package:senfy/features/ledger/presentation/shared/category_visuals.dart';
import 'package:senfy/features/subscription/presentation/bloc/subscription_bloc.dart';
import 'package:senfy/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:senfy/features/subscription/presentation/paywall/paywall_screen.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/feedback/friendly_error.dart';
import 'package:senfy/shared/feedback/notice_text.dart';
import 'package:senfy/shared/presentation/effects/presentation_effect.dart';
import 'package:senfy/shared/theme/components/outlined_action_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/neutral_surface_theme.dart';
import 'package:senfy/shared/ui_kit/feedback/app_message.dart';
import 'package:senfy/shared/ui_kit/inputs/app_text_field.dart';
import 'package:senfy/shared/ui_kit/layout/app_sheet_body.dart';
import 'package:senfy/shared/ui_kit/layout/wrap_builder.dart';
import 'package:senfy/shared/ui_kit/selection/app_segmented_control.dart';

enum CategoryEditorResult { created, updated }

class CategoryEditor extends StatelessWidget {
  const CategoryEditor({super.key, required this.type, this.category});

  final EntryType type;
  final Category? category;

  @override
  Widget build(BuildContext context) => Theme(
    data: AppNeutralSurfaceTheme.build(context.theme),
    child: BlocProvider<CategoryFormBloc>(
      create: (context) => CategoryFormBloc(
        repository: context.read<LedgerRepository>(),
        ledger: context.read<AppBloc>().state.ledger!,
        type: type,
        category: category,
      ),
      child: const _CategoryEditorView(),
    ),
  );
}

class _CategoryEditorView extends StatefulWidget {
  const _CategoryEditorView();

  @override
  State<_CategoryEditorView> createState() => _CategoryEditorState();
}

class _CategoryEditorState extends State<_CategoryEditorView> {
  late final TextEditingController name = .new(text: bloc.state.name);

  CategoryFormBloc get bloc => context.read<CategoryFormBloc>();

  CategoryIcon get icon => bloc.state.icon;

  int get color => bloc.state.color;

  EntryType get type => bloc.state.type;

  bool get busy => bloc.state.busy;

  String? get error => bloc.state.error == null
      ? null
      : friendlyError(context, bloc.state.error!);

  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocListener<AppBloc, AppState>(
    listenWhen: (previous, current) =>
        current.ledger != null && previous.ledger != current.ledger,
    listener: (context, state) =>
        bloc.add(CategoryFormLedgerUpdated(state.ledger!)),
    child: BlocConsumer<CategoryFormBloc, CategoryFormState>(
      listenWhen: (previous, current) =>
          current.effect != null && previous.effect?.id != current.effect?.id,
      listener: (context, state) {
        final effect = state.effect!;
        bloc.add(CategoryFormEffectHandled(effect.id));
        if (effect is CloseFormEffect) {
          Navigator.pop<CategoryEditorResult>(
            context,
            state.original == null ? .created : .updated,
          );
        }
        if (effect is PaywallRequestedEffect) {
          showPremium(context, feature: effect.feature);
        }
        if (effect is NoticeEffect) {
          showAppMessage(context, noticeText(context, effect.notice));
        }
        if (effect is FailureEffect) {
          showAppMessage(context, friendlyError(context, effect.failure));
        }
      },
      builder: (context, state) => AppSheetBody(
        header: _CategoryEditorHeader(
          state: state,
          error: error,
          onSave: () => bloc.add(const CategorySaveRequested()),
        ),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            if (state.original == null &&
                context
                    .read<SubscriptionBloc>()
                    .state
                    .subscriptionsEnabled) ...[
              CategoryAllowanceNotice(
                used: state.ledger.activeCustomCategoryCount,
                isPremium: context.select<SubscriptionBloc, bool>(
                  (bloc) => bloc.state.isPremium,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
            AppTextField(
              controller: name,
              enabled: !busy,
              onChanged: (value) => bloc.add(CategoryNameChanged(value)),
              maxLength: 60,
              decoration: InputDecoration(labelText: context.l10n.name),
            ),
            if (state.original == null)
              Padding(
                padding: const .symmetric(vertical: 16),
                child: AppSegmentedControl<EntryType>(
                  segments: [
                    ButtonSegment(
                      value: .expense,
                      label: Text(context.l10n.expense),
                    ),
                    ButtonSegment(
                      value: .income,
                      label: Text(context.l10n.income),
                    ),
                  ],
                  selected: {type},
                  onSelectionChanged: busy
                      ? null
                      : (value) => bloc.add(CategoryTypeSelected(value.first)),
                ),
              ),
            const SizedBox(height: 12),
            Text(context.l10n.icon, style: context.textTheme.labelSmall),
            const SizedBox(height: 12),
            AppWrapBuilder(
              spacing: 8,
              runSpacing: 8,
              items: categoryIcons.entries,
              itemBuilder: (context, entry) => IconButton.filledTonal(
                tooltip: iconLabel(entry.key, context.l10n),
                isSelected: icon == entry.key,
                onPressed: busy
                    ? null
                    : () => bloc.add(CategoryIconSelected(entry.key)),
                style: IconButton.styleFrom(
                  backgroundColor: icon == entry.key
                      ? Color(color).withValues(alpha: .14)
                      : context.colorScheme.surfaceContainerLow,
                  side: icon == entry.key
                      ? BorderSide(color: Color(color).withValues(alpha: .5))
                      : BorderSide.none,
                ),
                icon: Icon(entry.value, color: Color(color)),
              ),
            ),
            const SizedBox(height: 24),
            Text(context.l10n.color, style: context.textTheme.labelSmall),
            const SizedBox(height: 12),
            AppWrapBuilder(
              spacing: 12,
              runSpacing: 12,
              items: categoryColors,
              itemBuilder: (context, value) => Semantics(
                label: context.l10n.iconColor(
                  categoryColors.indexOf(value) + 1,
                ),
                selected: value == color,
                button: true,
                child: InkWell(
                  onTap: busy
                      ? null
                      : () => bloc.add(CategoryColorSelected(value)),
                  borderRadius: .circular(AppRadii.card),
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: Color(value),
                      shape: .circle,
                    ),
                    child: value == color
                        ? const Icon(Icons.check, color: AppColors.onBrand)
                        : null,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _CategoryEditorHeader extends StatelessWidget {
  const _CategoryEditorHeader({
    required this.state,
    required this.error,
    required this.onSave,
  });

  final CategoryFormState state;
  final String? error;

  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: .stretch,
    children: [
      Row(
        children: [
          Expanded(
            child: Text(
              state.original == null
                  ? context.l10n.newCategory
                  : context.l10n.editCategory,
              style: context.textTheme.headlineSmall,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          IconButton.outlined(
            tooltip: context.l10n.saveCategory,
            onPressed: state.busy ? null : onSave,
            style: AppOutlinedActionTokens.iconStyleFor(
              context,
              enabled: !state.busy,
            ),
            icon: state.busy
                ? SizedBox.square(
                    dimension: AppOutlinedActionTokens.progressSize,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: context.colorScheme.primary,
                    ),
                  )
                : const Icon(
                    Icons.check_rounded,
                    size: AppOutlinedActionTokens.checkSize,
                  ),
          ),
        ],
      ),
      if (error != null)
        Padding(
          padding: const .only(top: AppSpacing.sm),
          child: Semantics(
            liveRegion: true,
            child: Text(
              error!,
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.error,
              ),
            ),
          ),
        ),
    ],
  );
}
