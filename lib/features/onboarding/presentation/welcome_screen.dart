import 'package:cashify/app/presentation_effect.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/settings/presentation/legal_document_links.dart';
import 'package:cashify/shared/localization.dart';
import 'package:cashify/shared/presentation/preference_dropdown_fields.dart';
import 'package:cashify/shared/theme/app_tokens.dart';
import 'package:cashify/shared/theme/welcome_tokens.dart';
import 'package:cashify/shared/ui_kit/app_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'onboarding_bloc/onboarding_bloc.dart';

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
                    friendlyError(context, effect.failure),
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
                      const SizedBox(height: AppSpacing.section),
                      Semantics(
                        header: true,
                        child: Text(
                          context.l10n.welcomeHeadline,
                          style: AppWelcomeTokens.headlineFor(context),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        context.l10n.welcomeDescription,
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
                        onChanged: busy
                            ? null
                            : (value) =>
                                  bloc.add(OnboardingLanguageSelected(value)),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      CurrencyPreferenceDropdown(
                        label: context.l10n.yourCurrency,
                        value: currency,
                        onChanged: busy
                            ? null
                            : (value) =>
                                  bloc.add(OnboardingCurrencySelected(value)),
                      ),
                      const SizedBox(height: AppSpacing.xxl),
                      SizedBox(
                        width: double.infinity,
                        child: AppPrimaryButton(
                          style: AppWelcomeTokens.actionStyleFor(context),
                          onPressed: busy
                              ? null
                              : () => bloc.add(
                                  const OnboardingCompleteRequested(),
                                ),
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
