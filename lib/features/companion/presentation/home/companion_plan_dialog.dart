import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/core/calendar.dart';
import 'package:senfy/core/money.dart';
import 'package:senfy/features/companion/presentation/home/bloc/companion_bloc.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/feedback/friendly_error.dart';
import 'package:senfy/shared/formatting/formatters.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:senfy/shared/ui_kit/buttons/app_text_button.dart';
import 'package:senfy/shared/ui_kit/inputs/app_text_form_field.dart';

Future<void> showCompanionPlanDialog(BuildContext context) {
  final bloc = context.read<CompanionBloc>();
  bloc.add(const CompanionFailureDismissed());
  return showDialog<void>(
    context: context,
    builder: (_) => BlocProvider.value(
      value: bloc,
      child: _CompanionPlanDialog(
        currency: bloc.state.ledger.currency,
        month: bloc.state.now,
        amount: bloc.state.budget.plan?.limit,
      ),
    ),
  );
}

class _CompanionPlanDialog extends StatefulWidget {
  const _CompanionPlanDialog({
    required this.currency,
    required this.month,
    required this.amount,
  });

  final Currency currency;
  final DateTime month;
  final int? amount;

  @override
  State<_CompanionPlanDialog> createState() => _CompanionPlanDialogState();
}

class _CompanionPlanDialogState extends State<_CompanionPlanDialog> {
  late final TextEditingController _amount;

  @override
  void initState() {
    super.initState();
    _amount = TextEditingController(
      text: widget.amount == null ? '' : widget.currency.input(widget.amount!),
    );
  }

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<CompanionBloc, CompanionState>(
        listenWhen: (previous, current) =>
            previous.saving && !current.saving && current.error == null,
        listener: (context, state) => Navigator.pop(context),
        builder: (context, state) => AlertDialog(
          title: Text(context.l10n.companionPlan),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: .min,
              crossAxisAlignment: .stretch,
              children: [
                Text(DateFormat.yMMMM(context.localeName).format(widget.month)),
                const SizedBox(height: AppSpacing.md),
                Text(context.l10n.companionPlanDescription),
                const SizedBox(height: AppSpacing.xl),
                AppTextFormField(
                  controller: _amount,
                  enabled: !state.saving,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  maxLength: 24,
                  maxLines: 1,
                  decoration: InputDecoration(
                    labelText: context.l10n.spendingLimit,
                    suffixText: widget.currency.code,
                    errorText: state.error == null
                        ? null
                        : friendlyError(context, state.error!),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            AppTextButton(
              onPressed: state.saving ? null : () => Navigator.pop(context),
              child: Text(context.l10n.cancel),
            ),
            AppPrimaryButton(
              onPressed: state.saving
                  ? null
                  : () => context.read<CompanionBloc>().add(
                      CompanionPlanSubmitted(
                        _amount.text,
                        widget.currency,
                        monthKey(widget.month),
                      ),
                    ),
              child: Text(context.l10n.saveBudget),
            ),
          ],
        ),
      );
}
