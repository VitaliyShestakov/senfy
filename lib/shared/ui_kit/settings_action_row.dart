import 'package:flutter/material.dart';

import '../localization.dart';
import '../theme/app_tokens.dart';
import '../theme/settings_tokens.dart';
import 'tinted_icon.dart';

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
        minHeight: AppSettingsTokens.actionRowHeight,
      ),
      child: Padding(
        padding: AppSettingsTokens.actionPadding,
        child: Row(
          children: [
            ExcludeSemantics(
              child: AppTintedIcon(
                icon: icon,
                color:
                    iconColor ??
                    (accented
                        ? context.colorScheme.primary
                        : context.colorScheme.onSurfaceVariant),
                size: AppSettingsTokens.actionLeadingSize,
                iconSize: AppSizes.icon,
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
                    style: AppSettingsTokens.actionLabelFor(
                      context,
                      accented: accented,
                    ),
                  ),
                  if (subtitle case final text?) ...[
                    const SizedBox(height: AppSpacing.xs),
                    Text(text, style: AppSettingsTokens.noteFor(context)),
                  ],
                ],
              ),
            ),
            if (trailing case final value?) ...[
              const SizedBox(width: AppSpacing.md),
              Flexible(flex: 2, child: value),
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
