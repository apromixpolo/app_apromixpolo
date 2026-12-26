import 'package:drift/drift.dart' show Value;

import '../../../data/database/app_database.dart';
import '../control/routine_app_dao.dart';
import '../control/routine_dao.dart';
import '../control/subtask_dao.dart';
import '../entity/blocked_app.dart';
import '../entity/routine_draft.dart';
import '../entity/routine_apps.dart';
import '../entity/routine_edit_data.dart';
import 'blocking_rules.dart';
import 'routine_rules.dart';

/// Managing side of routines: creating, editing and deactivating them, and
/// the apps linked to them.
class RoutineService {
  RoutineService({
    required this._routines,
    required this._subtasks,
    required this._appLinks,
    required this._syncDay,
  });

  final RoutineDao _routines;
  final SubtaskDao _subtasks;
  final RoutineAppDao _appLinks;

  /// Refreshes the daily logs. It comes from the log service.
  final Future<void> Function(DateTime) _syncDay;

  Stream<List<RoutineData>> watchActive() => _routines.watchActive();

  Future<String> routineName(int id) async {
    final routine = await _routines.findById(id);
    if (routine == null) throw StateError('Routine $id does not exist.');
    return routine.name;
  }

  Future<RoutineEditData> loadForEdit(int id) async {
    final routine = await _routines.findById(id);
    if (routine == null) throw StateError('Routine $id does not exist.');
    return RoutineEditData(
      routine,
      await _subtasks.findByRoutine(id),
      await _appLinks.findByRoutine(id),
    );
  }

  /// Creates or updates a routine and then refreshes today's logs.
  Future<int> save(RoutineDraft draft, DateTime now) {
    return _routines.inTransaction(() async {
      final values = RoutineCompanion(
        name: Value(draft.name),
        reason: Value(draft.reason),
        priority: Value(draft.priority),
        weekdays: Value(formatWeekdays(draft.weekdays)),
        time: Value(draft.time),
        endTime: Value(draft.endTime),
        minimumVersion: Value(draft.minimumVersion),
        autoStart: Value(draft.autoStart ? 1 : 0),
      );

      final int id;
      if (draft.id == null) {
        id = await _routines.insert(values);
      } else {
        id = draft.id!;
        await _routines.update(id, values);
      }

      final keptIds = draft.subtasks.map((s) => s.id).whereType<int>().toList();
      await _subtasks.deleteExcept(id, keptIds);
      for (final (position, item) in draft.subtasks.indexed) {
        if (item.id == null) {
          await _subtasks.createFor(id, item.name, position);
        } else {
          await _subtasks.rename(item.id!, item.name, position);
        }
      }

      await _appLinks.deleteByRoutine(id);
      for (final link in draft.apps) {
        await _appLinks.link(
          id,
          packageName: link.packageName,
          name: link.name,
          classification: link.classification,
        );
      }

      await _syncDay(now);
      return id;
    });
  }

  /// Routines are never deleted, so their history is kept.
  Future<void> deactivate(int id, DateTime now) async {
    await _routines.deactivate(id);
    await _syncDay(now);
  }

  Future<List<AppData>> blacklistedApps() => _appLinks.blacklistedApps();

  /// Apps paused during a focus session. A null routine is a free session.
  Future<List<BlockedApp>> blockedApps(int? routineId) async {
    final blacklist = await _appLinks.blacklistedApps();
    final links = routineId == null
        ? const <RoutineAppLink>[]
        : await _appLinks.findByRoutine(routineId);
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

  /// Apps that help and apps that distract in a routine.
  Future<RoutineApps> appsOf(int routineId) async {
    final links = await _appLinks.findByRoutine(routineId);
    final blocked = await blockedApps(routineId);
    return RoutineApps(
      helps: [
        for (final l in links)
          if (l.classification == 'helps')
            LinkedApp(l.app.packageName, l.app.name),
      ],
      distracts: [for (final a in blocked) LinkedApp(a.packageName, a.name)],
    );
  }

  Stream<List<BlockedApp>> watchBlockedApps(int? routineId) =>
      _appLinks.changes().asyncMap((_) => blockedApps(routineId));
}
