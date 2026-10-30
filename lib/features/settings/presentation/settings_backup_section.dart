import 'package:flutter/material.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/neutral_surface_theme.dart';
import '../../../shared/theme/settings_tokens.dart';
import '../../../shared/theme/sheet_header_tokens.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../../../shared/ui_kit/preference_badge.dart';
import '../../../shared/ui_kit/preference_field.dart';

import 'backup_storage_help_sheet.dart';

/// Uses the same card and icon sizes as the other settings preferences.
class SettingsBackupSection extends StatelessWidget {
  const SettingsBackupSection({
    super.key,
    required this.onSave,
    required this.onRestore,
  });

  final VoidCallback? onSave;
  final VoidCallback? onRestore;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: .stretch,
    children: [
      AppPreferenceField(
        label: context.l10n.backupCopyLabel,
        value: context.l10n.saveBackup,
        leading: const AppPreferenceIconBadge(icon: Icons.save_alt_outlined),
        onTap: onSave,
      ),
      const SizedBox(height: AppSpacing.md),
      AppPreferenceField(
        label: context.l10n.backupRestoreLabel,
        value: context.l10n.restoreBackup,
        leading: const AppPreferenceIconBadge(
          icon: Icons.restore_page_outlined,
        ),
        onTap: onRestore,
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
                  context.l10n.backupStorageWarning,
                  style: AppSettingsTokens.noteFor(context),
                ),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: AppSpacing.xs),
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: AppTextButton(
          onPressed: () => _showStorageHelp(context),
          style: AppSettingsTokens.helpStyleFor(context),
          child: Text(context.l10n.backupStorageHelpTitle),
        ),
      ),
    ],
  );

  Future<void> _showStorageHelp(BuildContext context) async {
    if (ModalRoute.of(context)?.isCurrent != true) {
      return;
    }
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: false,
      backgroundColor: AppNeutralSurfaceTheme.backgroundFor(
        context.theme.brightness,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: AppSheetHeaderTokens.borderRadius,
      ),
      clipBehavior: .antiAlias,
      constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
      sheetAnimationStyle: AppMotion.quickSheet,
      builder: (context) => Theme(
        data: AppNeutralSurfaceTheme.build(context.theme),
        child: const BackupStorageHelpSheet(),
      ),
    );
  }
}
