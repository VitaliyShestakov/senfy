final class HomePeriod {
  const HomePeriod({required this.date, this.yearly = false});

  final DateTime date;
  final bool yearly;

  HomePeriod copyWith({DateTime? date, bool? yearly}) =>
      .new(date: date ?? this.date, yearly: yearly ?? this.yearly);
}
