import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/delete_actions_menu_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:flutter/material.dart';

enum _DeleteAction { delete }

class AppDeleteActionsMenu extends StatelessWidget {
  const AppDeleteActionsMenu({
    super.key,
    required this.enabled,
    required this.tooltip,
    required this.label,
    required this.onDelete,
  });

  final bool enabled;
  final String tooltip;
  final String label;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) => PopupMenuButton<_DeleteAction>(
    enabled: enabled,
    tooltip: tooltip,
    icon: const Icon(Icons.more_horiz_rounded),
    style: AppDeleteActionsMenuTokens.buttonFor(context),
    position: .under,
    offset: AppDeleteActionsMenuTokens.offset,
    color: context.colorScheme.surface,
    surfaceTintColor: AppColors.transparent,
    shape: AppDeleteActionsMenuTokens.shapeFor(context),
    clipBehavior: .antiAlias,
    constraints: AppDeleteActionsMenuTokens.constraints,
    menuPadding: const .symmetric(vertical: AppSpacing.xs),
    elevation: 8,
    shadowColor: context.colorScheme.shadow.withValues(alpha: .18),
    onSelected: (action) {
      switch (action) {
        case .delete:
          onDelete();
      }
    },
    itemBuilder: (context) => <PopupMenuEntry<_DeleteAction>>[
      PopupMenuItem<_DeleteAction>(
        value: .delete,
        height: AppDeleteActionsMenuTokens.itemHeight,
        padding: AppDeleteActionsMenuTokens.itemPadding,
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
                label,
                style: AppDeleteActionsMenuTokens.labelFor(context),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
