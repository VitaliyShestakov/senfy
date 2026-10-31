enum AppDatePickerMode { date, month, year }

abstract final class AppDatePickerRange {
  static const firstYear = 1900;
  static const lastYear = 2200;

  static DateTime get firstDate => DateTime(firstYear);

  static DateTime get lastDate => DateTime(lastYear, 12, 31);

  static DateTime normalize(DateTime value, AppDatePickerMode mode) {
    final date = DateTime(
      value.year,
      value.month,
      mode == .date ? value.day : 1,
    );
    if (date.isBefore(firstDate)) {
      return firstDate;
    }
    if (date.isAfter(lastDate)) {
      return mode == .date ? lastDate : DateTime(lastYear, 12);
    }
    return date;
  }
}
