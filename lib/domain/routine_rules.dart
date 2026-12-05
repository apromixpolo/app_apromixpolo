/// Business rules for routines. See docs/reglas-de-negocio.md.
library;

enum RoutineStatus {
  pending,
  done,
  minimum,
  missed;

  static RoutineStatus parse(String value) => values.byName(value);

  bool get isCompleted => this == done || this == minimum;
}

enum BoardColumn { todo, inProgress, done }

/// Date as stored in the database: YYYY-MM-DD.
String dateKey(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';

/// Weekdays are stored as '1,3,5' where 1 is Monday.
Set<int> parseWeekdays(String value) =>
    value.split(',').map(int.tryParse).whereType<int>().toSet();

String formatWeekdays(Set<int> days) => (days.toList()..sort()).join(',');

BoardColumn boardColumn(RoutineStatus status, int completedSubtasks) {
  if (status.isCompleted) return BoardColumn.done;
  return completedSubtasks > 0 ? BoardColumn.inProgress : BoardColumn.todo;
}

/// Status after checking or unchecking a subtask.
RoutineStatus statusFromSubtasks(
  RoutineStatus current, {
  required int completed,
  required int total,
}) {
  if (total > 0 && completed == total) return RoutineStatus.done;
  // The minimum version stays valid without any subtask.
  if (current == RoutineStatus.minimum) return RoutineStatus.minimum;
  return RoutineStatus.pending;
}
