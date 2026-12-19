/// Daily focus goal shown in Today, in minutes.
const focusGoalMinutes = 60;

/// Percentage of [goal] reached by [value], at most 100.
int percentOf(int value, int goal) =>
    goal <= 0 ? 0 : (value * 100 / goal).round().clamp(0, 100);

/// Weeks shown in the streak grid of Today.
const streakGridWeeks = 5;

/// Dates of the streak grid, Monday first: the current week and the
/// [streakGridWeeks] - 1 before it. The first row is the oldest week.
List<DateTime> streakGridDates(DateTime today) {
  final monday = DateTime(today.year, today.month, today.day - (today.weekday - 1));
  return [
    for (var i = 0; i < streakGridWeeks * 7; i++)
      DateTime(monday.year, monday.month, monday.day - 7 * (streakGridWeeks - 1) + i),
  ];
}
