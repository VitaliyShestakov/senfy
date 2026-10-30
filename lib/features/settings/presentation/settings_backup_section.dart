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
  Widget build(BuildContext context) => AppCard(
    padding: .zero,
    child: Column(
      crossAxisAlignment: .stretch,
      children: [
        AppPreferenceField(
          presentation: .grouped,
          label: context.l10n.backupCopyLabel,
          value: context.l10n.saveBackup,
          leading: const AppPreferenceIconBadge(icon: Icons.save_alt_outlined),
          onTap: onSave,
        ),
        const _DataDivider(),
        AppPreferenceField(
          presentation: .grouped,
          label: context.l10n.backupRestoreLabel,
          value: context.l10n.restoreBackup,
          leading: const AppPreferenceIconBadge(
            icon: Icons.restore_page_outlined,
          ),
          onTap: onRestore,
        ),
        const _DataDivider(),
        Semantics(
          button: true,
          child: InkWell(
            onTap: () => _showStorageHelp(context),
            child: Padding(
              padding: const .all(AppSpacing.lg),
              child: Row(
                crossAxisAlignment: .start,
                children: [
                  ExcludeSemantics(
                    child: AppTintedIcon(
                      icon: Icons.verified_user_outlined,
                      color: context.colorScheme.primary,
                      size: AppSettingsTokens.backupHintLeadingSize,
                      iconSize: AppSettingsTokens.noteIconSize,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          context.l10n.backupStorageWarning,
                          style: AppSettingsTokens.noteFor(context),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                context.l10n.backupStorageHelpTitle,
                                style: AppSettingsTokens.backupHintLinkFor(
                                  context,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            ExcludeSemantics(
                              child: Icon(
                                Icons.chevron_right_rounded,
                                size: AppSettingsTokens.noteIconSize,
                                color: context.colorScheme.primary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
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

class _DataDivider extends StatelessWidget {
  const _DataDivider();

  @override
  Widget build(BuildContext context) => Divider(
    height: 1,
    indent: AppSettingsTokens.preferenceDividerIndent,
    endIndent: AppSpacing.lg,
    color: context.colorScheme.outlineVariant.withValues(alpha: .65),
  );
}
