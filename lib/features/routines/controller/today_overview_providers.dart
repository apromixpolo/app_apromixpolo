import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/date_keys.dart';
import '../../challenges/controller/recovery_providers.dart';
import '../../progress/controller/progress_providers.dart';
import '../../progress/entity/day_outcome.dart';
import '../../settings/controller/settings_providers.dart';
import '../../usage/controller/usage_providers.dart';
import '../entity/pending_recovery.dart';
import '../entity/streak_day.dart';
import '../entity/today_overview.dart';

/// The only place where Today reads from Progress, Usage and Settings. Each
/// piece loads on its own, so a missing one shows its empty state.
final todayOverviewProvider = Provider<TodayOverview>((ref) {
  final progress = ref.watch(progressProvider).value;
  final limit = ref.watch(dailyLimitMinutesProvider).value;

  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final monday = DateTime(today.year, today.month, today.day - (today.weekday - 1));
  final usage = ref.watch(usageDataProvider(dateKey(monday))).value;

  final focusMinutes = progress == null
      ? 0
      : progress.focusWeek
          .where((s) => dateKey(s.startedAt) == dateKey(today))
          .fold(0, (sum, s) => sum + s.minutes);

  return TodayOverview(
    streak: progress?.summary.currentStreak ?? 0,
    recent: [
      for (final outcome in progress?.summary.recent ?? const <DayOutcome?>[])
        switch (outcome) {
          DayOutcome.complete => StreakDay.complete,
          DayOutcome.minimum => StreakDay.minimum,
          DayOutcome.recovered => StreakDay.recovered,
          DayOutcome.missed => StreakDay.missed,
          null => null,
        },
    ],
    focusMinutes: focusMinutes,
    socialMinutes: usage?.totals(today).distracts ?? 0,
    dailyLimit: limit ?? 45,
  );
});

/// The recovery challenge of yesterday, if there is one still open.
final pendingRecoveryProvider = Provider<PendingRecovery?>((ref) {
  final challenge = ref.watch(recoveryChallengeProvider).value;
  return challenge == null
      ? null
      : PendingRecovery(missedCount: challenge.missedCount);
});
