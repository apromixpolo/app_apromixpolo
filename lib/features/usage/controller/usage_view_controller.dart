import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../entity/app_usage.dart';
import '../entity/usage_data.dart';
import '../entity/usage_filter.dart';
import '../entity/usage_summaries.dart';
import '../service/usage_rules.dart';
import 'usage_providers.dart';

/// What the user chose to look at: which day or week and which filter.
class UsageViewState {
  const UsageViewState({
    required this.today,
    required this.date,
    this.week = false,
    this.filter = UsageFilter.all,
  });

  final DateTime today;

  /// Day shown, or any day of the week shown.
  final DateTime date;
  final bool week;
  final UsageFilter filter;

  String get mondayKey => mondayKeyOf(date);

  bool get canGoForward => DateTime(
        date.year,
        date.month,
        date.day + (week ? 7 : 1),
      ).isBefore(today.add(const Duration(days: 1)));

  UsageViewState copyWith({
    DateTime? today,
    DateTime? date,
    bool? week,
    UsageFilter? filter,
  }) =>
      UsageViewState(
        today: today ?? this.today,
        date: date ?? this.date,
        week: week ?? this.week,
        filter: filter ?? this.filter,
      );
}

class UsageViewController extends Notifier<UsageViewState> {
  @override
  UsageViewState build() {
    final today = _dayOf(DateTime.now());
    return UsageViewState(today: today, date: today);
  }

  DateTime _dayOf(DateTime d) => DateTime(d.year, d.month, d.day);

  void setWeek(bool week) => state = state.copyWith(week: week);

  void setFilter(UsageFilter filter) => state = state.copyWith(filter: filter);

  /// Moves one day or one week, never past today.
  void move(int direction) {
    final step = state.week ? 7 : 1;
    final date = state.date;
    final next = DateTime(date.year, date.month, date.day + direction * step);
    if (next.isAfter(state.today)) return;
    state = state.copyWith(date: next);
  }

  /// The user may have granted access in Android settings and come back, or
  /// a new day may have started.
  void refresh() {
    ref.invalidate(usageAccessProvider);
    ref.invalidate(usageSyncProvider);
    final now = _dayOf(DateTime.now());
    if (now != state.today) state = state.copyWith(today: now);
  }

  Future<void> addToBlacklist(AppUsage usage) =>
      ref.read(usageStatsServiceProvider).addToBlacklist(usage.app.id);

  Future<void> openAccessSettings() =>
      ref.read(usageStatsServiceProvider).openAccessSettings();
}

final usageViewProvider =
    NotifierProvider<UsageViewController, UsageViewState>(
  UsageViewController.new,
);

/// Usage of the week that contains the chosen date.
final usageCurrentDataProvider = Provider<AsyncValue<UsageData>>((ref) {
  final mondayKey = ref.watch(usageViewProvider.select((s) => s.mondayKey));
  return ref.watch(usageDataProvider(mondayKey));
});

final usageDaySummaryProvider = Provider<AsyncValue<UsageDaySummary>>((ref) {
  final date = ref.watch(usageViewProvider.select((s) => s.date));
  final service = ref.watch(usageStatsServiceProvider);
  return ref
      .watch(usageCurrentDataProvider)
      .whenData((data) => service.summarizeDay(data, date));
});

final usageWeekSummaryProvider = Provider<AsyncValue<UsageWeekSummary>>((ref) {
  final date = ref.watch(usageViewProvider.select((s) => s.date));
  final service = ref.watch(usageStatsServiceProvider);
  return ref
      .watch(usageCurrentDataProvider)
      .whenData((data) => service.summarizeWeek(data, date));
});
