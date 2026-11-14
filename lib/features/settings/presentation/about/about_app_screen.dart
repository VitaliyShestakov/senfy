import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/features/settings/domain/settings_information.dart';
import 'package:senfy/features/settings/presentation/legal/legal_document_links.dart';
import 'package:senfy/features/settings/presentation/settings/bloc/settings_bloc.dart';
import 'package:senfy/features/settings/presentation/settings/theme/settings_tokens.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/brand_mark_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/layout/app_brand_mark.dart';
import 'package:senfy/shared/ui_kit/selection/preference_badge.dart';
import 'package:senfy/shared/ui_kit/selection/preference_field.dart';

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
                      ExcludeSemantics(
                        child: AppBrandMark(
                          size: AppSettingsTokens.aboutBrandSize,
                          decoration: AppBrandMarkTokens.decorationFor(context),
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
