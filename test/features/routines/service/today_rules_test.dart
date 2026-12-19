import 'package:app_apromixpolo/features/routines/service/today_rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('percentOf rounds and never goes past 100', () {
    expect(percentOf(38, 45), 84);
    expect(percentOf(45, 60), 75);
    expect(percentOf(90, 60), 100);
    expect(percentOf(10, 0), 0);
  });

  test('the streak grid starts on a Monday and ends on this Sunday', () {
    // A Saturday.
    final dates = streakGridDates(DateTime(2026, 12, 19));
    expect(dates, hasLength(35));
    expect(dates.first, DateTime(2026, 11, 16));
    expect(dates.first.weekday, DateTime.monday);
    expect(dates.last, DateTime(2026, 12, 20));
    expect(dates.last.weekday, DateTime.sunday);
  });

  test('on a Monday the grid still ends on that week', () {
    final dates = streakGridDates(DateTime(2026, 12, 14));
    expect(dates.first, DateTime(2026, 11, 16));
    expect(dates.last, DateTime(2026, 12, 20));
  });
}
