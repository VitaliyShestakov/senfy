import 'package:cashify/app/app_bloc.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/presentation/budgets/bloc/budget_bloc.dart';
import 'package:cashify/features/ledger/presentation/shared/category_visuals.dart';
import 'package:cashify/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:cashify/features/subscription/presentation/paywall/paywall_screen.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/feedback/friendly_error.dart';
import 'package:cashify/shared/feedback/notice_text.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:cashify/shared/ui_kit/buttons/app_text_button.dart';
import 'package:cashify/shared/ui_kit/feedback/app_message.dart';
import 'package:cashify/shared/ui_kit/inputs/app_text_field.dart';
import 'package:cashify/shared/ui_kit/layout/app_sheet_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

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
  Widget build(BuildContext context) => BlocProvider<BudgetBloc>(
    create: (context) => BudgetBloc(
      repository: context.read<LedgerRepository>(),
      ledger: ledger,
      month: month,
      budget: budget,
    ),
    child: const _BudgetEditorView(),
  );
}

class _BudgetEditorView extends StatefulWidget {
  const _BudgetEditorView();

  @override
  State<_BudgetEditorView> createState() => _BudgetEditorState();
}

class _BudgetEditorState extends State<_BudgetEditorView> {
  late final TextEditingController amount = .new(text: bloc.state.amount);

  BudgetBloc get bloc => context.read<BudgetBloc>();

  String? get categoryId => bloc.state.categoryId;

  bool get busy => bloc.state.busy;

  String? get error => bloc.state.error == null
      ? null
      : friendlyError(context, bloc.state.error!);

  @override
  void dispose() {
    amount.dispose();
    super.dispose();
  }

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
        if (effect is CloseFormEffect) {
          Navigator.pop(context);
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
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              context.l10n.monthlyBudget,
              style: context.textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(DateFormat.yMMMM(context.localeName).format(state.month)),
            const SizedBox(height: 24),
            DropdownButtonFormField<String>(
              initialValue: categoryId,
              isExpanded: true,
              decoration: InputDecoration(labelText: context.l10n.category),
              items: [
                ...List<DropdownMenuItem<String>>.generate(
                  state.categories.length,
                  (index) {
                    final c = (bloc.state.categories).elementAt(index);
                    return DropdownMenuItem<String>(
                      value: c.id,
                      child: Text(c.label(context.l10n)),
                    );
                  },
                  growable: false,
                ),
              ],
              onChanged: busy || state.original != null
                  ? null
                  : (value) => bloc.add(BudgetCategorySelected(value)),
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: amount,
              enabled: !busy,
              onChanged: (value) => bloc.add(BudgetAmountChanged(value)),
              style: context.textTheme.headlineMedium,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: context.l10n.spendingLimit,
                suffixText: state.ledger.settings.currency.code,
              ),
            ),
            if (error != null)
              Padding(
                padding: const .only(top: 12),
                child: Text(
                  error!,
                  style: const TextStyle(color: AppColors.expense),
                ),
              ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: AppPrimaryButton(
                onPressed: busy ? null : save,
                child: Text(context.l10n.saveBudget),
              ),
            ),
            if (state.original != null)
              Center(
                child: AppTextButton(
                  onPressed: busy
                      ? null
                      : () => bloc.add(const BudgetDeleteRequested()),
                  child: Text(
                    context.l10n.deleteBudget,
                    style: const TextStyle(color: AppColors.expense),
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );

  void save() => bloc.add(const BudgetSaveRequested());
}
