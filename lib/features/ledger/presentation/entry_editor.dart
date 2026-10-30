import 'package:cashify/app/app_bloc.dart';
import 'package:cashify/app/presentation_effect.dart';
import 'package:cashify/core/amount_input.dart';
import 'package:cashify/features/advertising/domain/interstitial_advertising.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/subscription/presentation/paywall_screen.dart';
import 'package:cashify/shared/feedback/notice_text.dart';
import 'package:cashify/shared/localization.dart';
import 'package:cashify/shared/theme/app_tokens.dart';
import 'package:cashify/shared/theme/entry_editor_tokens.dart';
import 'package:cashify/shared/theme/neutral_surface_theme.dart';
import 'package:cashify/shared/theme/outlined_action_tokens.dart';
import 'package:cashify/shared/theme/sheet_header_tokens.dart';
import 'package:cashify/shared/ui_kit/adaptive_date_picker.dart';
import 'package:cashify/shared/ui_kit/amount_keypad.dart';
import 'package:cashify/shared/ui_kit/app_widgets.dart';
import 'package:cashify/shared/ui_kit/notice_snack_bar.dart';
import 'package:cashify/shared/ui_kit/sheet_header.dart';
import 'package:cashify/shared/ui_kit/undo_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'entry_actions_menu.dart';
import 'entry_bloc/entry_bloc.dart';
import 'entry_category_carousel.dart';
import 'entry_category_selection_sheet.dart';
import 'entry_form_fields.dart';
import 'entry_metadata_bar.dart';
import 'entry_note_editor.dart';
import 'home_bloc/home_bloc.dart';

Future<void> openEditor(
  BuildContext context,
  Ledger ledger, {
  Transaction? entry,
}) async {
  final home = context.read<HomeBloc>();
  final advertising = context.read<InterstitialAdvertising>();
  final tab = home.state.tab;
  ModalRoute<_EntryEditorResult>? sheetRoute;
  final result = await showModalBottomSheet<_EntryEditorResult>(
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
    builder: (sheetContext) {
      sheetRoute = ModalRoute.of<_EntryEditorResult>(sheetContext);
      return SizedBox(
        height: double.infinity,
        child: BlocProvider.value(
          value: home,
          child: EntryEditor(ledger: ledger, entry: entry),
        ),
      );
    },
  );
  await sheetRoute?.completed;
  if (result == .expenseCreated || result == .incomeCreated) {
    final opportunity = Stopwatch()..start();
    await advertising.afterOperationCreated(
      canPresent: () =>
          context.mounted &&
          !home.isClosed &&
          home.state.tab == tab &&
          home.state.discovery == .completed &&
          opportunity.elapsed < const Duration(seconds: 2) &&
          WidgetsBinding.instance.lifecycleState == .resumed &&
          ModalRoute.of(context)?.isCurrent == true,
    );
  }
  if (!context.mounted) {
    return;
  }
  final notice = switch (result) {
    .expenseCreated => (
      message: context.l10n.expenseAdded,
      icon: Icons.north_east_rounded,
      color: context.colors.expense,
    ),
    .incomeCreated => (
      message: context.l10n.incomeAdded,
      icon: Icons.south_west_rounded,
      color: context.colors.income,
    ),
    .updated => (
      message: context.l10n.transactionUpdated,
      icon: Icons.check_rounded,
      color: context.colorScheme.primary,
    ),
    null => null,
  };
  if (notice != null) {
    showAppNoticeSnackBar(
      context,
      notice.message,
      icon: notice.icon,
      accentColor: notice.color,
    );
  }
}

enum _EntryEditorResult { expenseCreated, incomeCreated, updated }

class EntryEditor extends StatelessWidget {
  const EntryEditor({super.key, required this.ledger, this.entry});

  final Ledger ledger;
  final Transaction? entry;

  @override
  Widget build(BuildContext context) => Theme(
    data: AppNeutralSurfaceTheme.build(context.theme),
    child: BlocProvider<EntryBloc>(
      create: (context) => EntryBloc(
        repository: context.read<LedgerRepository>(),
        ledger: ledger,
        entry: entry,
      ),
      child: const _EntryEditorView(),
    ),
  );
}

class _EntryEditorView extends StatefulWidget {
  const _EntryEditorView();

  @override
  State<_EntryEditorView> createState() => _EntryEditorState();
}

class _EntryEditorState extends State<_EntryEditorView> {
  final FocusNode _amountFocus = .new();
  bool _detailOpen = false;

  EntryBloc get bloc => context.read<EntryBloc>();

  bool get saving => bloc.state.busy;

  @override
  void dispose() {
    _amountFocus.dispose();
    super.dispose();
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (saving ||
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
        save();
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
    bloc.add(EntryAmountKeyPressed(key));
    return .handled;
  }

  @override
  Widget build(BuildContext context) => BlocListener<AppBloc, AppState>(
    listenWhen: (previous, current) =>
        current.ledger != null && previous.ledger != current.ledger,
    listener: (context, state) => bloc.add(EntryLedgerUpdated(state.ledger!)),
    child: BlocConsumer<EntryBloc, EntryState>(
      listenWhen: (previous, current) =>
          current.effect != null && previous.effect?.id != current.effect?.id,
      listener: (context, state) {
        final effect = state.effect!;
        bloc.add(EntryEffectHandled(effect.id));
        if (effect is CloseFormEffect) {
          final _EntryEditorResult result = state.original != null
              ? .updated
              : switch (state.type) {
                  .expense => .expenseCreated,
                  .income => .incomeCreated,
                };
          Navigator.pop<_EntryEditorResult>(context, result);
        }
        if (effect is EntryDeletedEffect) {
          deleted(effect);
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
      builder: (context, state) => Focus(
        focusNode: _amountFocus,
        autofocus: true,
        onKeyEvent: _handleKey,
        child: SafeArea(
          top: false,
          child: LayoutBuilder(
            builder: (context, constraints) =>
                _buildLayout(context, state, constraints),
          ),
        ),
      ),
    ),
  );

  Widget _buildLayout(
    BuildContext context,
    EntryState state,
    BoxConstraints constraints,
  ) {
    final keypad = AppAmountKeypad(
      keyHeight: AppEntryEditorTokens.keyHeightFor(
        context,
        constraints.maxHeight,
      ),
      fractionDigits: state.ledger.currency.digits,
      enabled: !state.busy && !_detailOpen,
      onKeyPressed: (key) => bloc.add(EntryAmountKeyPressed(key)),
      onClear: () => bloc.add(const EntryAmountCleared()),
    );
    if (AppEntryEditorTokens.scrollEntireFormFor(
      context,
      constraints.maxHeight,
    )) {
      // A landscape screen or large accessibility text must never squeeze
      // fixed header/keypad controls into less space than their tap targets.
      return SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context, state),
            Padding(
              padding: const .fromLTRB(
                AppSpacing.xxl,
                0,
                AppSpacing.xxl,
                AppSpacing.sm,
              ),
              child: Column(
                children: [
                  _buildFields(context, state),
                  const SizedBox(height: AppSpacing.lg),
                  keypad,
                ],
              ),
            ),
          ],
        ),
      );
    }
    return Column(
      children: [
        _buildHeader(context, state),
        Expanded(
          child: SingleChildScrollView(
            padding: const .fromLTRB(
              AppSpacing.xxl,
              0,
              AppSpacing.xxl,
              AppSpacing.sm,
            ),
            child: _buildFields(context, state),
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

  Widget _buildHeader(BuildContext context, EntryState state) {
    final enabled = !state.busy && !_detailOpen;
    return AppSheetHeader(
      title: state.original == null
          ? context.l10n.newTransaction
          : context.l10n.editTransaction,
      onClose: enabled ? () => Navigator.pop(context) : null,
      secondaryAction: state.original == null
          ? null
          : EntryActionsMenu(enabled: enabled, onDelete: remove),
      trailing: IconButton.outlined(
        tooltip: context.l10n.saveTransaction,
        onPressed: enabled ? save : null,
        style: AppOutlinedActionTokens.iconStyleFor(context, enabled: enabled),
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
    );
  }

  Widget _buildFields(BuildContext context, EntryState state) {
    final enabled = !state.busy && !_detailOpen;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        EntryTypeSelector(
          type: state.type,
          enabled: enabled,
          onSelected: (type) => bloc.add(EntryTypeSelected(type)),
        ),
        const SizedBox(height: AppSpacing.md),
        EntryAmountField(
          amount: state.amount,
          currency: state.ledger.currency,
          enabled: enabled,
          onTap: _amountFocus.requestFocus,
          error: state.amountError == null
              ? null
              : friendlyError(context, state.amountError!),
        ),
        const SizedBox(height: AppSpacing.md),
        EntryMetadataBar(
          date: state.date,
          note: state.note,
          enabled: enabled,
          onDate: _chooseDate,
          onNote: _editNote,
        ),
        const SizedBox(height: AppSpacing.sm),
        EntryCategoryCarousel(
          categories: state.categories,
          selectedId: state.categoryId,
          enabled: enabled,
          onSelected: (id) => bloc.add(EntryCategorySelected(id)),
          onAllCategories: _chooseCategory,
        ),
        if (state.formError != null)
          Padding(
            padding: const .only(top: AppSpacing.sm),
            child: Semantics(
              liveRegion: true,
              child: Text(
                friendlyError(context, state.formError!),
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.error,
                ),
              ),
            ),
          ),
      ],
    );
  }

  bool _beginDetail() {
    if (saving || _detailOpen) {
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

  Future<void> _chooseCategory() async {
    if (!_beginDetail()) {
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
            child: BlocProvider.value(
              value: bloc,
              child: const EntryCategorySelectionSheet(),
            ),
          );
        },
      );
      await route?.completed;
      if (selected != null && mounted) {
        bloc.add(EntryCategorySelected(selected));
      }
    } finally {
      _endDetail();
    }
  }

  Future<void> _chooseDate() async {
    if (!_beginDetail()) {
      return;
    }
    try {
      final selected = await showAppDatePicker(
        context,
        initialDate: bloc.state.date,
      );
      if (selected != null && mounted) {
        bloc.add(EntryDateSelected(selected));
      }
    } finally {
      _endDetail();
    }
  }

  Future<void> _editNote() async {
    if (!_beginDetail()) {
      return;
    }
    try {
      ModalRoute<String>? route;
      final value = await showModalBottomSheet<String>(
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
          return EntryNoteEditor(initialValue: bloc.state.note);
        },
      );
      await route?.completed;
      if (value != null && mounted) {
        bloc.add(EntryNoteChanged(value));
      }
    } finally {
      _endDetail();
    }
  }

  void save() {
    if (!saving && !_detailOpen) {
      bloc.add(const EntrySaveRequested());
    }
  }

  Future<void> remove() async {
    if (saving || _detailOpen || bloc.state.original == null) {
      return;
    }
    final confirmed = await showAppConfirmation(
      context,
      context.l10n.deleteTransaction,
      context.l10n.deleteTransactionConfirmation,
      action: context.l10n.deleteAction,
      emphasis: .cancel,
    );
    if (confirmed && mounted) {
      bloc.add(const EntryDeleteRequested());
    }
  }

  void deleted(EntryDeletedEffect effect) {
    final home = context.read<HomeBloc>();
    showAppUndoSnackBar(
      context,
      message: context.l10n.transactionDeleted,
      actionLabel: context.l10n.undo,
      onUndo: () {
        if (!home.isClosed) {
          home.add(HomeUndoRequested(effect.entry, effect.currency));
        }
      },
    );
    Navigator.pop(context);
  }
}
