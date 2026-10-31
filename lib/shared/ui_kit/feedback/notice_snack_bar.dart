import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/notice_snack_bar_tokens.dart';
import 'package:cashify/shared/theme/components/snack_bar_motion_tokens.dart';
import 'package:cashify/shared/theme/components/undo_snack_bar_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/feedback/animated_snack_bar.dart';
import 'package:cashify/shared/ui_kit/layout/tinted_icon.dart';
import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart';

/// Informational feedback on denser glass that complements the navigation bar.
void showAppNoticeSnackBar(
  BuildContext context,
  String message, {
  IconData? icon,
  Color? accentColor,
}) {
  final messenger = ScaffoldMessenger.of(context);
  // Discard stale confirmations and start the latest entrance immediately.
  messenger.clearSnackBars();
  messenger.removeCurrentSnackBar();
  messenger.showSnackBar(
    AppAnimatedSnackBar(
      behavior: .floating,
      backgroundColor: AppColors.transparent,
      elevation: 0,
      clipBehavior: .none,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(AppNoticeSnackBarTokens.radius),
      ),
      margin: AppNoticeSnackBarTokens.margin,
      padding: .zero,
      duration: AppNoticeSnackBarTokens.duration,
      persist: false,
      content: _NoticeSurface(
        child: Row(
          children: [
            if (icon != null) ...[
              ExcludeSemantics(
                child: AppTintedIcon(
                  icon: icon,
                  color: accentColor ?? context.colorScheme.primary,
                  size: AppNoticeSnackBarTokens.leadingSize,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
            ],
            Expanded(
              child: Text(
                message,
                style: AppUndoSnackBarTokens.messageStyleFor(context),
              ),
            ),
          ],
        ),
      ),
    ),
    snackBarAnimationStyle: AppSnackBarMotion.style,
  );
}

class _NoticeSurface extends StatelessWidget {
  const _NoticeSurface({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppNoticeSnackBarTokens.radius);
    final content = Padding(
      padding: AppNoticeSnackBarTokens.padding,
      child: child,
    );
    if (MediaQuery.highContrastOf(context)) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: AppUndoSnackBarTokens.backgroundFor(context),
          borderRadius: radius,
          border: Border.all(color: context.colorScheme.outline),
        ),
        child: content,
      );
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: AppNoticeSnackBarTokens.shadowsFor(context),
      ),
      child: GlassSurface(
        borderRadius: radius,
        finish: AppNoticeSnackBarTokens.finishFor(context),
        child: DecoratedBox(
          decoration: AppNoticeSnackBarTokens.decorationFor(context),
          child: content,
        ),
      ),
    );
  }
}
