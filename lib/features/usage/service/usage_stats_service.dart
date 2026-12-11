import '../../../core/platform/usage_service.dart';
import '../../../data/database/app_database.dart';
import '../../../domain/routine_rules.dart';
import '../control/usage_dao.dart';
import '../control/usage_source.dart';
import '../entity/app_class.dart';
import '../entity/app_usage.dart';
import '../entity/usage_data.dart';
import '../entity/usage_filter.dart';
import '../entity/usage_summaries.dart';
import 'usage_rules.dart';

/// Business logic of the usage module: saving what Android reports,
/// classifying apps and preparing the numbers each view shows.
class UsageStatsService {
  UsageStatsService({required this._dao, required this._source});

  final UsageDao _dao;
  final UsageSource _source;

  Future<bool> hasAccess() => _source.hasAccess();

  Future<void> openAccessSettings() => _source.openAccessSettings();

  /// Replaces the saved usage of one day with [samples].
  Future<void> saveDay(DateTime day, List<UsageSample> samples) =>
      _dao.replaceDay(dateKey(day), samples);

  /// Copies the last [days] days of usage from Android into the database.
  /// Android only keeps a few days of detail.
  Future<void> syncRecentDays(DateTime now, {int days = 7}) async {
    for (var i = 0; i < days; i++) {
      final day = DateTime(now.year, now.month, now.day - i);
      await saveDay(day, await _source.usageForDay(day, now));
    }
  }

  /// Adding an app to the blacklist is free. Removing one needs a challenge,
  /// which arrives in a later phase.
  Future<void> addToBlacklist(int appId) => _dao.addToBlacklist(appId);

  Stream<UsageData> watch(DateTime from, DateTime to) =>
      _dao.changes().asyncMap((_) => load(from, to));

  Future<UsageData> load(DateTime from, DateTime to) async {
    final data = await _dao.readRange(dateKey(from), dateKey(to));
    final days = <String, List<AppUsage>>{};
    for (final row in data.rows) {
      final app = data.apps[row.appId]!;
      final appLinks = data.links[app.id] ?? const <RoutineAppData>[];
      days.putIfAbsent(row.date, () => []).add(
            AppUsage(
              app: app,
              minutes: row.minutes,
              appClass: classifyApp(
                blacklisted: app.isBlacklisted == 1,
                links: appLinks.map((l) => l.classification),
              ),
              routineNames: [
                for (final l in appLinks)
                  if (l.classification != 'exception')
                    data.routineNames[l.routineId]!,
              ],
            ),
          );
    }
    for (final list in days.values) {
      list.sort((a, b) => b.minutes.compareTo(a.minutes));
    }
    return UsageData(days);
  }

  UsageDaySummary summarizeDay(UsageData data, DateTime date) {
    final totals = data.totals(date);
    final before =
        data.totals(DateTime(date.year, date.month, date.day - 1)).total;
    final apps = data.day(date);
    int count(AppClass c) => apps.where((u) => u.appClass == c).length;
    return (
      totals: totals,
      before: before,
      diff: totals.total - before,
      apps: apps,
      longest: apps.isEmpty ? 1 : apps.first.minutes,
      helpsCount: count(AppClass.helps),
      distractsCount: count(AppClass.distracts),
    );
  }

  /// Totals of each day of the week of [date], Monday to Sunday.
  UsageWeekSummary summarizeWeek(UsageData data, DateTime date) {
    final monday = DateTime.parse(mondayKeyOf(date));
    final days = [
      for (var i = 0; i < 7; i++)
        data.totals(DateTime(monday.year, monday.month, monday.day + i)),
    ];
    final withData = days.where((t) => t.total > 0).toList();
    return (
      days: days,
      average: withData.isEmpty
          ? 0
          : withData.fold(0, (s, t) => s + t.total) ~/ withData.length,
      highest: days.fold(1, (m, t) => t.total > m ? t.total : m),
    );
  }

  List<AppUsage> filterApps(List<AppUsage> apps, UsageFilter filter) =>
      switch (filter) {
        UsageFilter.all => apps,
        UsageFilter.helps =>
          apps.where((u) => u.appClass == AppClass.helps).toList(),
        UsageFilter.distracts =>
          apps.where((u) => u.appClass == AppClass.distracts).toList(),
      };
}
