import 'package:drift/drift.dart';

import '../../domain/routine_rules.dart';
import '../../domain/blocking_rules.dart';
import '../database/app_database.dart';
import '../database/app_database_extensions.dart';

class SubtaskDraft {
  const SubtaskDraft({this.id, required this.name});

  /// Null for a new subtask.
  final int? id;
  final String name;
}

/// An app linked to a routine: 'helps', 'distracts' or 'exception'.
///
/// Blacklisted apps distract in every routine without being stored; only
/// their exceptions are.
class BlockedApp {
  const BlockedApp(this.packageName, this.name);

  final String packageName;
  final String name;
}

class AppLinkDraft {
  const AppLinkDraft({
    required this.packageName,
    required this.name,
    required this.classification,
  });

  final String packageName;
  final String name;
  final String classification;
}

class RoutineDraft {
  const RoutineDraft({
    this.id,
    required this.name,
    this.reason,
    required this.priority,
    required this.weekdays,
    this.time,
    this.minimumVersion,
    this.autoStart = false,
    this.subtasks = const [],
    this.apps = const [],
  });

  final int? id;
  final String name;
  final String? reason;
  final int priority;
  final Set<int> weekdays;
  final String? time;
  final String? minimumVersion;
  final bool autoStart;
  final List<SubtaskDraft> subtasks;
  final List<AppLinkDraft> apps;
}

class SubtaskState {
  const SubtaskState(this.subtask, {required this.completed});

  final SubtaskData subtask;
  final bool completed;
}

class TodayRoutine {
  const TodayRoutine(this.routine, this.log, this.subtasks);

  final RoutineData routine;
  final RoutineLogData log;
  final List<SubtaskState> subtasks;

  RoutineStatus get status => RoutineStatus.parse(log.status);
  int get completedSubtasks => subtasks.where((s) => s.completed).length;
  BoardColumn get column => boardColumn(status, completedSubtasks);
}

class RoutineRepository {
  RoutineRepository(this._db);

  final AppDatabase _db;

  Stream<T> _watch<T>(Future<T> Function() load) => _db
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
      .asyncMap((_) => load());

  Stream<List<RoutineData>> watchActiveRoutines() => _watch(
        () => (_db.select(_db.routine)
              ..where((r) => r.isActive.equals(1))
              ..orderBy([(r) => OrderingTerm(expression: r.name)]))
            .get(),
      );

  Future<RoutineData> getRoutine(int id) =>
      (_db.select(_db.routine)..where((r) => r.id.equals(id))).getSingle();

  Future<List<SubtaskData>> getSubtasks(int routineId) =>
      (_db.select(_db.subtask)
            ..where((s) => s.routineId.equals(routineId))
            ..orderBy([(s) => OrderingTerm(expression: s.position)]))
          .get();

  Future<List<({AppData app, String classification})>> getAppLinks(
    int routineId,
  ) async {
    final links = await (_db.select(_db.routineApp)
          ..where((l) => l.routineId.equals(routineId)))
        .get();
    final result = <({AppData app, String classification})>[];
    for (final link in links) {
      final app = await (_db.select(_db.app)
            ..where((a) => a.id.equals(link.appId)))
          .getSingle();
      result.add((app: app, classification: link.classification));
    }
    return result;
  }

  /// Apps paused during a focus session. A null routine is a free session.
  Future<List<BlockedApp>> blockedApps(int? routineId) async {
    final blacklist = await blacklistedApps();
    final links = routineId == null
        ? const <({AppData app, String classification})>[]
        : await getAppLinks(routineId);
    final names = {
      for (final a in blacklist) a.packageName: a.name,
      for (final l in links) l.app.packageName: l.app.name,
    };
    final packages = blockedPackages(
      blacklist: blacklist.map((a) => a.packageName),
      links: {for (final l in links) l.app.packageName: l.classification},
    );
    return [for (final p in packages) BlockedApp(p, names[p]!)]
      ..sort((a, b) => a.name.compareTo(b.name));
  }

  Stream<List<BlockedApp>> watchBlockedApps(int? routineId) => _db
      .customSelect('SELECT 1', readsFrom: {_db.app, _db.routineApp})
      .watch()
      .asyncMap((_) => blockedApps(routineId));

  Future<List<AppData>> blacklistedApps() =>
      (_db.select(_db.app)
            ..where((a) => a.isBlacklisted.equals(1))
            ..orderBy([(a) => OrderingTerm(expression: a.name)]))
          .get();

  /// Creates or updates a routine and then refreshes today's logs.
  Future<int> save(RoutineDraft draft, DateTime now) {
    return _db.transaction(() async {
      final values = RoutineCompanion(
        name: Value(draft.name),
        reason: Value(draft.reason),
        priority: Value(draft.priority),
        weekdays: Value(formatWeekdays(draft.weekdays)),
        time: Value(draft.time),
        minimumVersion: Value(draft.minimumVersion),
        autoStart: Value(draft.autoStart ? 1 : 0),
      );

      var id = draft.id;
      if (id == null) {
        id = await _db.into(_db.routine).insert(values);
      } else {
        await (_db.update(_db.routine)..where((r) => r.id.equals(draft.id!)))
            .write(values);
      }

      final keptIds = draft.subtasks.map((s) => s.id).whereType<int>().toList();
      await (_db.delete(_db.subtask)
            ..where(
              (s) => s.routineId.equals(id!) & s.id.isNotIn(keptIds),
            ))
          .go();
      for (final (position, item) in draft.subtasks.indexed) {
        if (item.id == null) {
          await _db.into(_db.subtask).insert(
                SubtaskCompanion.insert(
                  routineId: id,
                  name: item.name,
                  position: position,
                ),
              );
        } else {
          await (_db.update(_db.subtask)..where((s) => s.id.equals(item.id!)))
              .write(
            SubtaskCompanion(
              name: Value(item.name),
              position: Value(position),
            ),
          );
        }
      }

      await (_db.delete(_db.routineApp)
            ..where((l) => l.routineId.equals(id!)))
          .go();
      for (final link in draft.apps) {
        final appId = await _db.ensureApp(link.packageName, link.name);
        await _db.into(_db.routineApp).insert(
              RoutineAppCompanion.insert(
                routineId: id,
                appId: appId,
                classification: link.classification,
              ),
              mode: InsertMode.insertOrReplace,
            );
      }

      await syncDay(now);
      return id;
    });
  }

  /// Routines are never deleted, so their history is kept.
  Future<void> deactivate(int id, DateTime now) async {
    await (_db.update(_db.routine)..where((r) => r.id.equals(id)))
        .write(const RoutineCompanion(isActive: Value(0)));
    await syncDay(now);
  }

  /// Closes past days and prepares the logs for today.
  ///
  /// Days when the app was not opened still need to be filled in when the
  /// streak is built.
  Future<void> syncDay(DateTime now) {
    final today = dateKey(now);
    return _db.transaction(() async {
      await (_db.update(_db.routineLog)
            ..where(
              (l) =>
                  l.status.equals(RoutineStatus.pending.name) &
                  l.date.isSmallerThanValue(today),
            ))
          .write(
        RoutineLogCompanion(status: Value(RoutineStatus.missed.name)),
      );

      final routines = await _db.select(_db.routine).get();
      for (final routine in routines) {
        final scheduled = routine.isActive == 1 &&
            parseWeekdays(routine.weekdays).contains(now.weekday);
        var log = await (_db.select(_db.routineLog)
              ..where(
                (l) => l.routineId.equals(routine.id) & l.date.equals(today),
              ))
            .getSingleOrNull();

        // A log already created today stays, even if the routine was edited
        // or deleted: those changes apply from tomorrow.
        if (!scheduled && log == null) continue;

        log ??= await _db.into(_db.routineLog).insertReturning(
              RoutineLogCompanion.insert(routineId: routine.id, date: today),
            );
        for (final subtask in await getSubtasks(routine.id)) {
          await _db.into(_db.routineLogSubtask).insert(
                RoutineLogSubtaskCompanion.insert(
                  routineLogId: log.id,
                  subtaskId: subtask.id,
                ),
                mode: InsertMode.insertOrIgnore,
              );
        }
      }
    });
  }

  Stream<List<TodayRoutine>> watchDay(DateTime day) =>
      _watch(() => getDay(day));

  Future<List<TodayRoutine>> getDay(DateTime day) async {
    final logs = await (_db.select(_db.routineLog)
          ..where((l) => l.date.equals(dateKey(day))))
        .get();
    final result = <TodayRoutine>[];
    for (final log in logs) {
      final checks = await (_db.select(_db.routineLogSubtask)
            ..where((c) => c.routineLogId.equals(log.id)))
          .get();
      final done = {
        for (final c in checks)
          if (c.completed == 1) c.subtaskId,
      };
      result.add(
        TodayRoutine(await getRoutine(log.routineId), log, [
          for (final s in await getSubtasks(log.routineId))
            SubtaskState(s, completed: done.contains(s.id)),
        ]),
      );
    }
    // Routines without time go last.
    result.sort(
      (a, b) => (a.routine.time ?? '99').compareTo(b.routine.time ?? '99'),
    );
    return result;
  }

  Future<void> setSubtask(
    TodayRoutine item,
    int subtaskId, {
    required bool completed,
  }) {
    return _db.transaction(() async {
      await (_db.update(_db.routineLogSubtask)
            ..where(
              (c) =>
                  c.routineLogId.equals(item.log.id) &
                  c.subtaskId.equals(subtaskId),
            ))
          .write(
        RoutineLogSubtaskCompanion(completed: Value(completed ? 1 : 0)),
      );

      final checks = await (_db.select(_db.routineLogSubtask)
            ..where((c) => c.routineLogId.equals(item.log.id)))
          .get();
      final current = await (_db.select(_db.routineLog)
            ..where((l) => l.id.equals(item.log.id)))
          .getSingle();
      await setStatus(
        item.log.id,
        statusFromSubtasks(
          RoutineStatus.parse(current.status),
          completed: checks.where((c) => c.completed == 1).length,
          total: checks.length,
        ),
      );
    });
  }

  Future<void> setStatus(int logId, RoutineStatus status) =>
      (_db.update(_db.routineLog)..where((l) => l.id.equals(logId)))
          .write(RoutineLogCompanion(status: Value(status.name)));

  Future<void> setNote(int logId, String note) =>
      (_db.update(_db.routineLog)..where((l) => l.id.equals(logId))).write(
        RoutineLogCompanion(
          note: Value(note.trim().isEmpty ? null : note),
        ),
      );

  Future<void> setEmotion(int logId, String? emotion) =>
      (_db.update(_db.routineLog)..where((l) => l.id.equals(logId)))
          .write(RoutineLogCompanion(emotion: Value(emotion)));
}
