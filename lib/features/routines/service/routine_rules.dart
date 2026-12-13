/// Business rules for routines. See docs/reglas-de-negocio.md.
library;

import '../../../shared/routine_status.dart';
import '../entity/today_routine.dart';

/// Weekdays are stored as '1,3,5' where 1 is Monday.
Set<int> parseWeekdays(String value) =>
    value.split(',').map(int.tryParse).whereType<int>().toSet();

String formatWeekdays(Set<int> days) => (days.toList()..sort()).join(',');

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

/// The next pending routine by time, or the first overdue one. [nowTime] is
/// 'HH:MM'. Routines without time go last.
TodayRoutine? nextRoutine(List<TodayRoutine> items, String nowTime) {
  final pending = items.where((i) => !i.status.isCompleted).toList();
  if (pending.isEmpty) return null;
  return pending.firstWhere(
    (i) => (i.routine.time ?? '99').compareTo(nowTime) >= 0,
    orElse: () => pending.first,
  );
}
