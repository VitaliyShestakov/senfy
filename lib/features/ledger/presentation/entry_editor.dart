import 'package:cashify/app/app_bloc.dart';
import 'package:cashify/app/presentation_effect.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/subscription/presentation/paywall_screen.dart';
import 'package:cashify/shared/feedback/notice_text.dart';
import 'package:cashify/shared/localization.dart';
import 'package:cashify/shared/theme/app_tokens.dart';
import 'package:cashify/shared/ui_kit/app_widgets.dart';
import 'package:cashify/shared/ui_kit/input_decorations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'entry_bloc/entry_bloc.dart';
import 'entry_category_picker.dart';
import 'home_bloc/home_bloc.dart';

Future<void> openEditor(
  BuildContext context,
  Ledger ledger, {
  Transaction? entry,
}) {
  final home = context.read<HomeBloc>();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    sheetAnimationStyle: AppMotion.quickSheet,
    constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
    builder: (_) => BlocProvider.value(
      value: home,
      child: EntryEditor(ledger: ledger, entry: entry),
    ),
  );
}

class EntryEditor extends StatelessWidget {
  const EntryEditor({super.key, required this.ledger, this.entry});

  final Ledger ledger;
  final Transaction? entry;

  @override
  Widget build(BuildContext context) => BlocProvider<EntryBloc>(
    create: (context) => EntryBloc(
      repository: context.read<LedgerRepository>(),
      ledger: ledger,
      entry: entry,
    ),
    child: const _EntryEditorView(),
  );
}

class _EntryEditorView extends StatefulWidget {
  const _EntryEditorView();

  @override
  State<_EntryEditorView> createState() => _EntryEditorState();
}

class _EntryEditorState extends State<_EntryEditorView> {
  late final TextEditingController amount = .new(text: bloc.state.amount);
  late final TextEditingController note = .new(text: bloc.state.note);
  final FocusNode amountFocus = .new();
  final FocusNode noteFocus = .new();
  Animation<double>? _sheetAnimation;
  bool _amountFocusHandled = false;

  EntryBloc get bloc => context.read<EntryBloc>();

  EntryType get type => bloc.state.type;

  DateTime get date => bloc.state.date;

  bool get saving => bloc.state.busy;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_amountFocusHandled || bloc.state.original != null) {
      return;
    }

    final animation = ModalRoute.of(context)?.animation;
    if (!identical(animation, _sheetAnimation)) {
      _sheetAnimation?.removeStatusListener(_onSheetAnimationChanged);
      _sheetAnimation = animation;
      animation?.addStatusListener(_onSheetAnimationChanged);
    }

    if (animation == null || animation.status == .completed) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _focusAmount());
    }
  }

  void _onSheetAnimationChanged(AnimationStatus status) {
    if (status == .completed) {
      _focusAmount();
    }
  }

  void _focusAmount() {
    if (!mounted || _amountFocusHandled) {
      return;
    }
    final animation = _sheetAnimation;
    if (animation != null && animation.status != .completed) {
      return;
    }

    _amountFocusHandled = true;
    // Do not steal focus if the user has already selected another field.
    if (FocusScope.of(context).focusedChild == null) {
      amountFocus.requestFocus();
    }
  }

  @override
  void dispose() {
    _sheetAnimation?.removeStatusListener(_onSheetAnimationChanged);
    amountFocus.dispose();
    noteFocus.dispose();
    amount.dispose();
    note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppBloc, AppState>(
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
            Navigator.pop(context);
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
        builder: (context, state) => AppSheetBody(
          header: _buildHeader(context, state),
          footer: state.original == null
              ? null
              : SizedBox(
                  width: double.infinity,
                  child: AppTextButton.icon(
                    onPressed: state.busy ? null : remove,
                    style: TextButton.styleFrom(
                      foregroundColor: context.colorScheme.error,
                      minimumSize: const Size.fromHeight(48),
                    ),
                    icon: const Icon(Icons.delete_outline_rounded, size: 20),
                    label: Text(context.l10n.deleteTransaction),
                  ),
                ),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              SizedBox(
                width: double.infinity,
                child: AppSegmentedControl<EntryType>(
                  segments: [
                    ButtonSegment(
                      value: .expense,
                      label: Text(context.l10n.expense),
                      icon: const Icon(Icons.north_east, size: 18),
                    ),
                    ButtonSegment(
                      value: .income,
                      label: Text(context.l10n.income),
                      icon: const Icon(Icons.south_west, size: 18),
                    ),
                  ],
                  selected: {type},
                  onSelectionChanged: saving
                      ? null
                      : (value) => bloc.add(EntryTypeSelected(value.first)),
                ),
              ),
              const SizedBox(height: 24),
              AppTextFormField(
                controller: amount,
                focusNode: amountFocus,
                onChanged: (value) => bloc.add(EntryAmountChanged(value)),
                enabled: !saving,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                ],
                style: context.textTheme.headlineLarge?.copyWith(
                  fontSize: 36,
                  fontWeight: .w500,
                  letterSpacing: -.5,
                ),
                decoration: AppInputDecorations.panel(
                  context,
                  InputDecoration(
                    hintText: '0',
                    label: AppFloatingFieldLabel(
                      text: context.l10n.amount,
                      controller: amount,
                      focusNode: amountFocus,
                    ),
                    suffixText: state.ledger.settings.currency.code,
                    errorText: state.amountError == null
                        ? null
                        : friendlyError(context, state.amountError!),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                context.l10n.category2,
                style: context.textTheme.labelMedium,
              ),
              const SizedBox(height: 12),
              EntryCategoryPicker(
                categories: state.categories,
                selectedId: state.categoryId,
                enabled: !state.busy,
                onSelected: (id) => bloc.add(EntryCategorySelected(id)),
              ),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: .zero,
                leading: const Icon(Icons.calendar_today_outlined),
                title: Text(DateFormat.yMMMd(context.localeName).format(date)),
                trailing: const Icon(Icons.chevron_right),
                onTap: saving
                    ? null
                    : () async {
                        final selected = await showDatePicker(
                          context: context,
                          initialDate: date,
                          firstDate: DateTime(1900),
                          lastDate: DateTime(2200, 12, 31),
                        );
                        if (selected != null && mounted) {
                          bloc.add(EntryDateSelected(selected));
                        }
                      },
              ),
              const SizedBox(height: AppSpacing.xl),
              AppTextFormField(
                controller: note,
                focusNode: noteFocus,
                onChanged: (value) => bloc.add(EntryNoteChanged(value)),
                enabled: !saving,
                maxLength: 500,
                minLines: 1,
                maxLines: 3,
                textAlignVertical: .center,
                style: context.textTheme.bodyLarge,
                decoration: AppInputDecorations.panel(
                  context,
                  InputDecoration(
                    label: AppFloatingFieldLabel(
                      text: context.l10n.noteOptional,
                      controller: note,
                      focusNode: noteFocus,
                    ),
                    floatingLabelBehavior: .auto,
                    prefixIcon: const Icon(Icons.notes),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, EntryState state) => Column(
    crossAxisAlignment: .stretch,
    children: [
      Row(
        children: [
          Expanded(
            child: Text(
              state.original == null
                  ? context.l10n.newTransaction
                  : context.l10n.editTransaction,
              style: context.textTheme.headlineSmall?.copyWith(
                fontWeight: .w500,
                letterSpacing: -.3,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          IconButton.outlined(
            tooltip: context.l10n.saveTransaction,
            onPressed: state.busy ? null : save,
            style: IconButton.styleFrom(
              minimumSize: const Size.square(48),
              backgroundColor: context.colorScheme.primary.withValues(
                alpha: .06,
              ),
              foregroundColor: context.colorScheme.primary,
              disabledBackgroundColor: context.colorScheme.onSurface.withValues(
                alpha: .03,
              ),
              side: BorderSide(
                color: state.busy
                    ? context.colorScheme.outlineVariant
                    : context.colorScheme.primary.withValues(alpha: .28),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: .circular(AppRadii.control),
              ),
            ),
            icon: state.busy
                ? SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: context.colorScheme.primary,
                    ),
                  )
                : const Icon(Icons.check_rounded, size: 22),
          ),
        ],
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

  void save() => bloc.add(const EntrySaveRequested());

  Future<void> remove() async {
    if (saving || bloc.state.original == null) {
      return;
    }

    FocusScope.of(context).unfocus();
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
    final messenger = ScaffoldMessenger.of(context);
    final home = context.read<HomeBloc>();
    final text = context.l10n.transactionDeleted;
    final undo = context.l10n.undo;
    Navigator.pop(context);
    messenger.showSnackBar(
      SnackBar(
        content: Text(text),
        action: SnackBarAction(
          label: undo,
          onPressed: () {
            if (!home.isClosed) {
              home.add(HomeUndoRequested(effect.entry, effect.currency));
            }
          },
        ),
      ),
    );
  }
}
