/// Daily focus goal shown in Today, in minutes.
const focusGoalMinutes = 60;

/// Percentage of [goal] reached by [value], at most 100.
int percentOf(int value, int goal) =>
    goal <= 0 ? 0 : (value * 100 / goal).round().clamp(0, 100);

/// Dates of the streak grid, Monday first: the weeks of the month of
/// [today], from the week where the month starts to the week where it ends.
/// The first row is the week of day 1.
List<DateTime> streakGridDates(DateTime today) {
  final first = DateTime(today.year, today.month, 1);
  final last = DateTime(today.year, today.month + 1, 0);
  final start = DateTime(first.year, first.month, 1 - (first.weekday - 1));
  final end = DateTime(last.year, last.month, last.day + (7 - last.weekday));
  return [
    for (
      var date = start;
      !date.isAfter(end);
      date = DateTime(date.year, date.month, date.day + 1)
    )
      date,
  ];
}
