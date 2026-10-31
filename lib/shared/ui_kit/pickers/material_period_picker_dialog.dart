import 'dart:math' as math;

import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/buttons/app_text_button.dart';
import 'package:cashify/shared/ui_kit/pickers/date_picker_mode.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

enum _PeriodPickerStep { months, years }

class AppMaterialPeriodPickerDialog extends StatefulWidget {
  const AppMaterialPeriodPickerDialog({
    super.key,
    required this.initialDate,
    required this.mode,
  }) : assert(mode != .date);

  final DateTime initialDate;
  final AppDatePickerMode mode;

  @override
  State<AppMaterialPeriodPickerDialog> createState() =>
      _AppMaterialPeriodPickerDialogState();
}

class _AppMaterialPeriodPickerDialogState
    extends State<AppMaterialPeriodPickerDialog> {
  late DateTime _selection;
  late _PeriodPickerStep _step;

  @override
  void initState() {
    super.initState();
    _selection = widget.initialDate;
    _step = widget.mode == .year ? .years : .months;
  }

  void _onYearChanged(DateTime value) {
    setState(() {
      _selection = DateTime(value.year, _selection.month);
      if (widget.mode == .month) {
        _step = .months;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return AlertDialog(
      backgroundColor: scheme.surface,
      surfaceTintColor: AppColors.transparent,
      title: Text(
        _step == .years ? context.l10n.chooseAYear : context.l10n.chooseAMonth,
      ),
      content: SizedBox(
        width: 360,
        height: math.min(360, context.screenSize.height * .5),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            if (widget.mode == .month) ...[
              AppTextButton.icon(
                onPressed: () => setState(() {
                  _step = _step == .years ? .months : .years;
                }),
                icon: Icon(
                  _step == .years
                      ? Icons.expand_less_rounded
                      : Icons.expand_more_rounded,
                  size: 20,
                ),
                label: Text(
                  DateFormat.y(context.localeName).format(_selection),
                  style: context.textTheme.titleMedium,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
            Expanded(
              child: _step == .years
                  ? YearPicker(
                      firstDate: AppDatePickerRange.firstDate,
                      lastDate: AppDatePickerRange.lastDate,
                      selectedDate: _selection,
                      onChanged: _onYearChanged,
                    )
                  : LayoutBuilder(
                      builder: (context, constraints) => GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount:
                              context.textScaler.scale(14) > 20 ||
                                  constraints.maxWidth < 280
                              ? 2
                              : 3,
                          mainAxisExtent: math.max(
                            56,
                            context.textScaler.scale(14) * 2.4 + AppSpacing.lg,
                          ),
                          crossAxisSpacing: AppSpacing.sm,
                          mainAxisSpacing: AppSpacing.sm,
                        ),
                        itemCount: 12,
                        itemBuilder: (context, index) {
                          final month = index + 1;
                          final selected = month == _selection.month;
                          return OutlinedButton(
                            onPressed: () => setState(() {
                              _selection = DateTime(_selection.year, month);
                            }),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: selected
                                  ? scheme.primary
                                  : scheme.onSurface,
                              backgroundColor: selected
                                  ? scheme.surfaceContainerLow
                                  : scheme.surface,
                              padding: const .all(AppSpacing.xs),
                              side: BorderSide(
                                color: selected
                                    ? scheme.primary
                                    : scheme.outlineVariant,
                                width: selected ? 1.5 : 1,
                              ),
                              textStyle: context.textTheme.bodyMedium?.copyWith(
                                fontWeight: selected ? .w600 : .w500,
                              ),
                            ),
                            child: Text(
                              DateFormat.LLLL(context.localeName)
                                  .format(DateTime(_selection.year, month)),
                              textAlign: .center,
                            ),
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
      actions: [
        AppTextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(context.l10n.cancel),
        ),
        AppTextButton(
          onPressed: () => Navigator.pop(context, _selection),
          child: Text(context.l10n.pickerDone),
        ),
      ],
    );
  }
}
