import 'package:drift/drift.dart';

import '../../../core/data/base_dao.dart';
import '../../../core/platform/usage_service.dart';
import '../../../data/database/app_database.dart';
import '../../../data/database/app_database_extensions.dart';

/// Raw rows needed to build the usage of a range of days.
typedef UsageRows = ({
  List<DailyUsageData> rows,
  Map<int, AppData> apps,

  /// Names of the active routines, by routine id.
  Map<int, String> routineNames,

  /// Links of each app with active routines, by app id.
  Map<int, List<RoutineAppData>> links,
});

/// Access to `daily_usage` and the parts of `app`, `routine` and
/// `routine_app` that the usage views need. `daily_usage` has a composite
/// key, so it does not extend BaseDao.
class UsageDao {
  UsageDao(this._db);

  final AppDatabase _db;

  /// Replaces the saved usage of one day with what Android reports.
  Future<void> replaceDay(String dayKey, List<UsageSample> samples) =>
      guardDb(
        'replaceDay',
        () => _db.transaction(() async {
          await (_db.delete(_db.dailyUsage)
                ..where((u) => u.date.equals(dayKey)))
              .go();
          for (final sample in samples) {
            final appId = await _db.ensureApp(sample.packageName, sample.name);
            await _db.into(_db.dailyUsage).insert(
                  DailyUsageCompanion.insert(
                    date: dayKey,
                    appId: appId,
                    minutes: sample.minutes,
                  ),
                );
          }
        }),
      );

  Future<void> addToBlacklist(int appId) => guardDb(
        'addToBlacklist',
        () => (_db.update(_db.app)..where((a) => a.id.equals(appId)))
            .write(const AppCompanion(isBlacklisted: Value(1))),
      );

  /// Emits every time something the usage views depend on changes.
  Stream<void> changes() => _db
      .customSelect(
        'SELECT 1',
        readsFrom: {_db.dailyUsage, _db.app, _db.routineApp, _db.routine},
      )
      .watch()
      .map((_) {});

  /// Usage rows between [fromKey] and [toKey] (both 'YYYY-MM-DD').
  Future<UsageRows> readRange(String fromKey, String toKey) =>
      guardDb('readRange', () async {
        final rows = await (_db.select(_db.dailyUsage)
              ..where(
                (u) =>
                    u.date.isBiggerOrEqualValue(fromKey) &
                    u.date.isSmallerOrEqualValue(toKey),
              ))
            .get();
        final apps = {
          for (final a in await _db.select(_db.app).get()) a.id: a,
        };
        final routineNames = {
          for (final r in await (_db.select(_db.routine)
                ..where((r) => r.isActive.equals(1)))
              .get())
            r.id: r.name,
        };
        final links = <int, List<RoutineAppData>>{};
        for (final link in await _db.select(_db.routineApp).get()) {
          if (routineNames.containsKey(link.routineId)) {
            links.putIfAbsent(link.appId, () => []).add(link);
          }
        }
        return (
          rows: rows,
          apps: apps,
          routineNames: routineNames,
          links: links,
        );
      });
}
