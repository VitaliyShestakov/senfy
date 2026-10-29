import 'failures.dart';

String dateKey(DateTime value) =>
    '${value.year.toString().padLeft(
      4,
      '0',
    )}-${value.month.toString().padLeft(
      2,
      '0',
    )}-${value.day.toString().padLeft(
      2,
      '0',
    )}';
String monthKey(DateTime value) =>
    dateKey(
      DateTime(
        value.year,
        value.month,
      ),
    ).substring(
      0,
      7,
    );
DateTime parseDate(String value) {
  if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(value)) {
    throw const DomainFailure(.date);
  }
  final date = DateTime.parse(value);
  if (dateKey(date) != value || date.year < 1900 || date.year > 2200) {
    throw const DomainFailure(.date);
  }
  return date;
}
