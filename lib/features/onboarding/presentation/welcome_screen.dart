import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/features/ledger/domain/ledger_repository.dart';
import 'package:senfy/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:senfy/features/onboarding/presentation/theme/welcome_tokens.dart';
import 'package:senfy/features/settings/presentation/legal/legal_document_links.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/feedback/friendly_error.dart';
import 'package:senfy/shared/localization/language_labels.dart';
import 'package:senfy/shared/presentation/effects/presentation_effect.dart';
import 'package:senfy/shared/presentation/preferences/preference_dropdown_fields.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:senfy/shared/ui_kit/feedback/app_message.dart';
import 'package:senfy/shared/ui_kit/layout/app_brand_mark.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.ledger});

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

class _WelcomeContent extends StatelessWidget {
  const _WelcomeContent();

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<OnboardingBloc>();
    return BlocBuilder<OnboardingBloc, OnboardingState>(
      builder: (context, state) => Localizations.override(
        context: context,
        locale: state.language.locale,
        child: Builder(
          builder: (context) => BlocListener<OnboardingBloc, OnboardingState>(
            listenWhen: (previous, current) =>
                current.effect != null &&
                previous.effect?.id != current.effect?.id,
            listener: (context, state) {
              final effect = state.effect!;
              bloc.add(OnboardingEffectHandled(effect.id));
              if (effect is FailureEffect) {
                showAppMessage(context, friendlyError(context, effect.failure));
              }
            },
            child: _WelcomeScreenContent(
              language: state.language,
              currency: state.currency,
              busy: state.busy,
              onLanguageSelected: (value) =>
                  bloc.add(OnboardingLanguageSelected(value)),
              onCurrencySelected: (value) =>
                  bloc.add(OnboardingCurrencySelected(value)),
              onComplete: () => bloc.add(const OnboardingCompleteRequested()),
            ),
          ),
        ),
      ),
    );
  }
}

class _WelcomeScreenContent extends StatelessWidget {
  const _WelcomeScreenContent({
    required this.language,
    required this.currency,
    required this.busy,
    required this.onLanguageSelected,
    required this.onCurrencySelected,
    required this.onComplete,
  });

  final AppLanguage language;
  final Currency currency;

  final bool busy;
  final ValueChanged<AppLanguage> onLanguageSelected;

  final ValueChanged<Currency> onCurrencySelected;
  final VoidCallback onComplete;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppWelcomeTokens.contentWidth,
          ),
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const .all(AppSpacing.xxl),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        children: [
                          const ExcludeSemantics(
                            child: AppBrandMark(
                              size: AppWelcomeTokens.brandSize,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Text(
                              context.l10n.appName,
                              style: AppWelcomeTokens.brandFor(context),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Row(
                        children: [
                          Expanded(
                            child: Image.asset(
                              'assets/companion/cat_calm.png',
                              height: 140,
                              excludeFromSemantics: true,
                            ),
                          ),
                          Expanded(
                            child: Image.asset(
                              'assets/companion/dog_calm.png',
                              height: 140,
                              excludeFromSemantics: true,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Semantics(
                        header: true,
                        child: Text(
                          context.l10n.companionIntroTitle,
                          style: AppWelcomeTokens.headlineFor(context),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        context.l10n.companionIntroDescription,
                        style: AppWelcomeTokens.descriptionFor(context),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Row(
                        crossAxisAlignment: .start,
                        children: [
                          ExcludeSemantics(
                            child: Padding(
                              padding: const .only(top: 1),
                              child: Icon(
                                Icons.phone_iphone_outlined,
                                size: AppWelcomeTokens.privacyIconSize,
                                color: context.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              context.l10n.welcomePrivacy,
                              style: AppWelcomeTokens.privacyFor(context),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.section),
                      LanguagePreferenceDropdown(
                        value: language,
                        onChanged: busy ? null : onLanguageSelected,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      CurrencyPreferenceDropdown(
                        label: context.l10n.yourCurrency,
                        value: currency,
                        onChanged: busy ? null : onCurrencySelected,
                      ),
                      const SizedBox(height: AppSpacing.xxl),
                      SizedBox(
                        width: double.infinity,
                        child: AppPrimaryButton(
                          style: AppWelcomeTokens.actionStyleFor(context),
                          onPressed: busy ? null : onComplete,
                          child: Text(context.l10n.letSGetStarted),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Center(
                        child: AppLegalDocumentLinks(
                          enabled: !busy,
                          buttonStyle: AppWelcomeTokens.legalLinkStyle,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
