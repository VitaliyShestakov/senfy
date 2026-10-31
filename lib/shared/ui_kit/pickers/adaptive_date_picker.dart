import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/picker_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/theme/foundations/neutral_surface_theme.dart';
import 'package:cashify/shared/ui_kit/pickers/cupertino_date_picker_sheet.dart';
import 'package:cashify/shared/ui_kit/pickers/date_picker_mode.dart';
import 'package:cashify/shared/ui_kit/pickers/material_period_picker_dialog.dart';
import 'package:flutter/material.dart';

export 'package:cashify/shared/ui_kit/pickers/date_picker_mode.dart'
    show AppDatePickerMode;

/// Period pickers never expose a day; full dates belong to transaction forms.
Future<DateTime?> showAppDatePicker(
  BuildContext context, {
  required DateTime initialDate,
  AppDatePickerMode mode = .date,
}) {
  final date = AppDatePickerRange.normalize(initialDate, mode);
  if (context.theme.platform == .iOS) {
    return showModalBottomSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: false,
      shape: const RoundedRectangleBorder(
        borderRadius: AppPickerTokens.sheetRadius,
      ),
      clipBehavior: .antiAlias,
      backgroundColor: AppNeutralSurfaceTheme.backgroundFor(
        context.theme.brightness,
      ),
      elevation: 0,
      constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
      sheetAnimationStyle: AppMotion.quickSheet,
      builder: (context) => Theme(
        data: AppNeutralSurfaceTheme.build(context.theme),
        child: AppCupertinoDatePickerSheet(initialDate: date, mode: mode),
      ),
    );
  }
  if (mode == .date) {
    return showDatePicker(
      context: context,
      initialDate: date,
      firstDate: AppDatePickerRange.firstDate,
      lastDate: AppDatePickerRange.lastDate,
      builder: (context, child) => Theme(
        data: AppNeutralSurfaceTheme.build(context.theme),
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
  return showDialog<DateTime>(
    context: context,
    builder: (context) => Theme(
      data: AppNeutralSurfaceTheme.build(context.theme),
      child: AppMaterialPeriodPickerDialog(initialDate: date, mode: mode),
    ),
  );
}
