import '../../../shared/routine_status.dart';
import '../entity/today_routine.dart';
import '../service/routine_log_service.dart';

/// What the user can do with a routine of today. The screens call these
/// instead of the service.
class RoutineActions {
  RoutineActions(this._service);

  final RoutineLogService _service;

  Future<void> complete(TodayRoutine item) =>
      _service.setStatus(item.log.id, RoutineStatus.done);

  Future<void> completeMinimum(TodayRoutine item) =>
      _service.setStatus(item.log.id, RoutineStatus.minimum);

  Future<void> undo(TodayRoutine item) =>
      _service.setStatus(item.log.id, RoutineStatus.pending);

  Future<void> setSubtask(
    TodayRoutine item,
    int subtaskId, {
    required bool completed,
  }) =>
      _service.setSubtask(item, subtaskId, completed: completed);

  Future<void> setEmotion(TodayRoutine item, String? emotion) =>
      _service.setEmotion(item.log.id, emotion);

  Future<void> setNote(TodayRoutine item, String note) =>
      _service.setNote(item.log.id, note);
}
