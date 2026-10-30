import 'package:flutter/material.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/settings_tokens.dart';

class SettingsAppFooter extends StatelessWidget {
  const SettingsAppFooter({super.key, required this.version});

  final String version;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .only(top: AppSpacing.xxl, bottom: AppSpacing.sm),
    child: Column(
      crossAxisAlignment: .stretch,
      children: [
        Divider(color: AppSettingsTokens.footerDividerFor(context)),
        const SizedBox(height: AppSpacing.xxl),
        Wrap(
          alignment: .center,
          crossAxisAlignment: .center,
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.sm,
          children: [
            Text(
              context.l10n.appName.toLowerCase(),
              style: AppSettingsTokens.footerBrandFor(context),
            ),
            DecoratedBox(
              decoration: AppSettingsTokens.versionDecorationFor(context),
              child: Padding(
                padding: const .symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                child: Text(
                  context.l10n.settingsAppVersion(version),
                  style: AppSettingsTokens.versionFor(context),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          context.l10n.madeForAMoreMindfulEverydayV1,
          textAlign: .center,
          style: AppSettingsTokens.noteFor(context),
        ),
      ],
    ),
  );
}
