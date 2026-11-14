import 'package:g1455/g1455.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/notice_snack_bar_tokens.dart';
import 'package:senfy/shared/theme/components/snack_bar_motion_tokens.dart';
import 'package:senfy/shared/theme/components/undo_snack_bar_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/feedback/animated_snack_bar.dart';
import 'package:senfy/shared/ui_kit/layout/icon_badge.dart';

/// Informational feedback on denser glass that complements the navigation bar.
void showAppNoticeSnackBar(
  BuildContext context,
  String message, {
  String? title,
  IconData? icon,
  Color? accentColor,
  Duration duration = AppNoticeSnackBarTokens.duration,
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
      duration: duration,
      persist: false,
      content: _NoticeContent(
        message: message,
        title: title,
        icon: icon,
        accentColor: accentColor,
      ),
    ),
    snackBarAnimationStyle: AppSnackBarMotion.style,
  );
}

class _NoticeContent extends StatelessWidget {
  const _NoticeContent({
    required this.message,
    required this.title,
    required this.icon,
    required this.accentColor,
  });

  final String message;
  final String? title;
  final IconData? icon;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final leading = icon;
    final heading = title;
    final color = accentColor ?? context.colorScheme.primary;
    return _NoticeSurface(
      accentColor: leading == null ? null : color,
      child: Row(
        children: [
          if (leading != null) ...[
            ExcludeSemantics(
              child: AppIconBadge(
                size: AppNoticeSnackBarTokens.leadingSize,
                decoration: AppNoticeSnackBarTokens.iconDecorationFor(color),
                child: Icon(
                  leading,
                  color: color,
                  size: AppNoticeSnackBarTokens.iconSize,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
          ],
          Expanded(
            child: Column(
              mainAxisSize: .min,
              crossAxisAlignment: .start,
              children: [
                if (heading != null) ...[
                  Text(
                    heading,
                    style: AppNoticeSnackBarTokens.titleStyleFor(context),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                ],
                Text(
                  message,
                  style: heading == null
                      ? AppUndoSnackBarTokens.messageStyleFor(context)
                      : AppNoticeSnackBarTokens.detailStyleFor(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NoticeSurface extends StatelessWidget {
  const _NoticeSurface({required this.child, this.accentColor});

  final Widget child;
  final Color? accentColor;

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
          decoration: AppNoticeSnackBarTokens.decorationFor(
            context,
            accentColor: accentColor,
          ),
          child: content,
        ),
      ),
    );
  }
}
