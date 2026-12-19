import 'package:app_apromixpolo/features/routines/service/today_rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('percentOf rounds and never goes past 100', () {
    expect(percentOf(38, 45), 84);
    expect(percentOf(45, 60), 75);
    expect(percentOf(90, 60), 100);
    expect(percentOf(10, 0), 0);
  });

  test('the streak grid starts on the week where the month starts', () {
    // December 2026 starts on a Tuesday and ends on a Thursday.
    final dates = streakGridDates(DateTime(2026, 12, 19));
    expect(dates, hasLength(35));
    expect(dates.first, DateTime(2026, 11, 30));
    expect(dates.first.weekday, DateTime.monday);
    expect(dates.last, DateTime(2027, 1, 3));
    expect(dates.last.weekday, DateTime.sunday);
  });

  test('a month that starts on a Monday has no days of the month before', () {
    // June 2026 starts on a Monday and ends on a Tuesday.
    final dates = streakGridDates(DateTime(2026, 6, 10));
    expect(dates.first, DateTime(2026, 6, 1));
    expect(dates.last, DateTime(2026, 7, 5));
  });

  test('a month can need six rows', () {
    // August 2026 starts on a Saturday and ends on a Monday.
    final dates = streakGridDates(DateTime(2026, 8, 31));
    expect(dates.length, 42);
    expect(dates.first, DateTime(2026, 7, 27));
  });
}
