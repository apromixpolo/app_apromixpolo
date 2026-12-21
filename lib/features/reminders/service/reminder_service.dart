import '../../../core/platform/notification_gateway.dart';
import '../entity/reminder_routine.dart';
import 'reminder_rules.dart';

/// Keeps the scheduled reminders in line with the routines.
class ReminderService {
  ReminderService(this._gateway, {DateTime Function()? clock})
      : _now = clock ?? DateTime.now;

  final NotificationGateway _gateway;
  final DateTime Function() _now;

  /// Schedules the reminders again. With [enabled] false it only cancels
  /// the ones scheduled before.
  Future<void> sync({
    required bool enabled,
    required List<ReminderRoutine> routines,
    required Set<int> completedToday,
  }) =>
      _gateway.replaceAll(
        enabled
            ? planReminders(routines, _now(), completedToday: completedToday)
            : const [],
      );
}
