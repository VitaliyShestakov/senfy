import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/preference_dropdown_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/layout/app_card.dart';
import 'package:flutter/material.dart';

enum AppPreferenceFieldMode { navigation, dropdown }

enum AppPreferenceFieldPresentation { card, grouped }

/// Shared selection row, optionally grouped inside an existing material card.
class AppPreferenceField extends StatelessWidget {
  const AppPreferenceField({
    super.key,
    this.label,
    required this.value,
    required this.leading,
    required this.onTap,
    this.expanded = false,
    this.mode = .navigation,
    this.presentation = .card,
  });

  final String? label;
  final String value;
  final Widget leading;
  final VoidCallback? onTap;
  final bool expanded;
  final AppPreferenceFieldMode mode;
  final AppPreferenceFieldPresentation presentation;

  @override
  Widget build(BuildContext context) {
    final content = InkWell(
      onTap: onTap,
      child: Padding(
        padding: const .all(AppSpacing.lg),
        child: Row(
          children: [
            ExcludeSemantics(child: leading),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                mainAxisSize: .min,
                children: [
                  if (label case final text?) ...[
                    Text(text, style: context.textTheme.bodySmall),
                    const SizedBox(height: AppSpacing.xs),
                  ],
                  Text(
                    value,
                    style: AppPreferenceDropdownTokens.textStyleFor(context)
                        .copyWith(
                          fontWeight: .w600,
                          color: onTap == null
                              ? context.theme.disabledColor
                              : context.colorScheme.onSurface,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            ExcludeSemantics(
              child: AnimatedRotation(
                turns: mode == .dropdown && expanded ? .5 : 0,
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : AppPreferenceDropdownTokens.duration,
                child: Icon(
                  mode == .dropdown
                      ? Icons.keyboard_arrow_down_rounded
                      : Icons.chevron_right_rounded,
                  color: context.colorScheme.onSurfaceVariant,
                  size: AppSizes.icon,
                ),
              ),
            ),
          ],
        ),
      ),
    );
    return MergeSemantics(
      child: Semantics(
        button: true,
        enabled: onTap != null,
        child: switch (presentation) {
          .card => AppCard(
            padding: .zero,
            border: expanded
                ? BorderSide(
                    color: context.colorScheme.primary.withValues(alpha: .5),
                  )
                : null,
            child: content,
          ),
          .grouped => content,
        },
      ),
    );
  }
}
