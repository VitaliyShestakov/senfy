import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/settings_action_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/selection/preference_badge.dart';

/// A compact, full-width action inside a clipped settings card.
class AppSettingsActionRow extends StatelessWidget {
  const AppSettingsActionRow({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.accented = false,
    this.interactive = true,
    this.iconColor,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool accented;
  final bool interactive;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final content = ConstrainedBox(
      constraints: const BoxConstraints(
        minHeight: AppSettingsActionTokens.actionRowHeight,
      ),
      child: Padding(
        padding: AppSettingsActionTokens.actionPadding,
        child: Row(
          children: [
            ExcludeSemantics(
              child: AppPreferenceIconBadge(
                icon: icon,
                color:
                    iconColor ??
                    (accented
                        ? context.colorScheme.primary
                        : context.colorScheme.onSurfaceVariant),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: .start,
                mainAxisSize: .min,
                children: [
                  Text(
                    title,
                    style: AppSettingsActionTokens.actionLabelFor(
                      context,
                      accented: accented,
                    ),
                  ),
                  if (subtitle case final text?) ...[
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      text,
                      style: AppSettingsActionTokens.subtitleFor(context),
                    ),
                  ],
                ],
              ),
            ),
            if (trailing case final value?) ...[
              const SizedBox(width: AppSpacing.md),
              Flexible(
                flex: 2,
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: value,
                ),
              ),
            ] else if (interactive) ...[
              const SizedBox(width: AppSpacing.sm),
              ExcludeSemantics(
                child: Icon(
                  Icons.chevron_right_rounded,
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
    return interactive ? InkWell(onTap: onTap, child: content) : content;
  }
}
