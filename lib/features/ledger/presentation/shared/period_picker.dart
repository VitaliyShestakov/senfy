import 'dart:async';

import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/period_picker_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/buttons/app_text_button.dart';
import 'package:cashify/shared/ui_kit/pickers/adaptive_date_picker.dart';
import 'package:cashify/shared/ui_kit/selection/app_segmented_control.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PeriodPicker extends StatefulWidget {
  const PeriodPicker({
    super.key,
    required this.period,
    required this.yearly,
    required this.onPeriod,
    required this.onYearly,
  });

  final DateTime period;
  final bool yearly;
  final ValueChanged<DateTime> onPeriod;
  final ValueChanged<bool> onYearly;

  @override
  State<PeriodPicker> createState() => _PeriodPickerState();
}

class _PeriodPickerState extends State<PeriodPicker>
    with WidgetsBindingObserver {
  Timer? _clockRefresh;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scheduleClockRefresh();
  }

  @override
  void dispose() {
    _clockRefresh?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == .resumed) {
      _refreshClock();
    } else {
      _clockRefresh?.cancel();
    }
  }

  void _scheduleClockRefresh() {
    _clockRefresh?.cancel();
    final now = DateTime.now();
    final midnight = DateTime(now.year, now.month, now.day + 1);
    _clockRefresh = Timer(midnight.difference(now), _refreshClock);
  }

  void _refreshClock() {
    if (!mounted) {
      return;
    }
    setState(() {});
    _scheduleClockRefresh();
  }

  void _returnToCurrent() {
    final now = DateTime.now();
    widget.onPeriod(DateTime(now.year, now.month));
  }

  Future<void> _selectPeriod() async {
    final date = await showAppDatePicker(
      context,
      initialDate: widget.period,
      mode: widget.yearly ? .year : .month,
    );
    if (date != null && mounted) {
      widget.onPeriod(DateTime(date.year, date.month));
    }
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final period = widget.period;
    final yearly = widget.yearly;
    final isCurrent =
        period.year == now.year && (yearly || period.month == now.month);
    final segmented = AppSegmentedControl<bool>(
      segments: [
        ButtonSegment(value: false, label: Text(context.l10n.month)),
        ButtonSegment(value: true, label: Text(context.l10n.year)),
      ],
      selected: <bool>{yearly},
      onSelectionChanged: (value) => widget.onYearly(value.first),
    );
    final current = _CurrentPeriodControl(
      isCurrent: isCurrent,
      yearly: yearly,
      onReturn: _returnToCurrent,
    );
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        segmented,
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            IconButton(
              tooltip: context.l10n.previousPeriod,
              onPressed: period.year <= 1900 && (yearly || period.month == 1)
                  ? null
                  : () => widget.onPeriod(
                      DateTime(
                        period.year - (yearly ? 1 : 0),
                        period.month - (yearly ? 0 : 1),
                      ),
                    ),
              icon: const Icon(Icons.chevron_left_rounded),
            ),
            Expanded(
              child: AppTextButton(
                onPressed: _selectPeriod,
                style: TextButton.styleFrom(
                  minimumSize: const Size(0, AppPeriodPickerTokens.minHeight),
                  padding: const .symmetric(horizontal: AppSpacing.sm),
                ),
                child: Row(
                  mainAxisAlignment: .center,
                  mainAxisSize: .min,
                  children: [
                    Flexible(
                      child: Text(
                        yearly
                            ? '${period.year}'
                            : DateFormat.yMMMM(context.localeName)
                                  .format(period),
                        textAlign: .center,
                        style: AppPeriodPickerTokens.periodLabelFor(context),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Icon(
                      Icons.expand_more_rounded,
                      size: AppPeriodPickerTokens.currentIconSize,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ),
            IconButton(
              tooltip: context.l10n.nextPeriod,
              onPressed: period.year >= 2200 && (yearly || period.month == 12)
                  ? null
                  : () => widget.onPeriod(
                      DateTime(
                        period.year + (yearly ? 1 : 0),
                        period.month + (yearly ? 0 : 1),
                      ),
                    ),
              icon: const Icon(Icons.chevron_right_rounded),
            ),
            const SizedBox(width: AppSpacing.sm),
            current,
          ],
        ),
      ],
    );
  }
}

class _CurrentPeriodControl extends StatelessWidget {
  const _CurrentPeriodControl({
    required this.isCurrent,
    required this.yearly,
    required this.onReturn,
  });

  final bool isCurrent;
  final bool yearly;
  final VoidCallback onReturn;

  @override
  Widget build(BuildContext context) => IconButton.filledTonal(
    tooltip: isCurrent
        ? (yearly ? context.l10n.currentYear : context.l10n.currentMonth)
        : (yearly
              ? context.l10n.returnToCurrentYear
              : context.l10n.returnToCurrentMonth),
    onPressed: isCurrent ? null : onReturn,
    style: AppPeriodPickerTokens.returnButtonFor(context, isCurrent: isCurrent),
    icon: const Icon(
      Icons.event_repeat_rounded,
      size: AppPeriodPickerTokens.currentIconSize,
    ),
  );
}
