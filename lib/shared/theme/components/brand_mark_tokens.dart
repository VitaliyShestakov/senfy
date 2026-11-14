import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppBrandMarkTokens {
  static BoxDecoration decorationFor(BuildContext context) => BoxDecoration(
    color: context.colorScheme.surface,
    borderRadius: .circular(AppRadii.badge),
  );
}
