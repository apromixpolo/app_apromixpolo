import 'package:drift/drift.dart';

import '../../../core/data/base_dao.dart';
import '../../../data/database/app_database.dart';

/// Read-only access to the data Progress is built from. The tables belong
/// to other modules (routines, focus); this module never writes to them.
class ProgressDao {
  ProgressDao(this._db);

  final AppDatabase _db;

  /// Emits every time a routine log, a routine or a focus session changes.
  Stream<void> changes() => _db
      .customSelect(
        'SELECT 1',
        readsFrom: {_db.routineLog, _db.routine, _db.focusSession, _db.day},
      )
      .watch()
      .map((_) {});

  /// All routine logs, newest first.
  Future<List<RoutineLogData>> findLogs() => guardDb(
        'findLogs',
        () => (_db.select(_db.routineLog)
              ..orderBy([
                (l) => OrderingTerm.desc(l.date),
                (l) => OrderingTerm.desc(l.id),
              ]))
            .get(),
      );

  /// Dates of the days with this status in the `day` table.
  Future<Set<String>> findDaysWithStatus(String status) => guardDb(
        'findDaysWithStatus',
        () async => {
          for (final d in await (_db.select(_db.day)
                ..where((d) => d.status.equals(status)))
              .get())
            ?d.date,
        },
      );

  /// Routine names by routine id.
  Future<Map<int, String>> findRoutineNames() => guardDb(
        'findRoutineNames',
        () async => {
          for (final r in await _db.select(_db.routine).get()) r.id: r.name,
        },
      );
}
