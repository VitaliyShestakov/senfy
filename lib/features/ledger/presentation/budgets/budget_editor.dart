import 'package:cashify/app/app_bloc.dart';
import 'package:cashify/core/amount_input.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/presentation/budgets/bloc/budget_bloc.dart';
import 'package:cashify/features/ledger/presentation/budgets/budget_effect.dart';
import 'package:cashify/features/ledger/presentation/budgets/theme/budget_editor_tokens.dart';
import 'package:cashify/features/ledger/presentation/shared/category_selection_sheet.dart';
import 'package:cashify/features/ledger/presentation/shared/category_visuals.dart';
import 'package:cashify/features/ledger/presentation/shared/ledger_widgets.dart';
import 'package:cashify/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:cashify/features/subscription/presentation/paywall/paywall_screen.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/feedback/friendly_error.dart';
import 'package:cashify/shared/feedback/notice_text.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:cashify/shared/theme/components/amount_keypad_tokens.dart';
import 'package:cashify/shared/theme/components/outlined_action_tokens.dart';
import 'package:cashify/shared/theme/components/sheet_header_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/theme/foundations/neutral_surface_theme.dart';
import 'package:cashify/shared/ui_kit/buttons/app_secondary_button.dart';
import 'package:cashify/shared/ui_kit/feedback/app_message.dart';
import 'package:cashify/shared/ui_kit/inputs/amount_input_field.dart';
import 'package:cashify/shared/ui_kit/inputs/amount_keypad.dart';
import 'package:cashify/shared/ui_kit/layout/app_card.dart';
import 'package:cashify/shared/ui_kit/layout/sheet_header.dart';
import 'package:cashify/shared/ui_kit/menus/delete_actions_menu.dart';
import 'package:cashify/shared/ui_kit/pickers/adaptive_date_picker.dart';
import 'package:cashify/shared/ui_kit/selection/preference_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

Future<DateTime?> showBudgetEditor(
  BuildContext context, {
  required Ledger ledger,
  required DateTime month,
  CategoryBudget? budget,
}) => showModalBottomSheet<DateTime>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: false,
  shape: const RoundedRectangleBorder(
    borderRadius: AppSheetHeaderTokens.borderRadius,
  ),
  clipBehavior: .antiAlias,
  sheetAnimationStyle: AppMotion.quickSheet,
  backgroundColor: AppNeutralSurfaceTheme.backgroundFor(
    context.theme.brightness,
  ),
  elevation: 0,
  constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
  builder: (_) => BudgetEditor(ledger: ledger, month: month, budget: budget),
);

class BudgetEditor extends StatelessWidget {
  const BudgetEditor({
    super.key,
    required this.ledger,
    required this.month,
    this.budget,
  });

  final Ledger ledger;
  final DateTime month;
  final CategoryBudget? budget;

  @override
  Widget build(BuildContext context) => Theme(
    data: AppBudgetEditorTokens.themeFor(context.theme),
    child: BlocProvider<BudgetBloc>(
      create: (context) => BudgetBloc(
        repository: context.read<LedgerRepository>(),
        ledger: ledger,
        month: month,
        budget: budget,
      ),
      child: const _BudgetEditorView(),
    ),
  );
}

class _BudgetEditorView extends StatefulWidget {
  const _BudgetEditorView();

  @override
  State<_BudgetEditorView> createState() => _BudgetEditorState();
}

class _BudgetEditorState extends State<_BudgetEditorView> {
  final FocusNode _amountFocus = .new();
  bool _detailOpen = false;

  BudgetBloc get bloc => context.read<BudgetBloc>();

  @override
  void dispose() {
    _amountFocus.dispose();
    super.dispose();
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (bloc.state.busy ||
        _detailOpen ||
        ModalRoute.of(context)?.isCurrent != true ||
        (event is! KeyDownEvent && event is! KeyRepeatEvent)) {
      return .ignored;
    }
    final keyboard = HardwareKeyboard.instance;
    if (keyboard.isControlPressed ||
        keyboard.isMetaPressed ||
        keyboard.isAltPressed) {
      return .ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.numpadEnter) {
      if (event is KeyDownEvent) {
        _save();
      }
      return .handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      if (event is KeyDownEvent) {
        Navigator.pop(context);
      }
      return .handled;
    }
    final key =
        event.logicalKey == LogicalKeyboardKey.backspace ||
            event.logicalKey == LogicalKeyboardKey.delete
        ? AmountInputKey.backspace
        : AmountInputKey.fromCharacter(event.character);
    if (key == null) {
      return .ignored;
    }
    bloc.add(BudgetAmountKeyPressed(key));
    return .handled;
  }

  bool _beginDetail() {
    if (_detailOpen || bloc.state.busy) {
      return false;
    }
    setState(() => _detailOpen = true);
    _amountFocus.unfocus();
    return true;
  }

  void _endDetail() {
    if (mounted) {
      setState(() => _detailOpen = false);
      _amountFocus.requestFocus();
    }
  }

  Future<void> _chooseMonth() async {
    if (!_beginDetail()) {
      return;
    }
    try {
      final month = await showAppDatePicker(
        context,
        initialDate: bloc.state.month,
        mode: .month,
      );
      if (month != null && mounted) {
        bloc.add(BudgetMonthChanged(month));
      }
    } finally {
      _endDetail();
    }
  }

  Future<void> _chooseCategory() async {
    final budgetBloc = bloc;
    if (budgetBloc.state.original != null || !_beginDetail()) {
      return;
    }
    try {
      ModalRoute<String>? route;
      final selected = await showModalBottomSheet<String>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        showDragHandle: false,
        shape: const RoundedRectangleBorder(
          borderRadius: AppSheetHeaderTokens.borderRadius,
        ),
        clipBehavior: .antiAlias,
        sheetAnimationStyle: AppMotion.quickSheet,
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
        builder: (sheetContext) {
          route = ModalRoute.of<String>(sheetContext);
          return SizedBox(
            height: double.infinity,
            child: BlocBuilder<BudgetBloc, BudgetState>(
              bloc: budgetBloc,
              builder: (context, state) => CategorySelectionSheet(
                categories: state.categories,
                selectedId: state.categoryId,
              ),
            ),
          );
        },
      );
      await route?.completed;
      if (selected != null && mounted && !budgetBloc.isClosed) {
        budgetBloc.add(BudgetCategorySelected(selected));
      }
    } finally {
      _endDetail();
    }
  }

  void _save() => bloc.add(const BudgetSaveRequested());

  @override
  Widget build(BuildContext context) => BlocListener<AppBloc, AppState>(
    listenWhen: (previous, current) =>
        current.ledger != null && previous.ledger != current.ledger,
    listener: (context, state) => bloc.add(BudgetLedgerUpdated(state.ledger!)),
    child: BlocConsumer<BudgetBloc, BudgetState>(
      listenWhen: (previous, current) =>
          current.effect != null && previous.effect?.id != current.effect?.id,
      listener: (context, state) {
        final effect = state.effect!;
        bloc.add(BudgetEffectHandled(effect.id));
        if (ModalRoute.of(context)?.isCurrent == true) {
          if (effect is BudgetSavedEffect) {
            Navigator.pop<DateTime>(context, effect.month);
          } else if (effect is CloseFormEffect) {
            Navigator.pop<DateTime>(context);
          }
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
      builder: (context, state) {
        final enabled = !state.busy && !_detailOpen;
        return Focus(
          focusNode: _amountFocus,
          autofocus: true,
          onKeyEvent: _handleKey,
          child: SafeArea(
            top: false,
            child: LayoutBuilder(
              builder: (context, constraints) => _BudgetEditorLayout(
                availableHeight: constraints.maxHeight,
                header: AppSheetHeader(
                  title: context.l10n.monthlyBudget,
                  onClose: enabled ? () => Navigator.pop(context) : null,
                  padding: AppBudgetEditorTokens.headerPadding,
                  secondaryAction: state.original == null
                      ? null
                      : AppDeleteActionsMenu(
                          enabled: enabled,
                          tooltip: context.l10n.budgetActions,
                          label: context.l10n.deleteBudget,
                          onDelete: () =>
                              bloc.add(const BudgetDeleteRequested()),
                        ),
                  trailing: IconButton.outlined(
                    tooltip: context.l10n.saveBudget,
                    onPressed: enabled ? _save : null,
                    style: AppOutlinedActionTokens.iconStyleFor(
                      context,
                      enabled: enabled,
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
                ),
                fields: _BudgetEditorFields(
                  state: state,
                  enabled: enabled,
                  onMonth: _chooseMonth,
                  onCategory: _chooseCategory,
                  onAmount: _amountFocus.requestFocus,
                ),
                keypad: AppAmountKeypad(
                  keyHeight: AppAmountKeypadTokens.keyHeightFor(
                    context,
                    constraints.maxHeight,
                  ),
                  fractionDigits: state.ledger.currency.digits,
                  enabled: enabled,
                  onKeyPressed: (key) => bloc.add(BudgetAmountKeyPressed(key)),
                  onClear: () => bloc.add(const BudgetAmountCleared()),
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}

class _BudgetEditorFields extends StatelessWidget {
  const _BudgetEditorFields({
    required this.state,
    required this.enabled,
    required this.onMonth,
    required this.onCategory,
    required this.onAmount,
  });

  final BudgetState state;
  final bool enabled;
  final VoidCallback onMonth;
  final VoidCallback onCategory;
  final VoidCallback onAmount;

  @override
  Widget build(BuildContext context) {
    final selected = state.categoryId == null
        ? null
        : state.ledger.category(state.categoryId!);
    final amountError = state.amountError;
    final failure = state.error;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Align(
          alignment: .centerLeft,
          child: Tooltip(
            message: context.l10n.chooseAMonth,
            child: AppSecondaryButton.icon(
              onPressed: enabled ? onMonth : null,
              style: AppBudgetEditorTokens.monthStyleFor(context),
              icon: const Icon(
                Icons.calendar_month_outlined,
                size: AppOutlinedActionTokens.iconSize,
              ),
              label: Text(
                DateFormat.yMMMM(context.localeName).format(state.month),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        AppAmountInputField(
          label: context.l10n.spendingLimit,
          amount: state.amount,
          currency: state.ledger.currency,
          presentation: .outlined,
          enabled: enabled,
          onTap: onAmount,
          error: amountError == null
              ? null
              : friendlyError(context, amountError),
        ),
        const SizedBox(height: AppSpacing.md),
        _BudgetCategoryField(
          category: selected,
          onTap: enabled && state.original == null ? onCategory : null,
        ),
        if (failure != null && amountError == null) ...[
          const SizedBox(height: AppSpacing.md),
          Semantics(
            liveRegion: true,
            child: Text(
              friendlyError(context, failure),
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.error,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _BudgetEditorLayout extends StatelessWidget {
  const _BudgetEditorLayout({
    required this.availableHeight,
    required this.header,
    required this.fields,
    required this.keypad,
  });

  final double availableHeight;
  final Widget header;
  final Widget fields;
  final Widget keypad;

  @override
  Widget build(BuildContext context) {
    if (AppBudgetEditorTokens.scrollEntireFormFor(context, availableHeight)) {
      return SingleChildScrollView(
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .stretch,
          children: [
            header,
            Padding(
              padding: const .fromLTRB(
                AppSpacing.xxl,
                0,
                AppSpacing.xxl,
                AppSpacing.md,
              ),
              child: fields,
            ),
            Padding(
              padding: const .fromLTRB(
                AppSpacing.xxl,
                AppSpacing.sm,
                AppSpacing.xxl,
                AppSpacing.sm,
              ),
              child: keypad,
            ),
          ],
        ),
      );
    }
    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: .stretch,
      children: [
        header,
        // Use the fields' natural height until the available space runs out.
        Flexible(
          child: SingleChildScrollView(
            padding: const .fromLTRB(
              AppSpacing.xxl,
              0,
              AppSpacing.xxl,
              AppSpacing.md,
            ),
            child: fields,
          ),
        ),
        Padding(
          padding: const .fromLTRB(
            AppSpacing.xxl,
            AppSpacing.sm,
            AppSpacing.xxl,
            AppSpacing.sm,
          ),
          child: keypad,
        ),
      ],
    );
  }
}

class _BudgetCategoryField extends StatelessWidget {
  const _BudgetCategoryField({required this.category, required this.onTap});

  final Category? category;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final selected = category;
    return MergeSemantics(
      child: Semantics(
        button: onTap != null,
        child: AppCard(
          padding: .zero,
          border: AppBudgetEditorTokens.categoryBorderFor(context),
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const .all(AppSpacing.lg),
              child: Row(
                children: [
                  ExcludeSemantics(
                    child: selected == null
                        ? const AppPreferenceIconBadge(
                            icon: Icons.category_outlined,
                          )
                        : CategoryAvatar(selected),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          context.l10n.category,
                          style: context.textTheme.bodySmall,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          selected?.label(context.l10n) ??
                              context.l10n.chooseACategory,
                          style: AppBudgetEditorTokens.categoryFor(context),
                        ),
                      ],
                    ),
                  ),
                  if (onTap != null) ...[
                    const SizedBox(width: AppSpacing.md),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
