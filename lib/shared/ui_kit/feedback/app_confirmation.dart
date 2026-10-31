import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/neutral_surface_theme.dart';
import 'package:cashify/shared/ui_kit/feedback/delete_confirmation_dialog.dart';
import 'package:flutter/material.dart';

enum AppConfirmationEmphasis { action, cancel }

Future<bool> showAppConfirmation(
  BuildContext context,
  String title,
  String body, {
  String? action,
  AppConfirmationEmphasis emphasis = .action,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (dialog) {
        if (emphasis == .cancel) {
          return Theme(
            data: AppNeutralSurfaceTheme.build(dialog.theme),
            child: AppDeleteConfirmationDialog(
              title: title,
              body: body,
              actionLabel: action ?? dialog.l10n.continueAction,
            ),
          );
        }
        return AlertDialog(
          title: Text(title),
          content: Text(body),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialog, false),
              child: Text(dialog.l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialog, true),
              child: Text(action ?? dialog.l10n.continueAction),
            ),
          ],
        );
      },
    ) ??
    false;
