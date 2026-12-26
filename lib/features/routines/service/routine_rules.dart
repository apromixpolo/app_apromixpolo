/// Business rules for routines. See docs/reglas-de-negocio.md.
library;

import '../../../shared/routine_status.dart';
import '../entity/today_routine.dart';

/// Weekdays are stored as '1,3,5' where 1 is Monday.
Set<int> parseWeekdays(String value) =>
    value.split(',').map(int.tryParse).whereType<int>().toSet();

/// Text of the period: '07:30 – 08:15', or just the start time.
String? periodLabel(String? time, String? endTime) {
  if (time == null) return null;
  return endTime == null ? time : '$time – $endTime';
}

/// Null if the period is valid; otherwise the message to show. Both times
/// are 'HH:MM' of the same day, so the end must be after the start.
String? periodError(String? time, String? endTime) {
  if (endTime == null) return null;
  if (time == null) return 'Elige primero la hora de inicio.';
  return endTime.compareTo(time) > 0
      ? null
      : 'La hora de fin debe ser después del inicio.';
}

/// True when [nowTime] ('HH:MM') is inside the period: from the start up to,
/// not including, the end. A routine without end has no period.
bool isInPeriod(String? time, String? endTime, String nowTime) {
  if (time == null || endTime == null) return false;
  return nowTime.compareTo(time) >= 0 && nowTime.compareTo(endTime) < 0;
}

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
