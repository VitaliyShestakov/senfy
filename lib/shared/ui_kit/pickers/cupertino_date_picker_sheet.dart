import 'dart:math' as math;

import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/picker_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_typography.dart';
import 'package:cashify/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:cashify/shared/ui_kit/buttons/app_secondary_button.dart';
import 'package:cashify/shared/ui_kit/pickers/date_picker_mode.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

enum _PeriodColumn { month, year }

class AppCupertinoDatePickerSheet extends StatefulWidget {
  const AppCupertinoDatePickerSheet({
    super.key,
    required this.initialDate,
    required this.mode,
  });

  final DateTime initialDate;
  final AppDatePickerMode mode;

  @override
  State<AppCupertinoDatePickerSheet> createState() =>
      _AppCupertinoDatePickerSheetState();
}

class _AppCupertinoDatePickerSheetState
    extends State<AppCupertinoDatePickerSheet> {
  late DateTime _selection;
  late final FixedExtentScrollController _months;
  late final FixedExtentScrollController _years;

  @override
  void initState() {
    super.initState();
    _selection = widget.initialDate;
    _months = FixedExtentScrollController(initialItem: _selection.month - 1);
    _years = FixedExtentScrollController(
      initialItem: _selection.year - AppDatePickerRange.firstYear,
    );
  }

  @override
  void dispose() {
    _months.dispose();
    _years.dispose();
    super.dispose();
  }

  void _onDateChanged(DateTime value) {
    _selection = AppDatePickerRange.normalize(value, widget.mode);
  }

  void _onMonthChanged(int index) {
    _selection = DateTime(_selection.year, index + 1);
  }

  void _onYearChanged(int index) {
    _selection = DateTime(
      AppDatePickerRange.firstYear + index,
      _selection.month,
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final title = switch (widget.mode) {
      .date => context.l10n.date,
      .month => context.l10n.chooseAMonth,
      .year => context.l10n.chooseAYear,
    };
    final style = AppTypography.pickerStyleFor(context);
    final itemExtent = math.max(
      AppPickerTokens.rowHeight,
      context.textScaler.scale(AppTypography.pickerFontSize) * 1.2 +
          AppSpacing.sm,
    );
    return CupertinoTheme(
      data: CupertinoThemeData(
        brightness: context.theme.brightness,
        primaryColor: scheme.primary,
        textTheme: CupertinoTextThemeData(
          dateTimePickerTextStyle: style,
          pickerTextStyle: style,
        ),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: .min,
            children: [
              Padding(
                padding: AppPickerTokens.headerPadding,
                child: Row(
                  children: [
                    Icon(
                      switch (widget.mode) {
                        .date => Icons.calendar_today_outlined,
                        .month => Icons.date_range_outlined,
                        .year => Icons.event_note_outlined,
                      },
                      color: scheme.onSurfaceVariant,
                      size: AppSizes.icon,
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(
                          title,
                          style: AppTypography.pickerTitleStyleFor(context),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    IconButton.outlined(
                      tooltip: context.l10n.close,
                      onPressed: () => Navigator.pop(context),
                      style: AppPickerTokens.closeStyleFor(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: AppPickerTokens.wheelPadding,
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AppPickerTokens.contentWidth,
                    ),
                    child: SizedBox(
                      height: math.min(
                        itemExtent * AppPickerTokens.visibleRows,
                        context.screenSize.height * .4,
                      ),
                      child: widget.mode == .date
                          ? _DateWheel(
                              selection: _selection,
                              itemExtent: itemExtent,
                              onDateChanged: _onDateChanged,
                            )
                          : _PeriodWheels(
                              mode: widget.mode,
                              itemExtent: itemExtent,
                              months: _months,
                              years: _years,
                              onMonthChanged: _onMonthChanged,
                              onYearChanged: _onYearChanged,
                            ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: AppPickerTokens.actionsPadding,
                child: Row(
                  children: [
                    Expanded(
                      child: AppSecondaryButton(
                        onPressed: () => Navigator.pop(context),
                        style: AppPickerTokens.cancelStyleFor(context),
                        child: Text(context.l10n.cancel),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: AppPrimaryButton.icon(
                        onPressed: () => Navigator.pop(context, _selection),
                        style: AppPickerTokens.doneStyleFor(context),
                        icon: const Icon(Icons.check_rounded, size: 20),
                        label: Text(context.l10n.pickerDone),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PeriodWheels extends StatelessWidget {
  const _PeriodWheels({
    required this.mode,
    required this.itemExtent,
    required this.months,
    required this.years,
    required this.onMonthChanged,
    required this.onYearChanged,
  });

  final AppDatePickerMode mode;
  final double itemExtent;

  final FixedExtentScrollController months;
  final FixedExtentScrollController years;

  final ValueChanged<int> onMonthChanged;
  final ValueChanged<int> onYearChanged;

  @override
  Widget build(BuildContext context) {
    final strings = CupertinoLocalizations.of(context);
    final yearFirst = switch (strings.datePickerDateOrder) {
      .ymd || .ydm => true,
      .mdy || .dmy => false,
    };
    final columns = mode == .year
        ? const <_PeriodColumn>[.year]
        : yearFirst
        ? const <_PeriodColumn>[.year, .month]
        : const <_PeriodColumn>[.month, .year];
    return Stack(
      alignment: .center,
      children: [
        IgnorePointer(
          child: Container(
            height: itemExtent,
            decoration: BoxDecoration(
              color: AppPickerTokens.selectionFor(context),
              borderRadius: .circular(AppPickerTokens.selectionRadius),
            ),
          ),
        ),
        Row(
          children: List<Widget>.generate(columns.length, (index) {
            final column = columns[index];
            return Expanded(
              flex: column == .month ? 3 : 2,
              child: CupertinoPicker.builder(
                scrollController: column == .month ? months : years,
                itemExtent: itemExtent,
                diameterRatio: AppPickerTokens.diameterRatio,
                squeeze: AppPickerTokens.squeeze,
                selectionOverlay: null,
                onSelectedItemChanged: column == .month
                    ? onMonthChanged
                    : onYearChanged,
                childCount: column == .month
                    ? 12
                    : AppDatePickerRange.lastYear -
                          AppDatePickerRange.firstYear +
                          1,
                itemBuilder: (context, index) => Padding(
                  padding: const .symmetric(horizontal: AppSpacing.sm),
                  child: Center(
                    child: FittedBox(
                      fit: .scaleDown,
                      child: Text(
                        column == .month
                            ? strings.datePickerStandaloneMonth(index + 1)
                            : strings.datePickerYear(
                                AppDatePickerRange.firstYear + index,
                              ),
                        style: AppTypography.pickerStyleFor(context),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }, growable: false),
        ),
      ],
    );
  }
}

class _DateWheel extends StatelessWidget {
  const _DateWheel({
    required this.selection,
    required this.itemExtent,
    required this.onDateChanged,
  });

  final DateTime selection;
  final double itemExtent;

  final ValueChanged<DateTime> onDateChanged;

  @override
  Widget build(BuildContext context) => CupertinoDatePicker(
    mode: .date,
    initialDateTime: selection,
    minimumDate: AppDatePickerRange.firstDate,
    maximumDate: AppDatePickerRange.lastDate,
    minimumYear: AppDatePickerRange.firstYear,
    maximumYear: AppDatePickerRange.lastYear,
    itemExtent: itemExtent,
    backgroundColor: context.colorScheme.surface,
    selectionOverlayBuilder:
        (context, {required columnCount, required selectedIndex}) =>
            DecoratedBox(
              decoration: BoxDecoration(
                color: AppPickerTokens.selectionFor(context),
                borderRadius: BorderRadiusDirectional.only(
                  topStart: selectedIndex == 0
                      ? const Radius.circular(AppPickerTokens.selectionRadius)
                      : Radius.zero,
                  bottomStart: selectedIndex == 0
                      ? const Radius.circular(AppPickerTokens.selectionRadius)
                      : Radius.zero,
                  topEnd: selectedIndex == columnCount - 1
                      ? const Radius.circular(AppPickerTokens.selectionRadius)
                      : Radius.zero,
                  bottomEnd: selectedIndex == columnCount - 1
                      ? const Radius.circular(AppPickerTokens.selectionRadius)
                      : Radius.zero,
                ),
              ),
            ),
    onDateTimeChanged: onDateChanged,
  );
}
