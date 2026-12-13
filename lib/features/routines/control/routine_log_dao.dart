import 'package:drift/drift.dart';

import '../../../core/data/base_dao.dart';
import '../../../data/database/app_database.dart';
import '../../../shared/routine_status.dart';
import '../entity/today_routine.dart';

/// Access to `routine_log` and its checks (`routine_log_subtask`, which has
/// a composite key and is only reached through its log).
class RoutineLogDao extends BaseDao<RoutineLog, RoutineLogData> {
  RoutineLogDao(AppDatabase db)
      : _db = db,
        super(db, db.routineLog, db.routineLog.id);

  final AppDatabase _db;

  /// Runs [action] in one transaction. Other DAOs of the same database that
  /// run inside it join the transaction.
  Future<T> inTransaction<T>(Future<T> Function() action) =>
      runDb('transaction', () => _db.transaction(action));

  /// Emits every time a routine, a subtask, a log or a check changes.
  Stream<void> changes() => _db
      .customSelect(
        'SELECT 1',
        readsFrom: {
          _db.routine,
          _db.subtask,
          _db.routineLog,
          _db.routineLogSubtask,
        },
      )
      .watch()
      .map((_) {});

  /// Past days still pending are saved as missed.
  Future<void> closePending(String today) => runDb(
        'closePending',
        () => (_db.update(_db.routineLog)
              ..where(
                (l) =>
                    l.status.equals(RoutineStatus.pending.name) &
                    l.date.isSmallerThanValue(today),
              ))
            .write(
          RoutineLogCompanion(status: Value(RoutineStatus.missed.name)),
        ),
      );

  /// Logs of one day by routine id.
  Future<Map<int, RoutineLogData>> findByDate(String dayKey) => runDb(
        'findByDate',
        () async => {
          for (final log in await (_db.select(_db.routineLog)
                ..where((l) => l.date.equals(dayKey)))
              .get())
            log.routineId: log,
        },
      );

  Future<RoutineLogData> create(int routineId, String dayKey) => runDb(
        'create',
        () => _db.into(_db.routineLog).insertReturning(
              RoutineLogCompanion.insert(routineId: routineId, date: dayKey),
            ),
      );

  /// Makes sure the log has one unchecked entry per subtask.
  Future<void> ensureChecks(int logId, Iterable<int> subtaskIds) => runDb(
        'ensureChecks',
        () async {
          for (final subtaskId in subtaskIds) {
            await _db.into(_db.routineLogSubtask).insert(
                  RoutineLogSubtaskCompanion.insert(
                    routineLogId: logId,
                    subtaskId: subtaskId,
                  ),
                  mode: InsertMode.insertOrIgnore,
                );
          }
        },
      );

  Future<void> setCompleted(int logId, int subtaskId, bool completed) => runDb(
        'setCompleted',
        () => (_db.update(_db.routineLogSubtask)
              ..where(
                (c) =>
                    c.routineLogId.equals(logId) &
                    c.subtaskId.equals(subtaskId),
              ))
            .write(
          RoutineLogSubtaskCompanion(completed: Value(completed ? 1 : 0)),
        ),
      );

  /// Checked and total subtasks of a log.
  Future<({int completed, int total})> countChecks(int logId) => runDb(
        'countChecks',
        () async {
          final checks = await (_db.select(_db.routineLogSubtask)
                ..where((c) => c.routineLogId.equals(logId)))
              .get();
          return (
            completed: checks.where((c) => c.completed == 1).length,
            total: checks.length,
          );
        },
      );

  Future<void> setStatus(int logId, RoutineStatus status) =>
      update(logId, RoutineLogCompanion(status: Value(status.name)));

  Future<void> setNote(int logId, String? note) =>
      update(logId, RoutineLogCompanion(note: Value(note)));

  Future<void> setEmotion(int logId, String? emotion) =>
      update(logId, RoutineLogCompanion(emotion: Value(emotion)));

  /// Routines of one day with their log and subtasks, in three queries
  /// instead of three per routine.
  Future<List<TodayRoutine>> findDay(String dayKey) =>
      runDb('findDay', () async {
        final rows = await (_db.select(_db.routineLog).join([
          innerJoin(
            _db.routine,
            _db.routine.id.equalsExp(_db.routineLog.routineId),
          ),
        ])
              ..where(_db.routineLog.date.equals(dayKey)))
            .get();
        if (rows.isEmpty) return <TodayRoutine>[];

        final logIds = [
          for (final row in rows) row.readTable(_db.routineLog).id,
        ];
        final routineIds = {
          for (final row in rows) row.readTable(_db.routine).id,
        };

        final checked = <int, Set<int>>{};
        final checks = await (_db.select(_db.routineLogSubtask)
              ..where((c) => c.routineLogId.isIn(logIds)))
            .get();
        for (final check in checks) {
          if (check.completed == 1) {
            checked.putIfAbsent(check.routineLogId, () => {}).add(
                  check.subtaskId,
                );
          }
        }

        final subtasks = <int, List<SubtaskData>>{};
        final all = await (_db.select(_db.subtask)
              ..where((s) => s.routineId.isIn(routineIds))
              ..orderBy([(s) => OrderingTerm(expression: s.position)]))
            .get();
        for (final subtask in all) {
          subtasks.putIfAbsent(subtask.routineId, () => []).add(subtask);
        }

        return [
          for (final row in rows)
            () {
              final log = row.readTable(_db.routineLog);
              final routine = row.readTable(_db.routine);
              return TodayRoutine(routine, log, [
                for (final s in subtasks[routine.id] ?? const <SubtaskData>[])
                  SubtaskState(
                    s,
                    completed: checked[log.id]?.contains(s.id) ?? false,
                  ),
              ]);
            }(),
        ];
      });
}
