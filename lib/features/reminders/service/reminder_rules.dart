/// Which reminders to schedule. See docs/reglas-de-negocio.md.
library;

import '../../../core/platform/notification_gateway.dart';
import '../entity/reminder_routine.dart';

/// Days ahead that are scheduled. The plan is made again every time the app
/// opens or the routines change.
const reminderDays = 14;

/// Reminders for the next [days] days, one per routine with a time on each
/// of its days, at that time. Only moments in the future are kept. A routine
/// already completed today ([completedToday]) is not reminded again today.
List<ScheduledNotification> planReminders(
  List<ReminderRoutine> routines,
  DateTime now, {
  Set<int> completedToday = const {},
  int days = reminderDays,
}) {
  final result = <ScheduledNotification>[];
  for (final routine in routines) {
    final parts = routine.time.split(':');
    final hour = int.tryParse(parts.first);
    final minute = parts.length > 1 ? int.tryParse(parts[1]) : null;
    if (hour == null || minute == null) continue;

    for (var offset = 0; offset < days; offset++) {
      final date = DateTime(now.year, now.month, now.day + offset);
      if (!routine.weekdays.contains(date.weekday)) continue;
      if (offset == 0 && completedToday.contains(routine.id)) continue;
      final at = DateTime(date.year, date.month, date.day, hour, minute);
      if (!at.isAfter(now)) continue;

      final minimum = routine.minimumVersion?.trim() ?? '';
      result.add(
        ScheduledNotification(
          id: routine.id * 100 + offset,
          title: routine.name,
          body: minimum.isEmpty
              ? 'Es la hora. Un paso pequeño también cuenta.'
              : 'Si hoy está pesado, basta con: $minimum.',
          at: at,
        ),
      );
    }
  }
  result.sort((a, b) => a.at.compareTo(b.at));
  return result;
}
