import 'package:flutter/material.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/entry_editor_tokens.dart';

enum _EntryAction { delete }

class EntryActionsMenu extends StatelessWidget {
  const EntryActionsMenu({
    super.key,
    required this.enabled,
    required this.onDelete,
  });

  final bool enabled;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) => PopupMenuButton<_EntryAction>(
    enabled: enabled,
    tooltip: context.l10n.transactionActions,
    icon: const Icon(Icons.more_horiz_rounded),
    style: AppEntryEditorTokens.menuButtonFor(context),
    position: .under,
    offset: AppEntryEditorTokens.menuOffset,
    color: context.colorScheme.surface,
    surfaceTintColor: AppColors.transparent,
    shape: AppEntryEditorTokens.menuShapeFor(context),
    clipBehavior: .antiAlias,
    constraints: AppEntryEditorTokens.menuConstraints,
    menuPadding: const .symmetric(vertical: AppSpacing.xs),
    elevation: 8,
    shadowColor: context.colorScheme.shadow.withValues(alpha: .18),
    onSelected: (action) {
      switch (action) {
        case .delete:
          onDelete();
      }
    },
    itemBuilder: (context) => <PopupMenuEntry<_EntryAction>>[
      PopupMenuItem<_EntryAction>(
        value: .delete,
        height: AppEntryEditorTokens.menuItemHeight,
        padding: AppEntryEditorTokens.menuItemPadding,
        child: Row(
          children: [
            Icon(
              Icons.delete_outline_rounded,
              size: 20,
              color: context.colorScheme.error,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                context.l10n.deleteTransaction,
                style: AppEntryEditorTokens.menuLabelFor(context),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
