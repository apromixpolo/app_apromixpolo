import 'day_outcome.dart';

/// Streak and consistency figures.
class ProgressSummary {
  const ProgressSummary({
    required this.currentStreak,
    required this.bestStreak,
    required this.monthDone,
    required this.monthTotal,
    required this.week,
    required this.weeks,
    required this.trend,
    this.recent = const [],
  });

  final int currentStreak;
  final int bestStreak;

  /// Last 30 days.
  final int monthDone;
  final int monthTotal;

  /// Monday to Sunday of the current week. Null: no routines or not yet.
  final List<DayOutcome?> week;

  /// Share of days completed in each of the last 4 weeks, oldest first.
  final List<double?> weeks;

  /// Points gained between the first and last week with data.
  final int? trend;

  /// The last [recentDays] days ending today, oldest first. Null: no routines
  /// or the day is still open.
  final List<DayOutcome?> recent;

  static const recentDays = 40;

  int get monthPercent =>
      monthTotal == 0 ? 0 : (monthDone * 100 / monthTotal).round();

  int get weekDone => week.where((d) => d?.counts ?? false).length;
  int get weekTotal => week.where((d) => d != null).length;
}
