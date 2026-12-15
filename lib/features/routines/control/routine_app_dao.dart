import 'package:drift/drift.dart';

import '../../../core/data/base_dao.dart';
import '../../../data/database/app_database.dart';
import '../../../data/database/app_database_extensions.dart';
import '../entity/routine_edit_data.dart';

/// Access to `routine_app` (composite key, so no [BaseDao]) and to the app
/// reads that routines need.
class RoutineAppDao {
  RoutineAppDao(this._db);

  final AppDatabase _db;

  Future<List<RoutineAppLink>> findByRoutine(int routineId) =>
      guardDb('findByRoutine', () async {
        final rows = await (_db.select(_db.routineApp).join([
          innerJoin(_db.app, _db.app.id.equalsExp(_db.routineApp.appId)),
        ])
              ..where(_db.routineApp.routineId.equals(routineId)))
            .get();
        return [
          for (final row in rows)
            (
              app: row.readTable(_db.app),
              classification: row.read(_db.routineApp.classification)!,
            ),
        ];
      });

  Future<void> deleteByRoutine(int routineId) => guardDb(
        'deleteByRoutine',
        () => (_db.delete(_db.routineApp)
              ..where((l) => l.routineId.equals(routineId)))
            .go(),
      );

  /// Links an app (created if it is new) to a routine.
  Future<void> link(
    int routineId, {
    required String packageName,
    required String name,
    required String classification,
  }) =>
      guardDb('link', () async {
        final appId = await _db.ensureApp(packageName, name);
        await _db.into(_db.routineApp).insert(
              RoutineAppCompanion.insert(
                routineId: routineId,
                appId: appId,
                classification: classification,
              ),
              mode: InsertMode.insertOrReplace,
            );
      });

  Future<List<AppData>> blacklistedApps() => guardDb(
        'blacklistedApps',
        () => (_db.select(_db.app)
              ..where((a) => a.isBlacklisted.equals(1))
              ..orderBy([(a) => OrderingTerm(expression: a.name)]))
            .get(),
      );

  /// Emits when apps or links change.
  Stream<void> changes() => _db
      .customSelect('SELECT 1', readsFrom: {_db.app, _db.routineApp})
      .watch()
      .map((_) {});
}
