import 'package:app_apromixpolo/shared/routine_status.dart';
import 'package:app_apromixpolo/features/progress/entity/day_outcome.dart';
import 'package:app_apromixpolo/features/progress/service/progress_rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const done = RoutineStatus.done;
  const minimum = RoutineStatus.minimum;
  const missed = RoutineStatus.missed;
  const pending = RoutineStatus.pending;
  // A Wednesday.
  final today = DateTime(2026, 12, 9);

  test('a day counts only when every routine is completed', () {
    expect(dayOutcome([done, minimum], isPast: true), DayOutcome.minimum);
    expect(dayOutcome([done, done], isPast: true), DayOutcome.complete);
    expect(dayOutcome([done, missed], isPast: true), DayOutcome.missed);
    expect(dayOutcome([done, pending], isPast: true), DayOutcome.missed);
    expect(dayOutcome([done, pending], isPast: false), isNull);
    expect(dayOutcome([], isPast: true), isNull);
  });

  test('the minimum version keeps the streak', () {
    final summary = buildProgress({
      '2026-12-07': [done],
      '2026-12-08': [minimum],
    }, today);
    expect(summary.currentStreak, 2);
  });

  test('days without routines and an open today do not break it', () {
    final summary = buildProgress({
      '2026-12-06': [done],
      // 7 Dec has no routines.
      '2026-12-08': [done],
      '2026-12-09': [pending],
    }, today);
    expect(summary.currentStreak, 2);
  });

  test('a missed day resets the streak but keeps the best one', () {
    final summary = buildProgress({
      '2026-12-03': [done],
      '2026-12-04': [done],
      '2026-12-05': [done],
      '2026-12-07': [missed],
      '2026-12-08': [done],
    }, today);
    expect(summary.currentStreak, 1);
    expect(summary.bestStreak, 3);
  });

  test('the week starts on Monday and future days are empty', () {
    final summary = buildProgress({
      '2026-12-07': [done],
      '2026-12-08': [minimum],
      '2026-12-09': [pending],
    }, today);
    expect(summary.week[0], DayOutcome.complete);
    expect(summary.week[1], DayOutcome.minimum);
    expect(summary.week[2], isNull);
    expect(summary.weekDone, 2);
    expect(summary.weekTotal, 2);
  });

  test('monthly percentage and trend between weeks', () {
    final summary = buildProgress({
      // Three weeks ago: 1 of 2 days.
      '2026-11-16': [done],
      '2026-11-17': [missed],
      // This week: 2 of 2 days.
      '2026-12-07': [done],
      '2026-12-08': [done],
    }, today);
    expect(summary.monthDone, 3);
    expect(summary.monthTotal, 4);
    expect(summary.monthPercent, 75);
    expect(summary.weeks.first, 0.5);
    expect(summary.weeks.last, 1.0);
    expect(summary.trend, 50);
  });

  test('without history there are no numbers to invent', () {
    final summary = buildProgress({}, today);
    expect(summary.currentStreak, 0);
    expect(summary.monthPercent, 0);
    expect(summary.trend, isNull);
  });

  test('recent days end today, oldest first', () {
    final summary = buildProgress({
      '2026-12-08': [done],
      '2026-12-09': [pending],
    }, today);
    expect(summary.recent, hasLength(40));
    expect(summary.recent[38], DayOutcome.complete);
    // Today is still open.
    expect(summary.recent[39], isNull);
  });

  test('a day recovered with a challenge counts for the streak', () {
    final summary = buildProgress({
      '2026-12-07': [done],
      '2026-12-08': [missed],
    }, today, recovered: {'2026-12-08'});
    expect(summary.currentStreak, 2);
    expect(summary.recent.last, isNull);
    expect(summary.recent[summary.recent.length - 2], DayOutcome.recovered);
  });

  test('a day with an open challenge neither breaks nor adds to the streak',
      () {
    final summary = buildProgress({
      '2026-12-06': [done],
      '2026-12-07': [done],
      '2026-12-08': [missed],
    }, today, pending: {'2026-12-08'});
    expect(summary.currentStreak, 2);
  });

  test('a missed day without challenge breaks the streak', () {
    final summary = buildProgress({
      '2026-12-07': [done],
      '2026-12-08': [missed],
    }, today);
    expect(summary.currentStreak, 0);
  });
}
