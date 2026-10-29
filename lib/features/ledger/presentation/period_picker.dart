import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../shared/localization.dart';
import '../../../shared/ui_kit/app_widgets.dart';

class PeriodPicker extends StatelessWidget {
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
  Widget build(BuildContext context) => Column(
    children: [
      SizedBox(
        width: double.infinity,
        child: AppSegmentedControl<bool>(
          segments: [
            ButtonSegment(
              value: false,
              label: Text(context.l10n.month),
            ),
            ButtonSegment(
              value: true,
              label: Text(context.l10n.year),
            ),
          ],
          selected: {yearly},
          onSelectionChanged: (value) => onYearly(value.first),
        ),
      ),
      const SizedBox(height: 4),
      Row(
        children: [
          IconButton(
            tooltip: context.l10n.previousPeriod,
            onPressed: period.year <= 1900 && (yearly || period.month == 1)
                ? null
                : () => onPeriod(
                    DateTime(
                      period.year - (yearly ? 1 : 0),
                      period.month - (yearly ? 0 : 1),
                    ),
                  ),
            icon: const Icon(Icons.chevron_left),
          ),
          Expanded(
            child: AppTextButton(
              onPressed: () async {
                if (yearly) {
                  final year = await showDialog<int>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text(context.l10n.chooseAYear),
                      content: SizedBox(
                        width: 300,
                        height: 320,
                        child: YearPicker(
                          firstDate: DateTime(1900),
                          lastDate: DateTime(2200),
                          selectedDate: period,
                          onChanged: (value) => Navigator.pop(
                            context,
                            value.year,
                          ),
                        ),
                      ),
                    ),
                  );
                  if (year != null) {
                    onPeriod(
                      DateTime(
                        year,
                        period.month,
                      ),
                    );
                  }
                } else {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: period,
                    firstDate: DateTime(1900),
                    lastDate: DateTime(
                      2200,
                      12,
                      31,
                    ),
                  );
                  if (date != null) {
                    onPeriod(
                      DateTime(
                        date.year,
                        date.month,
                      ),
                    );
                  }
                }
              },
              child: Text(
                yearly
                    ? '${period.year}'
                    : DateFormat.yMMMM(context.localeName).format(period),
                textAlign: .center,
                style: TextStyle(
                  color: context.colorScheme.onSurface,
                  fontWeight: .w700,
                  fontSize: 17,
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: context.l10n.nextPeriod,
            onPressed: period.year >= 2200 && (yearly || period.month == 12)
                ? null
                : () => onPeriod(
                    DateTime(
                      period.year + (yearly ? 1 : 0),
                      period.month + (yearly ? 0 : 1),
                    ),
                  ),
            icon: const Icon(Icons.chevron_right),
          ),
          IconButton(
            tooltip: context.l10n.currentPeriod,
            onPressed: () => onPeriod(
              DateTime(
                DateTime.now().year,
                DateTime.now().month,
              ),
            ),
            icon: const Icon(
              Icons.today_outlined,
              size: 20,
            ),
          ),
        ],
      ),
    ],
  );
}
