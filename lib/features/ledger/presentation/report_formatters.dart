import 'package:intl/intl.dart';

import '../../../shared/formatting/formatters.dart';
import '../domain/ledger.dart';
import '../domain/reports.dart';

extension MetricChangeFormatting on MetricChange {
  String deltaLabel(
    Currency currency,
    String locale,
  ) {
    final sign = delta > 0 ? '+' : '';
    final amount = currency.format(
      delta,
      locale,
    );
    final percent = percentage;
    if (percent == null) {
      return '$sign$amount';
    }

    final formattedPercent = NumberFormat(
      '0.0',
      locale,
    ).format(percent);
    return '$sign$amount ($sign$formattedPercent%)';
  }
}
