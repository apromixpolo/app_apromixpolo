import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/platform/platform_providers.dart';
import '../../routines/controller/routine_providers.dart';
import '../../routines/service/routine_rules.dart';
import '../../settings/controller/settings_providers.dart';
import '../entity/reminder_routine.dart';
import '../service/reminder_service.dart';

final reminderServiceProvider = Provider(
  (ref) => ReminderService(ref.watch(notificationGatewayProvider)),
);

/// Keeps the reminders up to date. The app watches it so it lives as long
/// as the app; invalidate it when the app comes back to the foreground,
/// because the plan depends on the current day.
final reminderSyncProvider = FutureProvider<void>((ref) async {
  final enabled = ref.watch(remindersOnProvider).value;
  final routines = ref.watch(activeRoutinesProvider).value;
  final today = ref.watch(todayRoutinesProvider).value;
  if (enabled == null || routines == null) return;

  await ref.read(reminderServiceProvider).sync(
        enabled: enabled,
        routines: [
          for (final routine in routines)
            if (routine.time != null)
              ReminderRoutine(
                id: routine.id,
                name: routine.name,
                time: routine.time!,
                weekdays: parseWeekdays(routine.weekdays),
                minimumVersion: routine.minimumVersion,
              ),
        ],
        completedToday: {
          for (final item in today ?? const [])
            if (item.status.isCompleted) item.routine.id,
        },
      );
});
