import '../../../data/database/app_database.dart';
import '../../../shared/routine_status.dart';
import 'board_column.dart';

class SubtaskState {
  const SubtaskState(this.subtask, {required this.completed});

  final SubtaskData subtask;
  final bool completed;
}

/// A routine scheduled for a day, with its log and subtasks.
class TodayRoutine {
  const TodayRoutine(this.routine, this.log, this.subtasks);

  final RoutineData routine;
  final RoutineLogData log;
  final List<SubtaskState> subtasks;

  RoutineStatus get status => RoutineStatus.parse(log.status);
  int get completedSubtasks => subtasks.where((s) => s.completed).length;
  BoardColumn get column => boardColumn(status, completedSubtasks);
}
