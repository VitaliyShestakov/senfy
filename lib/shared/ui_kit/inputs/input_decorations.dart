import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class AppInputDecorations {
  static InputDecoration panel(
    BuildContext context,
    InputDecoration decoration,
  ) {
    if (context.isDark) {
      return decoration;
    }

    final border = OutlineInputBorder(
      borderRadius: .circular(AppRadii.control),
      borderSide: const BorderSide(color: AppColors.inputOutlineLight),
    );

    return decoration.copyWith(
      fillColor: context.colorScheme.surface,
      enabledBorder: border,
      disabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: BorderSide(color: context.colorScheme.primary, width: 1.5),
      ),
      errorBorder: border.copyWith(
        borderSide: BorderSide(color: context.colorScheme.error),
      ),
      focusedErrorBorder: border.copyWith(
        borderSide: BorderSide(color: context.colorScheme.error, width: 1.5),
      ),
    );
  }
}
