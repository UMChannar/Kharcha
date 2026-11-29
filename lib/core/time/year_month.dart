import 'package:flutter/foundation.dart';

@immutable
class YearMonth implements Comparable<YearMonth> {
  const YearMonth(this.year, this.month);

  factory YearMonth.fromDate(DateTime date) => YearMonth(date.year, date.month);

  final int year;
  final int month;

  DateTime get start => DateTime(year, month);

  DateTime get endExclusive => DateTime(year, month + 1);

  int get daysInMonth => DateTime(year, month + 1, 0).day;

  YearMonth next() => YearMonth.fromDate(DateTime(year, month + 1));

  YearMonth previous() => YearMonth.fromDate(DateTime(year, month - 1));

  bool contains(DateTime date) => date.year == year && date.month == month;

  @override
  int compareTo(YearMonth other) => year != other.year
      ? year.compareTo(other.year)
      : month.compareTo(other.month);

  @override
  bool operator ==(Object other) =>
      other is YearMonth && other.year == year && other.month == month;

  @override
  int get hashCode => Object.hash(year, month);

  @override
  String toString() => '$year-${month.toString().padLeft(2, '0')}';
}
