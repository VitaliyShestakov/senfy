import 'package:flutter/material.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppSubscriptionTokens {
  static BoxDecoration planBadgeFor(
    BuildContext context, {
    required bool active,
  }) => BoxDecoration(
    color:
        (active ? context.colors.premium : context.colorScheme.onSurfaceVariant)
            .withValues(alpha: .09),
    borderRadius: .circular(AppRadii.control),
    border: Border.all(
      color:
          (active ? context.colors.premium : context.colorScheme.outlineVariant)
              .withValues(alpha: .35),
    ),
  );
}
