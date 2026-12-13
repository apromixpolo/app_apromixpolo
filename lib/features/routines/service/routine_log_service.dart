import '../../../shared/date_keys.dart';
import '../../../shared/routine_status.dart';
import '../control/routine_dao.dart';
import '../control/routine_log_dao.dart';
import '../control/subtask_dao.dart';
import '../entity/today_routine.dart';
import 'routine_rules.dart';

/// Daily side of routines: preparing each day's logs and changing their
/// status, subtasks, emotion and note.
class RoutineLogService {
  RoutineLogService({
    required this._logs,
    required this._routines,
    required this._subtasks,
  });

  final RoutineLogDao _logs;
  final RoutineDao _routines;
  final SubtaskDao _subtasks;

  /// Closes past days and prepares the logs for today.
  ///
  /// Days when the app was not opened still need to be filled in when the
  /// streak is built.
  Future<void> syncDay(DateTime now) {
    final today = dateKey(now);
    return _logs.inTransaction(() async {
      await _logs.closePending(today);

      final routines = await _routines.findAll();
      final subtaskIds = <int, List<int>>{};
      for (final subtask in await _subtasks.findAll()) {
        subtaskIds.putIfAbsent(subtask.routineId, () => []).add(subtask.id);
      }
      final logs = await _logs.findByDate(today);

      for (final routine in routines) {
        final scheduled = routine.isActive == 1 &&
            parseWeekdays(routine.weekdays).contains(now.weekday);
        var log = logs[routine.id];

        // A log already created today stays, even if the routine was edited
        // or deleted: those changes apply from tomorrow.
        if (!scheduled && log == null) continue;

        log ??= await _logs.create(routine.id, today);
        await _logs.ensureChecks(log.id, subtaskIds[routine.id] ?? const []);
      }
    });
  }

  Stream<List<TodayRoutine>> watchDay(DateTime day) =>
      _logs.changes().asyncMap((_) => getDay(day));

  /// Routines of [day], by time. Routines without time go last.
  Future<List<TodayRoutine>> getDay(DateTime day) async {
    final result = await _logs.findDay(dateKey(day));
    result.sort(
      (a, b) => (a.routine.time ?? '99').compareTo(b.routine.time ?? '99'),
    );
    return result;
  }

  /// Checks or unchecks a subtask. With every subtask checked the routine
  /// is completed.
  Future<void> setSubtask(
    TodayRoutine item,
    int subtaskId, {
    required bool completed,
  }) {
    return _logs.inTransaction(() async {
      await _logs.setCompleted(item.log.id, subtaskId, completed);
      final counts = await _logs.countChecks(item.log.id);
      final current = await _logs.findById(item.log.id);
      await _logs.setStatus(
        item.log.id,
        statusFromSubtasks(
          RoutineStatus.parse(current!.status),
          completed: counts.completed,
          total: counts.total,
        ),
      );
    });
  }

  Future<void> setStatus(int logId, RoutineStatus status) =>
      _logs.setStatus(logId, status);

  Future<void> setNote(int logId, String note) =>
      _logs.setNote(logId, note.trim().isEmpty ? null : note);

  Future<void> setEmotion(int logId, String? emotion) =>
      _logs.setEmotion(logId, emotion);
}
