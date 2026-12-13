import '../../../shared/routine_status.dart';

/// Column of the Today board.
enum BoardColumn { todo, inProgress, done }

/// Column of a routine from its status and the subtasks already checked.
BoardColumn boardColumn(RoutineStatus status, int completedSubtasks) {
  if (status.isCompleted) return BoardColumn.done;
  return completedSubtasks > 0 ? BoardColumn.inProgress : BoardColumn.todo;
}
