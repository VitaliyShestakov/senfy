import 'package:cashify/features/settings/presentation/backup/theme/backup_restore_dialog_tokens.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/confirmation_dialog_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/theme/foundations/neutral_surface_theme.dart';
import 'package:flutter/material.dart';

enum BackupRestoreChoice { replace, saveAndRestore }

/// Confirms replacement while keeping a save-first action clearly distinct.
class BackupRestoreDialog extends StatelessWidget {
  const BackupRestoreDialog({super.key});

  @override
  Widget build(BuildContext context) => Theme(
    data: AppNeutralSurfaceTheme.build(context.theme),
    child: const _BackupRestoreDialogContent(),
  );
}

class _BackupRestoreDialogContent extends StatelessWidget {
  const _BackupRestoreDialogContent();

  @override
  Widget build(BuildContext context) => Dialog(
    backgroundColor: context.colorScheme.surface,
    surfaceTintColor: AppColors.transparent,
    insetPadding: const .all(AppSpacing.xxl),
    constraints: const BoxConstraints(
      maxWidth: AppBackupRestoreDialogTokens.maxWidth,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: .circular(AppConfirmationDialogTokens.radius),
      side: BorderSide(color: context.colorScheme.outlineVariant),
    ),
    child: SingleChildScrollView(
      padding: const .all(AppSpacing.xxl),
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        children: [
          Row(
            children: [
              ExcludeSemantics(
                child: Container(
                  width: AppConfirmationDialogTokens.iconSize,
                  height: AppConfirmationDialogTokens.iconSize,
                  alignment: .center,
                  decoration: AppBackupRestoreDialogTokens.iconDecorationFor(
                    context,
                  ),
                  child: Icon(
                    Icons.settings_backup_restore_rounded,
                    color: context.colorScheme.onSurface,
                    size: AppSizes.icon,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    context.l10n.replaceYourData,
                    style: AppBackupRestoreDialogTokens.titleFor(context),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            context.l10n.theBackupWillReplaceAllTransactionsCategories,
            style: AppBackupRestoreDialogTokens.warningFor(context),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            context.l10n.backupRestoreSaveHint,
            style: AppBackupRestoreDialogTokens.bodyFor(context),
          ),
          const SizedBox(height: AppSpacing.xxl),
          FilledButton.icon(
            onPressed: () =>
                Navigator.pop<BackupRestoreChoice>(context, .saveAndRestore),
            style: AppBackupRestoreDialogTokens.saveStyleFor(context),
            icon: const Icon(
              Icons.save_alt_rounded,
              size: AppBackupRestoreDialogTokens.buttonIconSize,
            ),
            label: Text(context.l10n.saveAndRestore, textAlign: .center),
          ),
          const SizedBox(height: AppSpacing.sm),
          OutlinedButton(
            onPressed: () =>
                Navigator.pop<BackupRestoreChoice>(context, .replace),
            style: AppBackupRestoreDialogTokens.replaceStyleFor(context),
            child: Text(context.l10n.replaceWithoutSaving, textAlign: .center),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextButton(
            autofocus: true,
            onPressed: () => Navigator.pop<BackupRestoreChoice>(context),
            style: AppBackupRestoreDialogTokens.cancelStyleFor(context),
            child: Text(context.l10n.cancel, textAlign: .center),
          ),
        ],
      ),
    ),
  );
}
