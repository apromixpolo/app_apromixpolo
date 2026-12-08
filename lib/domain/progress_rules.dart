/// Streak and consistency rules. See docs/reglas-de-negocio.md.
library;

import 'routine_rules.dart';

enum DayOutcome { complete, minimum, missed;

  /// The minimum version keeps the streak.
  bool get counts => this != missed;
}

/// Result of one day from the status of its routines, or null when the day
/// has no routines or is still open.
DayOutcome? dayOutcome(List<RoutineStatus> statuses, {required bool isPast}) {
  if (statuses.isEmpty) return null;
  var minimum = false;
  for (final status in statuses) {
    switch (status) {
      case RoutineStatus.missed:
        return DayOutcome.missed;
      case RoutineStatus.pending:
        return isPast ? DayOutcome.missed : null;
      case RoutineStatus.minimum:
        minimum = true;
      case RoutineStatus.done:
        break;
    }
  }
  return minimum ? DayOutcome.minimum : DayOutcome.complete;
}

class ProgressSummary {
  const ProgressSummary({
    required this.currentStreak,
    required this.bestStreak,
    required this.monthDone,
    required this.monthTotal,
    required this.week,
    required this.weeks,
    required this.trend,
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

  int get monthPercent =>
      monthTotal == 0 ? 0 : (monthDone * 100 / monthTotal).round();

  int get weekDone => week.where((d) => d?.counts ?? false).length;
  int get weekTotal => week.where((d) => d != null).length;
}

DateTime _addDays(DateTime date, int days) =>
    DateTime(date.year, date.month, date.day + days);

/// [byDate] maps 'YYYY-MM-DD' to the statuses of that day's routines.
///
/// Days without routines neither add to nor break the streak. A day open
/// today does not break it either. Recovering a streak with a challenge
/// arrives in a later phase.
ProgressSummary buildProgress(
  Map<String, List<RoutineStatus>> byDate,
  DateTime now,
) {
  final today = DateTime(now.year, now.month, now.day);
  final outcomes = <DateTime, DayOutcome>{};
  byDate.forEach((key, statuses) {
    final date = DateTime.parse(key);
    final outcome = dayOutcome(statuses, isPast: date.isBefore(today));
    if (outcome != null) outcomes[date] = outcome;
  });

  final dates = outcomes.keys.toList()..sort();

  var current = 0;
  for (final date in dates.reversed) {
    if (!outcomes[date]!.counts) break;
    current++;
  }

  var best = 0;
  var run = 0;
  for (final date in dates) {
    run = outcomes[date]!.counts ? run + 1 : 0;
    if (run > best) best = run;
  }

  (int done, int total) count(DateTime from, DateTime to) {
    var done = 0;
    var total = 0;
    for (final entry in outcomes.entries) {
      if (entry.key.isBefore(from) || entry.key.isAfter(to)) continue;
      total++;
      if (entry.value.counts) done++;
    }
    return (done, total);
  }

  final month = count(_addDays(today, -29), today);
  final monday = _addDays(today, -(today.weekday - 1));

  final weeks = <double?>[
    for (var i = 3; i >= 0; i--)
      () {
        final start = _addDays(monday, -7 * i);
        final (done, total) = count(start, _addDays(start, 6));
        return total == 0 ? null : done / total;
      }(),
  ];
  final withData = weeks.whereType<double>().toList();

  return ProgressSummary(
    currentStreak: current,
    bestStreak: best,
    monthDone: month.$1,
    monthTotal: month.$2,
    week: [for (var i = 0; i < 7; i++) outcomes[_addDays(monday, i)]],
    weeks: weeks,
    trend: withData.length < 2
        ? null
        : ((withData.last - withData.first) * 100).round(),
  );
}
