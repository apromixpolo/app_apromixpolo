import 'streak_day.dart';

/// Figures of the summary cards at the top of Today.
class TodayOverview {
  const TodayOverview({
    this.streak = 0,
    this.recent = const [],
    this.focusMinutes = 0,
    this.socialMinutes = 0,
    this.dailyLimit = 45,
  });

  final int streak;

  /// Last days ending today, oldest first.
  final List<StreakDay?> recent;
  final int focusMinutes;

  /// Time today in the blacklisted apps.
  final int socialMinutes;
  final int dailyLimit;
}
