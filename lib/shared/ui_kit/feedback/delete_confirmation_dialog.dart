import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/confirmation_dialog_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

/// Cancellation has initial focus; deletion is an explicit outlined action.
class AppDeleteConfirmationDialog extends StatelessWidget {
  const AppDeleteConfirmationDialog({
    super.key,
    required this.title,
    required this.body,
    required this.actionLabel,
  });

  final String title;
  final String body;
  final String actionLabel;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Dialog(
      backgroundColor: scheme.surface,
      surfaceTintColor: AppColors.transparent,
      insetPadding: const .all(AppSpacing.xxl),
      constraints: const BoxConstraints(
        maxWidth: AppConfirmationDialogTokens.maxWidth,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: .circular(AppConfirmationDialogTokens.radius),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: .5)),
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
                    decoration: BoxDecoration(
                      color: AppConfirmationDialogTokens.iconBackgroundFor(
                        context,
                      ),
                      borderRadius: .circular(AppRadii.control),
                    ),
                    child: Icon(
                      Icons.delete_outline_rounded,
                      color: context.colors.expense,
                      size: AppSizes.icon,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      title,
                      style: AppConfirmationDialogTokens.titleFor(context),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(body, style: AppConfirmationDialogTokens.bodyFor(context)),
            const SizedBox(height: AppSpacing.xxl),
            _DeleteConfirmationActions(actionLabel: actionLabel),
          ],
        ),
      ),
    );
  }
}

class _DeleteConfirmationActions extends StatelessWidget {
  const _DeleteConfirmationActions({required this.actionLabel});

  final String actionLabel;

  @override
  Widget build(BuildContext context) {
    final labelStyle = AppConfirmationDialogTokens.actionFor(context);
    final cancelLabel = context.l10n.keepTransaction;
    final minWidth =
        math.max(
          _labelWidth(context, cancelLabel, labelStyle),
          _labelWidth(context, actionLabel, labelStyle),
        ) +
        AppSpacing.lg * 2;
    final cancel = FilledButton(
      autofocus: true,
      onPressed: () => Navigator.pop<bool>(context, false),
      style: AppConfirmationDialogTokens.cancelStyleFor(context),
      child: Text(cancelLabel, textAlign: .center),
    );
    final confirm = OutlinedButton(
      onPressed: () => Navigator.pop<bool>(context, true),
      style: AppConfirmationDialogTokens.deleteStyleFor(context),
      child: Text(actionLabel, textAlign: .center),
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < minWidth * 2 + AppSpacing.md) {
          return Column(
            crossAxisAlignment: .stretch,
            children: [
              cancel,
              const SizedBox(height: AppSpacing.sm),
              confirm,
            ],
          );
        }
        return Row(
          children: [
            Expanded(child: cancel),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: confirm),
          ],
        );
      },
    );
  }

  double _labelWidth(BuildContext context, String label, TextStyle style) {
    final measure = TextPainter(
      text: TextSpan(text: label, style: style),
      textDirection: Directionality.of(context),
      textScaler: context.textScaler,
      maxLines: 1,
    )..layout();
    final width = measure.width;
    measure.dispose();
    return width;
  }
}
