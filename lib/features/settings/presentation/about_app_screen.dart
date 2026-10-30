import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/settings_tokens.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../../../shared/ui_kit/preference_badge.dart';
import '../../../shared/ui_kit/preference_field.dart';
import '../domain/settings_information.dart';
import 'legal_document_links.dart';
import 'settings_bloc/settings_bloc.dart';

class AboutAppScreen extends StatefulWidget {
  const AboutAppScreen({super.key});

  @override
  State<AboutAppScreen> createState() => _AboutAppScreenState();
}

class _AboutAppScreenState extends State<AboutAppScreen> {
  bool _openingDocument = false;

  Future<void> _document(SettingsLink document) async {
    if (_openingDocument) {
      return;
    }
    setState(() => _openingDocument = true);
    try {
      await openLegalDocument(context, document);
    } finally {
      if (mounted) {
        setState(() => _openingDocument = false);
      }
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) => BlocBuilder<SettingsBloc, SettingsState>(
    buildWhen: (previous, current) => previous.appVersion != current.appVersion,
    builder: (context, state) => Scaffold(
      appBar: AppBar(title: Text(context.l10n.aboutApp)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSizes.contentWidth),
            child: ListView(
              padding: AppSpacing.page,
              children: [
                Padding(
                  padding: AppSettingsTokens.aboutBrandPadding,
                  child: Column(
                    children: [
                      const ExcludeSemantics(
                        child: AppBrandMark(
                          size: AppSettingsTokens.aboutBrandSize,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        context.l10n.appName,
                        style: AppSettingsTokens.aboutBrandFor(context),
                      ),
                      if (state.appVersion case final version?) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          context.l10n.settingsAppVersion(version.display),
                          style: AppSettingsTokens.versionFor(context),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppPreferenceField(
                  label: context.l10n.legalSectionTitle,
                  value: context.l10n.privacyPolicy,
                  leading: const AppPreferenceIconBadge(
                    icon: Icons.policy_outlined,
                  ),
                  onTap: _openingDocument
                      ? null
                      : () => _document(.privacyPolicy),
                ),
                const SizedBox(height: AppSpacing.md),
                AppPreferenceField(
                  label: context.l10n.legalSectionTitle,
                  value: context.l10n.termsOfUse,
                  leading: const AppPreferenceIconBadge(
                    icon: Icons.description_outlined,
                  ),
                  onTap: _openingDocument ? null : () => _document(.termsOfUse),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
