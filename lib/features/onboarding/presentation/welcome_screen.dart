import 'package:cashify/app/presentation_effect.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/shared/localization.dart';
import 'package:cashify/shared/theme/app_tokens.dart';
import 'package:cashify/shared/ui_kit/app_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'onboarding_bloc/onboarding_bloc.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.ledger,
  });

  final Ledger ledger;

  @override
  Widget build(BuildContext context) => BlocProvider<OnboardingBloc>(
    create: (context) => OnboardingBloc(
      repository: context.read<LedgerRepository>(),
      settings: ledger.settings,
    ),
    child: const _WelcomeContent(),
  );
}

class _WelcomeContent extends StatefulWidget {
  const _WelcomeContent();

  @override
  State<_WelcomeContent> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<_WelcomeContent> {
  OnboardingBloc get bloc => context.read<OnboardingBloc>();

  AppLanguage get language => bloc.state.language;

  Currency get currency => bloc.state.currency;

  bool get busy => bloc.state.busy;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<OnboardingBloc, OnboardingState>(
        builder: (context, state) => Localizations.override(
          context: context,
          locale: Locale(state.language.code),
          child: Builder(
            builder: (context) => BlocListener<OnboardingBloc, OnboardingState>(
              listenWhen: (previous, current) =>
                  current.effect != null &&
                  previous.effect?.id != current.effect?.id,
              listener: (context, state) {
                final effect = state.effect!;
                bloc.add(OnboardingEffectHandled(effect.id));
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
              child: content(context),
            ),
          ),
        ),
      );

  Widget content(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: SingleChildScrollView(
            padding: const .all(28),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                const AppBrandMark(size: 72),
                const SizedBox(height: 30),
                Text(
                  context.l10n.appName,
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: .w800,
                    letterSpacing: -1.5,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  context.l10n.aLittleClarityALotMorePeace,
                  style: context.textTheme.headlineMedium?.copyWith(
                    fontWeight: .w600,
                  ),
                ),
                const SizedBox(height: 16),
                Text(context.l10n.trackAPurchaseInSecondsSeeWhere),
                const SizedBox(height: 32),
                DropdownButtonFormField<AppLanguage>(
                  initialValue: language,
                  decoration: InputDecoration(labelText: context.l10n.language),
                  items: List<DropdownMenuItem<AppLanguage>>.generate(
                    AppLanguage.values.length,
                    (index) {
                      final language = AppLanguage.values[index];
                      return DropdownMenuItem(
                        value: language,
                        child: Text(language.nativeName),
                      );
                    },
                  ),
                  onChanged: busy
                      ? null
                      : (value) => bloc.add(OnboardingLanguageSelected(value!)),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<Currency>(
                  initialValue: currency,
                  decoration: InputDecoration(
                    labelText: context.l10n.yourCurrency,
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
                      : (value) => bloc.add(OnboardingCurrencySelected(value!)),
                ),
                const SizedBox(height: 24),
                AppCard(
                  child: Row(
                    crossAxisAlignment: .start,
                    children: [
                      const Icon(
                        Icons.add_circle_outline,
                        color: AppColors.brand,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(context.l10n.tapEnterAnAmountAndChooseA),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: AppPrimaryButton(
                    onPressed: busy
                        ? null
                        : () => bloc.add(const OnboardingCompleteRequested()),
                    child: Text(context.l10n.letSGetStarted),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    context.l10n.noAccountNoAdsYoursToKeep,
                    style: context.textTheme.bodySmall,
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
