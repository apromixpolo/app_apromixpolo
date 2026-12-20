import 'package:drift/drift.dart';

import '../../../core/data/base_dao.dart';
import '../../../data/database/app_database.dart';
import '../entity/recovery_challenge.dart';

/// Reads and completes the pending streak-recovery challenge. It uses
/// `challenge_assignment`, `challenge`, `routine_log`, `routine` and `day`.
class RecoveryDao {
  RecoveryDao(this._db);

  final AppDatabase _db;

  JoinedSelectStatement<HasResultSet, dynamic> _pendingQuery() {
    final a = _db.challengeAssignment;
    return _db.select(a).join([
      innerJoin(_db.challenge, _db.challenge.id.equalsExp(a.challengeId)),
      innerJoin(_db.routineLog, _db.routineLog.id.equalsExp(a.routineLogId)),
      innerJoin(
        _db.routine,
        _db.routine.id.equalsExp(_db.routineLog.routineId),
      ),
    ])
      ..where(a.type.equals('recover_streak') & a.status.equals('pending'))
      ..orderBy([OrderingTerm.asc(a.dueAt)])
      ..limit(1);
  }

  Future<RecoveryChallenge?> _map(List<TypedResult> rows) async {
    if (rows.isEmpty) return null;
    final row = rows.first;
    final assignment = row.readTable(_db.challengeAssignment);
    final challenge = row.readTable(_db.challenge);
    final routine = row.readTable(_db.routine);
    final missed = await (_db.select(_db.routineLog)
          ..where(
            (l) =>
                l.date.equals(assignment.dayDate ?? '') &
                l.status.equals('missed'),
          ))
        .get();
    return RecoveryChallenge(
      missedCount: missed.isEmpty ? 1 : missed.length,
      assignmentId: assignment.id,
      routineName: routine.name,
      priority: routine.priority,
      title: challenge.title,
      instruction: challenge.instruction,
      dueAt: DateTime.parse(assignment.dueAt!),
      reflection: assignment.reflection,
    );
  }

  /// The oldest pending challenge, or null. Emits when it changes.
  Stream<RecoveryChallenge?> watchPending() =>
      _pendingQuery().watch().asyncMap(_map);

  Future<RecoveryChallenge?> findPending() async =>
      _map(await _pendingQuery().get());

  /// Pending challenges whose deadline is before [now].
  Future<List<int>> findOverdueIds(DateTime now) => guardDb(
        'findOverdueIds',
        () async {
          final a = _db.challengeAssignment;
          final rows = await (_db.select(a)
                ..where((t) => t.status.equals('pending')))
              .get();
          return [
            for (final row in rows)
              if (row.dueAt != null && now.isAfter(DateTime.parse(row.dueAt!)))
                row.id,
          ];
        },
      );

  /// Marks the challenge as completed with the reflection and the day as
  /// recovered, in one step.
  Future<void> complete(int assignmentId, String reflection, DateTime now) =>
      guardDb(
        'completeRecovery',
        () => _db.transaction(() async {
          final a = _db.challengeAssignment;
          final row = await (_db.select(a)
                ..where((t) => t.id.equals(assignmentId)))
              .getSingle();
          await (_db.update(a)..where((t) => t.id.equals(assignmentId))).write(
            ChallengeAssignmentCompanion(
              reflection: Value(reflection),
              completedAt: Value(now.toIso8601String()),
              status: const Value('completed'),
            ),
          );
          if (row.dayDate != null) {
            await (_db.update(_db.day)
                  ..where((d) => d.date.equals(row.dayDate!)))
                .write(const DayCompanion(status: Value('recovered')));
          }
        }),
      );

  /// The deadline passed: the challenge expires and the day is lost.
  Future<void> expire(int assignmentId) => guardDb(
        'expireRecovery',
        () => _db.transaction(() async {
          final a = _db.challengeAssignment;
          final row = await (_db.select(a)
                ..where((t) => t.id.equals(assignmentId)))
              .getSingle();
          await (_db.update(a)..where((t) => t.id.equals(assignmentId)))
              .write(const ChallengeAssignmentCompanion(
            status: Value('expired'),
          ));
          if (row.dayDate != null) {
            await (_db.update(_db.day)
                  ..where((d) => d.date.equals(row.dayDate!)))
                .write(const DayCompanion(status: Value('lost')));
          }
        }),
      );
}
