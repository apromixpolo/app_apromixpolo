import 'package:drift/drift.dart';

import '../../domain/routine_rules.dart';
import '../../domain/usage_rules.dart';
import '../database/app_database.dart';
import '../services/usage_service.dart';

class AppUsage {
  const AppUsage({
    required this.app,
    required this.minutes,
    required this.appClass,
    required this.routineNames,
  });

  final AppData app;
  final int minutes;
  final AppClass appClass;

  /// Routines that link this app as helping or distracting.
  final List<String> routineNames;

  bool get blacklisted => app.isBlacklisted == 1;
}

/// Usage per day, from daily_usage. Keys are 'YYYY-MM-DD'.
class UsageData {
  const UsageData(this.days);

  final Map<String, List<AppUsage>> days;

  List<AppUsage> day(DateTime date) => days[dateKey(date)] ?? const [];

  UsageTotals totals(DateTime date) => day(date)
      .fold(const UsageTotals(), (sum, u) => sum.add(u.appClass, u.minutes));
}

class UsageRepository {
  UsageRepository(this._db);

  final AppDatabase _db;

  /// Replaces the saved usage of one day with what Android reports.
  Future<void> saveDay(DateTime day, List<UsageSample> samples) {
    final key = dateKey(day);
    return _db.transaction(() async {
      await (_db.delete(_db.dailyUsage)..where((u) => u.date.equals(key))).go();
      for (final sample in samples) {
        final existing = await (_db.select(_db.app)
              ..where((a) => a.packageName.equals(sample.packageName)))
            .getSingleOrNull();
        final appId = existing == null
            ? await _db.into(_db.app).insert(
                  AppCompanion.insert(
                    name: sample.name,
                    packageName: sample.packageName,
                  ),
                )
            : existing.id;
        if (existing != null && existing.name != sample.name) {
          await (_db.update(_db.app)..where((a) => a.id.equals(appId)))
              .write(AppCompanion(name: Value(sample.name)));
        }
        await _db.into(_db.dailyUsage).insert(
              DailyUsageCompanion.insert(
                date: key,
                appId: appId,
                minutes: sample.minutes,
              ),
            );
      }
    });
  }

  /// Adding an app to the blacklist is free. Removing one needs a challenge,
  /// which arrives in a later phase.
  Future<void> addToBlacklist(int appId) =>
      (_db.update(_db.app)..where((a) => a.id.equals(appId)))
          .write(const AppCompanion(isBlacklisted: Value(1)));

  Stream<UsageData> watch(DateTime from, DateTime to) => _db
      .customSelect(
        'SELECT 1',
        readsFrom: {_db.dailyUsage, _db.app, _db.routineApp, _db.routine},
      )
      .watch()
      .asyncMap((_) => load(from, to));

  Future<UsageData> load(DateTime from, DateTime to) async {
    final rows = await (_db.select(_db.dailyUsage)
          ..where(
            (u) =>
                u.date.isBiggerOrEqualValue(dateKey(from)) &
                u.date.isSmallerOrEqualValue(dateKey(to)),
          ))
        .get();
    final apps = {for (final a in await _db.select(_db.app).get()) a.id: a};
    final routines = {
      for (final r in await (_db.select(_db.routine)
            ..where((r) => r.isActive.equals(1)))
          .get())
        r.id: r.name,
    };
    final links = <int, List<RoutineAppData>>{};
    for (final link in await _db.select(_db.routineApp).get()) {
      if (routines.containsKey(link.routineId)) {
        links.putIfAbsent(link.appId, () => []).add(link);
      }
    }

    final days = <String, List<AppUsage>>{};
    for (final row in rows) {
      final app = apps[row.appId]!;
      final appLinks = links[app.id] ?? const <RoutineAppData>[];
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
                    routines[l.routineId]!,
              ],
            ),
          );
    }
    for (final list in days.values) {
      list.sort((a, b) => b.minutes.compareTo(a.minutes));
    }
    return UsageData(days);
  }
}
