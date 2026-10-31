import 'package:cashify/features/settings/domain/settings_information.dart';
import 'package:cashify/features/settings/presentation/settings/theme/settings_tokens.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/layout/app_card.dart';
import 'package:flutter/material.dart';

/// An explicit placeholder until public documents are supplied in configuration.
class LegalDocumentScreen extends StatelessWidget {
  const LegalDocumentScreen({super.key, required this.document});

  final SettingsLink document;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(
        document == .privacyPolicy
            ? context.l10n.privacyPolicy
            : context.l10n.termsOfUse,
        maxLines: 2,
        style: AppSettingsTokens.sectionTitleFor(context),
      ),
    ),
    body: SafeArea(
      child: ListView(
        padding: AppSpacing.page,
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Icon(
                  document == .privacyPolicy
                      ? Icons.privacy_tip_outlined
                      : Icons.description_outlined,
                  size: AppSizes.icon,
                  color: context.colorScheme.primary,
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  context.l10n.legalDocumentPendingTitle,
                  style: context.textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  context.l10n.legalDocumentPendingBody,
                  style: AppSettingsTokens.storageBodyFor(context),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
