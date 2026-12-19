/// Daily focus goal shown in Today, in minutes.
const focusGoalMinutes = 60;

/// Percentage of [goal] reached by [value], at most 100.
int percentOf(int value, int goal) =>
    goal <= 0 ? 0 : (value * 100 / goal).round().clamp(0, 100);
