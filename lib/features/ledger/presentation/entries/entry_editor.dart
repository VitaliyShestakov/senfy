import 'package:cashify/app/app_bloc.dart';
import 'package:cashify/core/amount_input.dart';
import 'package:cashify/features/advertising/domain/interstitial_advertising.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/presentation/entries/bloc/entry_bloc.dart';
import 'package:cashify/features/ledger/presentation/entries/entry_category_selection_sheet.dart';
import 'package:cashify/features/ledger/presentation/entries/entry_effect.dart';
import 'package:cashify/features/ledger/presentation/entries/entry_note_editor.dart';
import 'package:cashify/features/ledger/presentation/entries/theme/entry_category_carousel_tokens.dart';
import 'package:cashify/features/ledger/presentation/entries/theme/entry_editor_tokens.dart';
import 'package:cashify/features/ledger/presentation/entries/theme/entry_metadata_tokens.dart';
import 'package:cashify/features/ledger/presentation/home/bloc/home_bloc.dart';
import 'package:cashify/features/ledger/presentation/shared/category_visuals.dart';
import 'package:cashify/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:cashify/features/subscription/presentation/paywall/paywall_screen.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/feedback/friendly_error.dart';
import 'package:cashify/shared/feedback/notice_text.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:cashify/shared/theme/components/amount_keypad_tokens.dart';
import 'package:cashify/shared/theme/components/floating_glass_tokens.dart';
import 'package:cashify/shared/theme/components/outlined_action_tokens.dart';
import 'package:cashify/shared/theme/components/sheet_header_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/theme/foundations/neutral_surface_theme.dart';
import 'package:cashify/shared/ui_kit/buttons/app_text_button.dart';
import 'package:cashify/shared/ui_kit/feedback/app_confirmation.dart';
import 'package:cashify/shared/ui_kit/feedback/app_message.dart';
import 'package:cashify/shared/ui_kit/feedback/notice_snack_bar.dart';
import 'package:cashify/shared/ui_kit/feedback/undo_snack_bar.dart';
import 'package:cashify/shared/ui_kit/inputs/amount_keypad.dart';
import 'package:cashify/shared/ui_kit/layout/sheet_header.dart';
import 'package:cashify/shared/ui_kit/pickers/adaptive_date_picker.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:g1455/g1455.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;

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
            builder: (context, constraints) => _EntryEditorLayout(
              constraints: constraints,
              header: _EntryEditorHeader(
                state: state,
                enabled: !state.busy && !_detailOpen,
                onClose: () => Navigator.pop(context),
                onSave: save,
                onDelete: remove,
              ),
              fields: _EntryEditorFields(
                state: state,
                enabled: !state.busy && !_detailOpen,
                onTypeSelected: (type) => bloc.add(EntryTypeSelected(type)),
                onAmountTap: _amountFocus.requestFocus,
                onDate: _chooseDate,
                onNote: _editNote,
                onCategorySelected: (id) => bloc.add(EntryCategorySelected(id)),
                onAllCategories: _chooseCategory,
              ),
              keypad: AppAmountKeypad(
                keyHeight: AppAmountKeypadTokens.keyHeightFor(
                  context,
                  constraints.maxHeight,
                ),
                fractionDigits: state.ledger.currency.digits,
                enabled: !state.busy && !_detailOpen,
                onKeyPressed: (key) => bloc.add(EntryAmountKeyPressed(key)),
                onClear: () => bloc.add(const EntryAmountCleared()),
              ),
            ),
          ),
        ),
      ),
    ),
  );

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

enum _EntryAction { delete }

class _EntryActionsMenu extends StatelessWidget {
  const _EntryActionsMenu({required this.enabled, required this.onDelete});

  final bool enabled;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) => PopupMenuButton<_EntryAction>(
    enabled: enabled,
    tooltip: context.l10n.transactionActions,
    icon: const Icon(Icons.more_horiz_rounded),
    style: AppEntryEditorTokens.menuButtonFor(context),
    position: .under,
    offset: AppEntryEditorTokens.menuOffset,
    color: context.colorScheme.surface,
    surfaceTintColor: AppColors.transparent,
    shape: AppEntryEditorTokens.menuShapeFor(context),
    clipBehavior: .antiAlias,
    constraints: AppEntryEditorTokens.menuConstraints,
    menuPadding: const .symmetric(vertical: AppSpacing.xs),
    elevation: 8,
    shadowColor: context.colorScheme.shadow.withValues(alpha: .18),
    onSelected: (action) {
      switch (action) {
        case .delete:
          onDelete();
      }
    },
    itemBuilder: (context) => <PopupMenuEntry<_EntryAction>>[
      PopupMenuItem<_EntryAction>(
        value: .delete,
        height: AppEntryEditorTokens.menuItemHeight,
        padding: AppEntryEditorTokens.menuItemPadding,
        child: Row(
          children: [
            Icon(
              Icons.delete_outline_rounded,
              size: 20,
              color: context.colorScheme.error,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                context.l10n.deleteTransaction,
                style: AppEntryEditorTokens.menuLabelFor(context),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

class _EntryCategoryCarousel extends StatefulWidget {
  const _EntryCategoryCarousel({
    required this.categories,
    required this.selectedId,
    required this.enabled,
    required this.onSelected,
    required this.onAllCategories,
  });

  final List<Category> categories;
  final String? selectedId;
  final bool enabled;
  final ValueChanged<String> onSelected;
  final VoidCallback onAllCategories;

  @override
  State<_EntryCategoryCarousel> createState() => _EntryCategoryCarouselState();
}

class _EntryCategoryCarouselState extends State<_EntryCategoryCarousel> {
  final ScrollController _scroll = .new(keepScrollOffset: false);
  (int, double, double, TextDirection)? _selectionLayout;

  @override
  void didUpdateWidget(_EntryCategoryCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!listEquals(
      oldWidget.categories
          .map((category) => category.id)
          .toList(growable: false),
      widget.categories.map((category) => category.id).toList(growable: false),
    )) {
      _selectionLayout = null;
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: .stretch,
    children: [
      Wrap(
        alignment: .spaceBetween,
        crossAxisAlignment: .center,
        spacing: AppSpacing.md,
        children: [
          Semantics(
            header: true,
            child: Text(
              context.l10n.category,
              style: AppEntryCategoryCarouselTokens.titleFor(context),
            ),
          ),
          AppTextButton(
            onPressed: widget.enabled ? widget.onAllCategories : null,
            style: AppEntryCategoryCarouselTokens.allCategoriesStyleFor(
              context,
            ),
            child: Row(
              mainAxisSize: .min,
              children: [
                Flexible(child: Text(context.l10n.allCategories)),
                const SizedBox(width: AppSpacing.xs),
                const Icon(Icons.chevron_right_rounded, size: 20),
              ],
            ),
          ),
        ],
      ),
      if (widget.categories.isEmpty)
        Padding(
          padding: const .symmetric(vertical: AppSpacing.md),
          child: Text(
            context.l10n.noAvailableCategories,
            style: context.textTheme.bodyMedium,
          ),
        )
      else
        LayoutBuilder(
          builder: (context, constraints) {
            final width = AppEntryCategoryCarouselTokens.widthFor(context);
            final selectedIndex = widget.categories.indexWhere(
              (category) => category.id == widget.selectedId,
            );
            final layout = (
              selectedIndex,
              width,
              constraints.maxWidth,
              Directionality.of(context),
            );
            if (_selectionLayout != layout) {
              _selectionLayout = layout;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted && _selectionLayout == layout) {
                  _revealSelection(selectedIndex, width);
                }
              });
            }
            return SizedBox(
              height: AppEntryCategoryCarouselTokens.heightFor(context),
              child: ListView.separated(
                controller: _scroll,
                primary: false,
                padding: .zero,
                scrollDirection: .horizontal,
                itemCount: widget.categories.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(width: AppEntryCategoryCarouselTokens.gap),
                itemBuilder: (context, index) {
                  final category = widget.categories[index];
                  return SizedBox(
                    width: width,
                    child: _CategoryCard(
                      key: ValueKey<String>(category.id),
                      category: category,
                      selected: category.id == widget.selectedId,
                      enabled: widget.enabled,
                      onTap: () => widget.onSelected(category.id),
                    ),
                  );
                },
              ),
            );
          },
        ),
    ],
  );

  void _revealSelection(int index, double width) {
    if (!_scroll.hasClients || !_scroll.position.hasContentDimensions) {
      return;
    }
    final position = _scroll.position;
    final start = index < 0
        ? 0.0
        : index * (width + AppEntryCategoryCarouselTokens.gap);
    final end = start + width;
    final target = index < 0 || start < position.pixels
        ? start
        : end > position.pixels + position.viewportDimension
        ? end - position.viewportDimension
        : position.pixels;
    final offset = target.clamp(0.0, position.maxScrollExtent);
    if ((offset - position.pixels).abs() > .5) {
      _scroll.jumpTo(offset);
    }
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    super.key,
    required this.category,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final Category category;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = category.label(context.l10n);
    final color = Color(category.color);
    return Semantics(
      label: label,
      selected: selected,
      button: true,
      enabled: enabled,
      onTap: enabled ? onTap : null,
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: Material(
          color: AppEntryCategoryCarouselTokens.backgroundFor(
            context,
            categoryColor: color,
            selected: selected,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: .circular(AppRadii.control),
            side: AppEntryCategoryCarouselTokens.outlineFor(
              context,
              categoryColor: color,
              selected: selected,
            ),
          ),
          clipBehavior: .antiAlias,
          child: InkWell(
            excludeFromSemantics: true,
            onTap: enabled ? onTap : null,
            child: ExcludeSemantics(
              child: Stack(
                fit: .expand,
                children: [
                  Padding(
                    padding: const .all(AppEntryCategoryCarouselTokens.inset),
                    child: Column(
                      children: [
                        Icon(
                          categoryIcons[category.icon],
                          size: AppEntryCategoryCarouselTokens.iconSize,
                          color: color.withValues(alpha: enabled ? 1 : .4),
                        ),
                        const SizedBox(
                          height: AppEntryCategoryCarouselTokens.gap,
                        ),
                        SizedBox(
                          height: AppEntryCategoryCarouselTokens.labelHeightFor(
                            context,
                          ),
                          child: Text(
                            label,
                            maxLines: AppEntryCategoryCarouselTokens.labelLines,
                            overflow: .ellipsis,
                            textAlign: .center,
                            style: AppEntryCategoryCarouselTokens.labelFor(
                              context,
                              enabled: enabled,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (selected)
                    PositionedDirectional(
                      top: AppSpacing.xs,
                      end: AppSpacing.xs,
                      child: Icon(
                        Icons.check_circle_rounded,
                        size: AppEntryCategoryCarouselTokens.labelSize,
                        color: context.colorScheme.onSurface,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EntryTypeSelector extends StatelessWidget {
  const _EntryTypeSelector({
    required this.type,
    required this.enabled,
    required this.onSelected,
  });

  final EntryType type;
  final bool enabled;
  final ValueChanged<EntryType> onSelected;

  @override
  Widget build(BuildContext context) => Row(
    children: List<Widget>.generate(3, (index) {
      if (index == 1) {
        return const SizedBox(width: AppSpacing.sm);
      }
      final item = index == 0 ? EntryType.expense : EntryType.income;
      final selected = type == item;
      final color = item == .expense
          ? context.colors.expense
          : context.colors.income;
      return Expanded(
        child: Semantics(
          selected: selected,
          inMutuallyExclusiveGroup: true,
          child: Material(
            color: selected
                ? Color.alphaBlend(
                    color.withValues(alpha: .08),
                    context.colorScheme.surface,
                  )
                : context.colorScheme.surfaceContainerLow,
            shape: RoundedRectangleBorder(
              borderRadius: .circular(AppRadii.control),
              side: BorderSide(
                color: selected
                    ? color.withValues(alpha: .4)
                    : context.colorScheme.outlineVariant,
              ),
            ),
            clipBehavior: .antiAlias,
            child: InkWell(
              onTap: enabled ? () => onSelected(item) : null,
              child: Padding(
                padding: const .symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.md,
                ),
                child: Row(
                  mainAxisAlignment: .center,
                  children: [
                    Icon(
                      item == .expense
                          ? Icons.north_east_rounded
                          : Icons.south_west_rounded,
                      color: color,
                      size: 20,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Flexible(
                      child: Text(
                        item == .expense
                            ? context.l10n.expense
                            : context.l10n.income,
                        textAlign: .center,
                        style: context.textTheme.titleSmall?.copyWith(
                          color: selected ? color : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }, growable: false),
  );
}

class _EntryAmountField extends StatelessWidget {
  const _EntryAmountField({
    required this.amount,
    required this.currency,
    required this.enabled,
    required this.onTap,
    this.error,
  });

  final String amount;
  final Currency currency;
  final bool enabled;
  final VoidCallback onTap;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.decimalPattern(context.localeName);
    final parts = amount.replaceAll(',', '.').split('.');
    final whole = int.tryParse(parts.first) ?? 0;
    final value =
        '${formatter.format(whole)}'
        '${parts.length == 2 ? '${formatter.symbols.DECIMAL_SEP}${parts.last}' : ''}';
    return Semantics(
      textField: true,
      label: context.l10n.amount,
      value: '$value ${currency.code}',
      enabled: enabled,
      onTap: enabled ? onTap : null,
      child: Material(
        color: context.colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.card),
          side: BorderSide(
            color: error == null
                ? context.colorScheme.outlineVariant
                : context.colorScheme.error,
          ),
        ),
        clipBehavior: .antiAlias,
        child: InkWell(
          excludeFromSemantics: true,
          onTap: enabled ? onTap : null,
          child: Padding(
            padding: const .all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                ExcludeSemantics(
                  child: Text(
                    context.l10n.amount,
                    style: context.textTheme.bodySmall,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                ExcludeSemantics(
                  child: Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: AppEntryEditorTokens.amountHeightFor(context),
                          child: FittedBox(
                            fit: .scaleDown,
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(
                              value,
                              textDirection: .ltr,
                              style: AppEntryEditorTokens.amountFor(context),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Tooltip(
                        message: currency.code,
                        child: Container(
                          constraints: const BoxConstraints(minWidth: 44),
                          padding: const .all(AppSpacing.md),
                          decoration: BoxDecoration(
                            color: context.colorScheme.surfaceContainerHigh,
                            borderRadius: .circular(AppRadii.control),
                          ),
                          child: Text(
                            currency.symbol,
                            textAlign: .center,
                            style: context.textTheme.titleMedium,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (error != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      error!,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.error,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EntryMetadataBar extends StatelessWidget {
  const _EntryMetadataBar({
    required this.date,
    required this.note,
    required this.enabled,
    required this.onDate,
    required this.onNote,
  });

  final DateTime date;
  final String note;
  final bool enabled;
  final VoidCallback onDate;
  final VoidCallback onNote;

  @override
  Widget build(BuildContext context) {
    final dateLabel = date.year == DateTime.now().year
        ? DateFormat.MMMd(context.localeName).format(date)
        : DateFormat.yMd(context.localeName).format(date);
    final fullDate = DateFormat.yMMMMd(context.localeName).format(date);
    final preview = note.replaceAll(RegExp(r'\s+'), ' ').trim();
    final hasNote = preview.isNotEmpty;
    final noteLabel = hasNote ? preview : context.l10n.addTransactionNote;
    final body = Material(
      color: AppFloatingGlassTokens.overlayFor(context),
      borderRadius: AppEntryMetadataTokens.radius,
      clipBehavior: .antiAlias,
      child: SizedBox(
        height: AppEntryMetadataTokens.heightFor(context),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final dateStyle = AppEntryMetadataTokens.labelFor(
              context,
              enabled: enabled,
              isDate: true,
            );
            final measure = TextPainter(
              text: TextSpan(text: dateLabel, style: dateStyle),
              textDirection: Directionality.of(context),
              textScaler: context.textScaler,
              locale: context.locale,
              maxLines: 1,
            )..layout();
            final dateWidth =
                (measure.width +
                        AppEntryMetadataTokens.iconSize +
                        AppSpacing.sm +
                        AppEntryMetadataTokens.padding.horizontal)
                    .clamp(
                      constraints.maxWidth * .4,
                      constraints.maxWidth * .52,
                    );
            measure.dispose();
            return Row(
              crossAxisAlignment: .stretch,
              children: [
                SizedBox(
                  width: dateWidth,
                  child: _MetadataAction(
                    label: dateLabel,
                    semanticLabel: '${context.l10n.date}: $fullDate',
                    enabled: enabled,
                    onTap: onDate,
                    style: dateStyle,
                    icon: Icon(
                      Icons.calendar_today_outlined,
                      size: AppEntryMetadataTokens.iconSize,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                VerticalDivider(
                  width: 1,
                  thickness: 1,
                  indent: AppEntryMetadataTokens.dividerInset,
                  endIndent: AppEntryMetadataTokens.dividerInset,
                  color: context.colorScheme.outlineVariant,
                ),
                Expanded(
                  child: _MetadataAction(
                    label: noteLabel,
                    semanticLabel: hasNote
                        ? '${context.l10n.transactionNoteLabel}: $note'
                        : context.l10n.addTransactionNote,
                    enabled: enabled,
                    onTap: onNote,
                    style: AppEntryMetadataTokens.labelFor(
                      context,
                      enabled: enabled,
                      isDate: false,
                      placeholder: !hasNote,
                    ),
                    icon: _NoteIcon(hasNote: hasNote, enabled: enabled),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
    return DecoratedBox(
      position: .foreground,
      decoration: BoxDecoration(
        borderRadius: AppEntryMetadataTokens.radius,
        border: Border.fromBorderSide(
          AppFloatingGlassTokens.outlineFor(context),
        ),
      ),
      child: MediaQuery.highContrastOf(context)
          ? body
          : GlassSurface(
              borderRadius: AppEntryMetadataTokens.radius,
              finish: AppFloatingGlassTokens.finishFor(context),
              child: body,
            ),
    );
  }
}

class _MetadataAction extends StatelessWidget {
  const _MetadataAction({
    required this.label,
    required this.semanticLabel,
    required this.icon,
    required this.style,
    required this.enabled,
    required this.onTap,
  });

  final String label;
  final String semanticLabel;
  final Widget icon;
  final TextStyle style;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    label: semanticLabel,
    button: true,
    enabled: enabled,
    onTap: enabled ? onTap : null,
    child: Tooltip(
      message: semanticLabel,
      excludeFromSemantics: true,
      child: InkWell(
        excludeFromSemantics: true,
        onTap: enabled ? onTap : null,
        child: ExcludeSemantics(
          child: Padding(
            padding: AppEntryMetadataTokens.padding,
            child: Row(
              children: [
                icon,
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: .ellipsis,
                    style: style,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class _NoteIcon extends StatelessWidget {
  const _NoteIcon({required this.hasNote, required this.enabled});

  final bool hasNote;
  final bool enabled;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: AppEntryMetadataTokens.iconSize,
    child: Stack(
      clipBehavior: .none,
      children: [
        Icon(
          Icons.chat_bubble_outline_rounded,
          size: AppEntryMetadataTokens.iconSize,
          color: context.colorScheme.onSurfaceVariant,
        ),
        if (!hasNote)
          PositionedDirectional(
            top: -2,
            end: -2,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                shape: .circle,
              ),
              child: SizedBox.square(
                dimension: AppEntryMetadataTokens.plusBackgroundSize,
                child: Icon(
                  Icons.add_rounded,
                  size: AppEntryMetadataTokens.plusSize,
                  color: enabled
                      ? context.colorScheme.primary
                      : context.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

class _EntryEditorLayout extends StatelessWidget {
  const _EntryEditorLayout({
    required this.constraints,
    required this.header,
    required this.fields,
    required this.keypad,
  });

  final BoxConstraints constraints;
  final Widget header;

  final Widget fields;
  final Widget keypad;

  @override
  Widget build(BuildContext context) {
    if (AppEntryEditorTokens.scrollEntireFormFor(
      context,
      constraints.maxHeight,
    )) {
      // A landscape screen or large accessibility text must never squeeze
      // fixed header/keypad controls into less space than their tap targets.
      return SingleChildScrollView(
        child: Column(
          children: [
            header,
            Padding(
              padding: const .fromLTRB(
                AppSpacing.xxl,
                0,
                AppSpacing.xxl,
                AppSpacing.sm,
              ),
              child: Column(
                children: [
                  fields,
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
        header,
        Expanded(
          child: SingleChildScrollView(
            padding: const .fromLTRB(
              AppSpacing.xxl,
              0,
              AppSpacing.xxl,
              AppSpacing.sm,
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

class _EntryEditorHeader extends StatelessWidget {
  const _EntryEditorHeader({
    required this.state,
    required this.enabled,
    required this.onClose,
    required this.onSave,
    required this.onDelete,
  });

  final EntryState state;
  final bool enabled;

  final VoidCallback onClose;
  final VoidCallback onSave;

  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return AppSheetHeader(
      title: state.original == null
          ? context.l10n.newTransaction
          : context.l10n.editTransaction,
      onClose: enabled ? onClose : null,
      secondaryAction: state.original == null
          ? null
          : _EntryActionsMenu(enabled: enabled, onDelete: onDelete),
      trailing: IconButton.outlined(
        tooltip: context.l10n.saveTransaction,
        onPressed: enabled ? onSave : null,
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
}

class _EntryEditorFields extends StatelessWidget {
  const _EntryEditorFields({
    required this.state,
    required this.enabled,
    required this.onTypeSelected,
    required this.onAmountTap,
    required this.onDate,
    required this.onNote,
    required this.onCategorySelected,
    required this.onAllCategories,
  });

  final EntryState state;
  final bool enabled;

  final ValueChanged<EntryType> onTypeSelected;
  final VoidCallback onAmountTap;

  final VoidCallback onDate;
  final VoidCallback onNote;

  final ValueChanged<String> onCategorySelected;
  final VoidCallback onAllCategories;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        _EntryTypeSelector(
          type: state.type,
          enabled: enabled,
          onSelected: onTypeSelected,
        ),
        const SizedBox(height: AppSpacing.md),
        _EntryAmountField(
          amount: state.amount,
          currency: state.ledger.currency,
          enabled: enabled,
          onTap: onAmountTap,
          error: state.amountError == null
              ? null
              : friendlyError(context, state.amountError!),
        ),
        const SizedBox(height: AppSpacing.md),
        _EntryMetadataBar(
          date: state.date,
          note: state.note,
          enabled: enabled,
          onDate: onDate,
          onNote: onNote,
        ),
        const SizedBox(height: AppSpacing.sm),
        _EntryCategoryCarousel(
          categories: state.categories,
          selectedId: state.categoryId,
          enabled: enabled,
          onSelected: onCategorySelected,
          onAllCategories: onAllCategories,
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
}
