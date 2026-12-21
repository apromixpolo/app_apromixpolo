import 'package:drift/drift.dart';

import '../../../core/data/base_dao.dart';
import '../../../data/database/app_database.dart';
import '../service/settlement_rules.dart';

/// Reads the closed days that were not settled yet and writes their `day`
/// row and, when needed, their recovery challenge.
class SettlementDao {
  SettlementDao(this._db);

  final AppDatabase _db;

  Future<T> inTransaction<T>(Future<T> Function() action) =>
      guardDb('settlementTransaction', () => _db.transaction(action));

  /// Logs of days before [todayKey] that have no `day` row, by date.
  Future<Map<String, List<ClosedLog>>> findUnsettled(String todayKey) =>
      guardDb('findUnsettled', () async {
        // A row `in_progress` only holds the gift hour of a day that was
        // still open; the day itself is not settled.
        final settled = {
          for (final d in await (_db.select(_db.day)
                    ..where((d) => d.status.equals('in_progress').not()))
                  .get())
            ?d.date,
        };
        final rows = await (_db.select(_db.routineLog).join([
          innerJoin(
            _db.routine,
            _db.routine.id.equalsExp(_db.routineLog.routineId),
          ),
        ])
              ..where(_db.routineLog.date.isSmallerThanValue(todayKey)))
            .get();
        final byDate = <String, List<ClosedLog>>{};
        for (final row in rows) {
          final log = row.readTable(_db.routineLog);
          if (settled.contains(log.date)) continue;
          byDate.putIfAbsent(log.date, () => []).add((
            logId: log.id,
            status: log.status,
            priority: row.readTable(_db.routine).priority,
          ));
        }
        return byDate;
      });

  /// Saves the status of a settled day. If the day has a row already (for
  /// example with the gift hour), only its status changes.
  Future<void> insertDay(String date, String status) => guardDb(
        'insertDay',
        () async {
          final updated = await (_db.update(_db.day)
                ..where((d) => d.date.equals(date)))
              .write(DayCompanion(status: Value(status)));
          if (updated == 0) {
            await _db.into(_db.day).insert(
                  DayCompanion.insert(date: Value(date), status: Value(status)),
                );
          }
        },
      );

  /// Gives the challenge of [level] for the missed routine [logId].
  Future<void> insertRecovery({
    required String date,
    required int logId,
    required int level,
    required DateTime dueAt,
  }) =>
      guardDb('insertRecovery', () async {
        final challenge = await (_db.select(_db.challenge)
              ..where((c) => c.level.equals(level))
              ..limit(1))
            .getSingle();
        String two(int n) => n.toString().padLeft(2, '0');
        final due = '${dueAt.year}-${two(dueAt.month)}-${two(dueAt.day)} '
            '${two(dueAt.hour)}:${two(dueAt.minute)}:00';
        await _db.into(_db.challengeAssignment).insert(
              ChallengeAssignmentCompanion.insert(
                challengeId: challenge.id,
                type: 'recover_streak',
                dayDate: Value(date),
                routineLogId: Value(logId),
                dueAt: Value(due),
              ),
            );
      });
}
