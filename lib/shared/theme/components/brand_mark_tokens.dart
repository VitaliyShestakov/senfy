import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:flutter/material.dart';

abstract final class AppBrandMarkTokens {
  static BoxDecoration outlinedDecorationFor(BuildContext context) =>
      BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: .circular(AppRadii.badge),
        border: Border.all(
          color: context.colorScheme.primary.withValues(
            alpha: context.isDark ? .5 : .35,
          ),
        ),
      );
}
