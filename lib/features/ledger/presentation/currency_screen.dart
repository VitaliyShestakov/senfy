import 'package:cashify/app/app_bloc.dart';
import 'package:cashify/app/presentation_effect.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/domain/use_cases.dart';
import 'package:cashify/features/subscription/presentation/paywall_screen.dart';
import 'package:cashify/shared/feedback/notice_text.dart';
import 'package:cashify/shared/formatting/formatters.dart';
import 'package:cashify/shared/localization.dart';
import 'package:cashify/shared/theme/app_tokens.dart';
import 'package:cashify/shared/ui_kit/app_widgets.dart';
import 'package:cashify/shared/ui_kit/embedded_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'category_visuals.dart';
import 'currency_bloc/currency_bloc.dart';

class CurrencyScreen extends StatelessWidget {
  const CurrencyScreen({
    super.key,
    required this.ledger,
  });

  final Ledger ledger;

  @override
  Widget build(BuildContext context) => BlocProvider<CurrencyBloc>(
    create: (context) => CurrencyBloc(
      repository: context.read<LedgerRepository>(),
      convert: context.read<ConvertCurrency>(),
      ledger: ledger,
    ),
    child: const _CurrencyScreenView(),
  );
}

class _CurrencyScreenView extends StatefulWidget {
  const _CurrencyScreenView();

  @override
  State<_CurrencyScreenView> createState() => _CurrencyScreenState();
}

class _CurrencyScreenState extends State<_CurrencyScreenView> {
  final TextEditingController rate = .new();

  CurrencyBloc get bloc => context.read<CurrencyBloc>();

  Currency get target => bloc.state.target;

  ConversionPreview? get preview => bloc.state.preview;

  bool get busy => bloc.state.busy;

  String? get error => bloc.state.error == null
      ? null
      : friendlyError(
          context,
          bloc.state.error!,
        );

  @override
  void dispose() {
    rate.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppBloc, AppState>(
      listenWhen: (previous, current) =>
          current.ledger != null && previous.ledger != current.ledger,
      listener: (context, state) =>
          bloc.add(CurrencyLedgerUpdated(state.ledger!)),
      child: BlocConsumer<CurrencyBloc, CurrencyState>(
        listenWhen: (previous, current) =>
            current.effect != null && previous.effect?.id != current.effect?.id,
        listener: (context, state) {
          final effect = state.effect!;
          bloc.add(CurrencyEffectHandled(effect.id));
          if (effect is CloseFormEffect) {
            Navigator.pop(context);
          }
          if (effect is ConversionConfirmationEffect) {
            convert();
          }
          if (effect is PaywallRequestedEffect) {
            showPremium(
              context,
              feature: effect.feature,
            );
          }
          if (effect is NoticeEffect) {
            showAppMessage(
              context,
              noticeText(
                context,
                effect.notice,
              ),
            );
          }
          if (effect is FailureEffect) {
            showAppMessage(
              context,
              friendlyError(
                context,
                effect.failure,
              ),
            );
          }
        },
        builder: (context, state) {
          final hasData = state.hasData;
          return Scaffold(
            appBar: AppBar(title: Text(context.l10n.changeCurrency)),
            body: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppSizes.sheetWidth,
                ),
                child: ListView(
                  padding: const .all(AppSpacing.xxl),
                  children: [
                    AppCard(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          const Icon(
                            Icons.currency_exchange,
                            color: AppColors.brand,
                            size: 32,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            context.l10n.oneCurrencyAClearPicture,
                            style: context.textTheme.titleLarge,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            hasData
                                ? context
                                      .l10n
                                      .allTransactionsAndBudgetsWillBeConverted
                                : context
                                      .l10n
                                      .chooseTheCurrencyForYourTransactionsAnd,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    DropdownButtonFormField<Currency>(
                      initialValue: target,
                      decoration: InputDecoration(
                        labelText: context.l10n.newCurrency,
                      ),
                      items: List<DropdownMenuItem<Currency>>.generate(
                        Currency.values.length,
                        (index) {
                          final currency = Currency.values[index];
                          return DropdownMenuItem(
                            value: currency,
                            child: Text('${currency.code}  ${currency.symbol}'),
                          );
                        },
                      ),
                      onChanged: busy
                          ? null
                          : (value) => bloc.add(CurrencyTargetSelected(value!)),
                    ),
                    if (hasData) ...[
                      const SizedBox(height: 20),
                      Text(
                        context.l10n.exchangeRateEquation(
                          state.ledger.settings.currency.code,
                          target.code,
                        ),
                      ),
                      const SizedBox(height: 8),
                      AppTextField(
                        controller: rate,
                        enabled: !busy,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: context.l10n.exchangeRate,
                          hintText: '0.00',
                        ),
                        onChanged: (value) =>
                            bloc.add(CurrencyRateChanged(value)),
                      ),
                    ],
                    if (error != null)
                      Padding(
                        padding: const .only(top: 16),
                        child: Text(
                          error!,
                          style: const TextStyle(color: AppColors.expense),
                        ),
                      ),
                    const SizedBox(height: 24),
                    AppPrimaryButton(
                      onPressed:
                          busy || target == state.ledger.settings.currency
                          ? null
                          : () => bloc.add(const CurrencyPreviewRequested()),
                      child: Text(
                        hasData
                            ? context.l10n.previewConversion
                            : context.l10n.saveCurrency,
                      ),
                    ),
                    if (preview != null) ...[
                      AppSectionTitle(context.l10n.beforeAfter),
                      AppCard(
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              context.l10n.transactionsBudgets(
                                (preview!.original.entries.length).toString(),
                                (preview!.original.budgets.length).toString(),
                              ),
                            ),
                            const SizedBox(height: 16),
                            AppEmbeddedList(
                              items: state.conversionLines,
                              itemBuilder: (context, line) => _ConversionRow(
                                title: switch (line.kind) {
                                  .expenses => context.l10n.expenses,
                                  .income => context.l10n.income,
                                  .transaction =>
                                    preview!.original
                                        .category(line.categoryId!)
                                        .label(context.l10n),
                                  .budget => context.l10n.budgetCategory(
                                    preview!.original
                                        .category(line.categoryId!)
                                        .label(context.l10n),
                                  ),
                                },
                                before: preview!.original.currency.format(
                                  line.before,
                                  context.localeName,
                                ),
                                after: preview!.converted.currency.format(
                                  line.after,
                                  context.localeName,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              context.l10n.eachAmountIsRoundedToTheNew,
                              style: context.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      AppPrimaryButton.icon(
                        onPressed: busy
                            ? null
                            : () => bloc.add(
                                const CurrencyConversionRequested(),
                              ),
                        icon: const Icon(Icons.save_alt),
                        label: Text(context.l10n.saveBackupConvert),
                      ),
                    ],
                    if (busy)
                      const Padding(
                        padding: .all(AppSpacing.xl),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> convert() async {
    if (await showAppConfirmation(
      context,
      context.l10n.convertAllYourData,
      context.l10n.transactionsAndBudgetsWillChangeToUndo,
    )) {
      if (mounted) {
        bloc.add(const CurrencyConversionConfirmed());
      }
    }
  }
}

class _ConversionRow extends StatelessWidget {
  const _ConversionRow({
    required this.title,
    required this.before,
    required this.after,
  });

  final String title;
  final String before;
  final String after;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .only(bottom: 16),
    child: Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          title,
          style: context.textTheme.bodySmall,
        ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            AppMoneyText(
              before,
              style: context.textTheme.bodyMedium,
            ),
            const Icon(
              Icons.arrow_forward_rounded,
              size: 16,
            ),
            AppMoneyText(after),
          ],
        ),
      ],
    ),
  );
}
