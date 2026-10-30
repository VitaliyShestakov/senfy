import 'package:flutter/material.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/settings_tokens.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../../../shared/ui_kit/sheet_header.dart';

class BackupStorageHelpSheet extends StatelessWidget {
  const BackupStorageHelpSheet({super.key});

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: Column(
      mainAxisSize: .min,
      crossAxisAlignment: .stretch,
      children: [
        AppSheetHeader(
          title: context.l10n.backupStorageHelpTitle,
          onClose: () => Navigator.pop<void>(context),
        ),
        Flexible(
          child: SingleChildScrollView(
            padding: const .fromLTRB(
              AppSpacing.xxl,
              0,
              AppSpacing.xxl,
              AppSpacing.xxl,
            ),
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                _StorageLocation(
                  title: context.l10n.backupStorageIphoneTitle,
                  icon: Icons.phone_iphone_rounded,
                  message: context.l10n.backupStorageIphoneLocation,
                ),
                const SizedBox(height: AppSpacing.md),
                _StorageLocation(
                  title: context.l10n.backupStorageAndroidTitle,
                  icon: Icons.android_rounded,
                  message: context.l10n.backupStorageAndroidLocation,
                ),
                const SizedBox(height: AppSpacing.lg),
                DecoratedBox(
                  decoration: AppSettingsTokens.noteDecorationFor(context),
                  child: Padding(
                    padding: const .all(AppSpacing.md),
                    child: Row(
                      crossAxisAlignment: .start,
                      children: [
                        ExcludeSemantics(
                          child: Icon(
                            Icons.verified_user_outlined,
                            size: AppSettingsTokens.noteIconSize,
                            color: context.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Text(
                            context.l10n.backupStorageRemovalHint,
                            style: AppSettingsTokens.noteFor(context),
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
      ],
    ),
  );
}

class _StorageLocation extends StatelessWidget {
  const _StorageLocation({
    required this.title,
    required this.icon,
    required this.message,
  });

  final String title;
  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const .all(AppSpacing.lg),
    child: Column(
      crossAxisAlignment: .stretch,
      children: [
        Row(
          children: [
            ExcludeSemantics(
              child: Icon(
                icon,
                size: AppSettingsTokens.noteIconSize,
                color: context.colorScheme.primary,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Semantics(
                header: true,
                child: Text(
                  title,
                  style: AppSettingsTokens.storageTitleFor(context),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(message, style: AppSettingsTokens.storageBodyFor(context)),
      ],
    ),
  );
}
