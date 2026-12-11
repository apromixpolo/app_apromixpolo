import 'package:drift/drift.dart';

import '../../../core/data/base_dao.dart';
import '../../../data/database/app_database.dart';
import '../../../domain/routine_rules.dart';
import '../entity/focus_record.dart';
import '../entity/focus_status.dart';

/// Date and time as stored in the database: YYYY-MM-DD HH:MM:SS.
String dateTimeKey(DateTime time) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${time.year.toString().padLeft(4, '0')}-${two(time.month)}-'
      '${two(time.day)} ${two(time.hour)}:${two(time.minute)}:'
      '${two(time.second)}';
}

/// Access to the `focus_session` table.
class FocusSessionDao extends BaseDao<FocusSession, FocusSessionData> {
  FocusSessionDao(AppDatabase db)
      : _db = db,
        super(db, db.focusSession, db.focusSession.id);

  final AppDatabase _db;

  Future<int> start({
    required int? routineId,
    required int plannedMinutes,
    required DateTime now,
  }) =>
      insert(
        FocusSessionCompanion.insert(
          routineId: Value(routineId),
          startedAt: dateTimeKey(now),
          plannedMinutes: plannedMinutes,
        ),
      );

  Future<void> finish(
    int id, {
    required FocusStatus status,
    required int actualMinutes,
    required DateTime now,
  }) =>
      update(
        id,
        FocusSessionCompanion(
          status: Value(status.value),
          actualMinutes: Value(actualMinutes),
          endedAt: Value(dateTimeKey(now)),
        ),
      );

  /// Sessions left open because the app was closed are saved as interrupted.
  Future<void> closeStale(DateTime now) => runDb(
        'closeStale',
        () => (_db.update(_db.focusSession)
              ..where((s) => s.status.equals(FocusStatus.inProgress.value)))
            .write(
          FocusSessionCompanion(
            status: Value(FocusStatus.interrupted.value),
            actualMinutes: const Value(0),
            endedAt: Value(dateTimeKey(now)),
          ),
        ),
      );

  /// Finished sessions of [day], newest first.
  Future<List<FocusRecord>> findDay(DateTime day) =>
      _records((s) => s.startedAt.like('${dateKey(day)}%'));

  /// Finished sessions from [start] onwards, newest first.
  Future<List<FocusRecord>> findFrom(DateTime start) =>
      _records((s) => s.startedAt.isBiggerOrEqualValue(dateKey(start)));

  /// Emits the sessions of [day] every time a session or a routine changes
  /// (a routine can be renamed).
  Stream<List<FocusRecord>> watchDay(DateTime day) => _db
      .customSelect(
        'SELECT 1',
        readsFrom: {_db.focusSession, _db.routine},
      )
      .watch()
      .asyncMap((_) => findDay(day));

  /// One query that also reads the routine name. Sessions still in progress
  /// are not listed.
  Future<List<FocusRecord>> _records(
    Expression<bool> Function(FocusSession session) filter,
  ) =>
      runDb('records', () async {
        final session = _db.focusSession;
        final query = _db.select(session).join([
          leftOuterJoin(
            _db.routine,
            _db.routine.id.equalsExp(session.routineId),
          ),
        ])
          ..where(
            filter(session) &
                session.status.equals(FocusStatus.inProgress.value).not(),
          )
          ..orderBy([OrderingTerm.desc(session.startedAt)]);
        final rows = await query.get();
        return [
          for (final row in rows)
            FocusRecord(
              row.readTable(session),
              row.readTableOrNull(_db.routine)?.name,
            ),
        ];
      });
}
