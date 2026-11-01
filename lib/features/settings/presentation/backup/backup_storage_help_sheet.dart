import 'package:cashify/features/settings/presentation/backup/theme/backup_storage_tokens.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/layout/app_card.dart';
import 'package:cashify/shared/ui_kit/layout/sheet_header.dart';
import 'package:flutter/material.dart';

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
                  title: context.l10n.backupStorageIosTitle,
                  icon: Icons.apple,
                  message: context.l10n.backupStorageIphoneLocation,
                ),
                const SizedBox(height: AppSpacing.md),
                _StorageLocation(
                  title: context.l10n.backupStorageAndroidTitle,
                  icon: Icons.android_rounded,
                  message: context.l10n.backupStorageAndroidLocation,
                ),
                const SizedBox(height: AppSpacing.lg),
                const _StorageWarning(),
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
    color: context.colorScheme.surfaceContainerLow,
    border: AppBackupStorageTokens.locationBorderFor(context),
    child: Column(
      crossAxisAlignment: .stretch,
      children: [
        Row(
          children: [
            ExcludeSemantics(
              child: Icon(
                icon,
                size: AppSizes.icon,
                color: context.colorScheme.primary,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Semantics(
                header: true,
                child: Text(
                  title,
                  style: AppBackupStorageTokens.locationTitleFor(context),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Text(message, style: AppBackupStorageTokens.locationBodyFor(context)),
      ],
    ),
  );
}

class _StorageWarning extends StatelessWidget {
  const _StorageWarning();

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const .all(AppSpacing.lg),
    color: AppBackupStorageTokens.warningBackgroundFor(context),
    border: AppBackupStorageTokens.warningBorderFor(context),
    child: Column(
      crossAxisAlignment: .stretch,
      children: [
        Row(
          crossAxisAlignment: .center,
          children: [
            ExcludeSemantics(
              child: Icon(
                Icons.warning_amber_rounded,
                color: context.colorScheme.error,
                size: AppSizes.icon,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Semantics(
                header: true,
                child: Text(
                  context.l10n.backupStorageRemovalTitle,
                  style: AppBackupStorageTokens.warningTitleFor(context),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          context.l10n.backupStorageRemovalHint,
          style: AppBackupStorageTokens.warningBodyFor(context),
        ),
      ],
    ),
  );
}
