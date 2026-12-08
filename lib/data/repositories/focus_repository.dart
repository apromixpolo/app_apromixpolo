import 'package:drift/drift.dart';

import '../../domain/focus_rules.dart';
import '../../domain/routine_rules.dart';
import '../database/app_database.dart';

class FocusRecord {
  const FocusRecord(this.session, this.routineName);

  final FocusSessionData session;

  /// Null for a free session.
  final String? routineName;

  FocusStatus get status => FocusStatus.parse(session.status);
}

class FocusRepository {
  FocusRepository(this._db);

  final AppDatabase _db;

  Future<int> start({
    required int? routineId,
    required int plannedMinutes,
    required DateTime now,
  }) =>
      _db.into(_db.focusSession).insert(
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
      (_db.update(_db.focusSession)..where((s) => s.id.equals(id))).write(
        FocusSessionCompanion(
          status: Value(status.value),
          actualMinutes: Value(actualMinutes),
          endedAt: Value(dateTimeKey(now)),
        ),
      );

  /// Sessions left open because the app was closed are saved as interrupted.
  Future<void> closeStale(DateTime now) =>
      (_db.update(_db.focusSession)
            ..where((s) => s.status.equals(FocusStatus.inProgress.value)))
          .write(
        FocusSessionCompanion(
          status: Value(FocusStatus.interrupted.value),
          actualMinutes: const Value(0),
          endedAt: Value(dateTimeKey(now)),
        ),
      );

  Stream<List<FocusRecord>> watchDay(DateTime day) => _db
      .customSelect(
        'SELECT 1',
        readsFrom: {_db.focusSession, _db.routine},
      )
      .watch()
      .asyncMap((_) => getDay(day));

  /// Finished sessions from [start] onwards, newest first.
  Future<List<FocusRecord>> getFrom(DateTime start) async {
    final sessions = await (_db.select(_db.focusSession)
          ..where(
            (s) =>
                s.startedAt.isBiggerOrEqualValue(dateKey(start)) &
                s.status.equals(FocusStatus.inProgress.value).not(),
          )
          ..orderBy([(s) => OrderingTerm.desc(s.startedAt)]))
        .get();
    return [for (final s in sessions) await _record(s)];
  }

  Future<FocusRecord> _record(FocusSessionData session) async {
    String? name;
    if (session.routineId != null) {
      name = (await (_db.select(_db.routine)
                ..where((r) => r.id.equals(session.routineId!)))
              .getSingle())
          .name;
    }
    return FocusRecord(session, name);
  }

  Future<List<FocusRecord>> getDay(DateTime day) async {
    final sessions = await (_db.select(_db.focusSession)
          ..where(
            (s) =>
                s.startedAt.like('${dateKey(day)}%') &
                s.status.equals(FocusStatus.inProgress.value).not(),
          )
          ..orderBy([(s) => OrderingTerm.desc(s.startedAt)]))
        .get();
    return [for (final s in sessions) await _record(s)];
  }
}
