import 'package:flutter/material.dart';

import '../localization.dart';
import '../theme/app_tokens.dart';
import '../theme/preference_dropdown_tokens.dart';
import 'app_widgets.dart';

enum AppPreferenceFieldMode { navigation, dropdown }

/// Shared selection card; its chevron indicates a page or an inline dropdown.
class AppPreferenceField extends StatelessWidget {
  const AppPreferenceField({
    super.key,
    required this.label,
    required this.value,
    required this.leading,
    required this.onTap,
    this.expanded = false,
    this.mode = .navigation,
  });

  final String label;
  final String value;
  final Widget leading;
  final VoidCallback? onTap;
  final bool expanded;
  final AppPreferenceFieldMode mode;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Semantics(
      button: true,
      enabled: onTap != null,
      child: AppCard(
        padding: .zero,
        border: expanded
            ? BorderSide(
                color: context.colorScheme.primary.withValues(alpha: .5),
              )
            : null,
        child: InkWell(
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
                      Text(label, style: context.textTheme.bodySmall),
                      const SizedBox(height: AppSpacing.xs),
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
        ),
      ),
    ),
  );
}
