import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/platform/platform_providers.dart';
import '../../../data/providers/database_provider.dart';
import '../../../data/providers/routine_providers.dart';
import '../../../shared/routine_status.dart';
import '../../routines/controller/routine_providers.dart';
import '../control/focus_blocker.dart';
import '../control/focus_session_dao.dart';
import '../entity/focus_models.dart';
import '../entity/focus_record.dart';
import '../service/focus_service.dart';

final focusDaoProvider = Provider(
  (ref) => FocusSessionDao(ref.watch(databaseProvider)),
);

final focusBlockerProvider = Provider(
  (ref) => FocusBlocker(ref.watch(usageServiceProvider)),
);

/// The only place where the focus module is connected to routines: the
/// service receives these functions instead of importing the other module.
final focusServiceProvider = Provider((ref) {
  final routines = ref.watch(routineRepositoryProvider);
  final logs = ref.watch(routineLogServiceProvider);
  return FocusService(
    dao: ref.watch(focusDaoProvider),
    blocker: ref.watch(focusBlockerProvider),
    blockedApps: (routineId) async => [
      for (final app in await routines.blockedApps(routineId))
        (packageName: app.packageName, name: app.name),
    ],
    routineName: (id) async => (await routines.getRoutine(id)).name,
    todayRoutineName: (id) async => ref
        .read(todayRoutinesProvider)
        .value
        ?.where((item) => item.routine.id == id)
        .firstOrNull
        ?.routine
        .name,
    completeRoutine: (id) async {
      final item = ref
          .read(todayRoutinesProvider)
          .value
          ?.where((item) => item.routine.id == id)
          .firstOrNull;
      if (item != null) {
        await logs.setStatus(item.log.id, RoutineStatus.done);
      }
    },
  );
});

/// Closes sessions left open by a previous run, then lists today's.
final todayFocusProvider = StreamProvider<List<FocusRecord>>((ref) async* {
  final service = ref.watch(focusServiceProvider);
  final now = DateTime.now();
  await service.closeStale(now);
  yield* service.watchDay(now);
});

final focusSummaryProvider = Provider<FocusDaySummary>((ref) {
  return ref
      .watch(focusServiceProvider)
      .summarize(ref.watch(todayFocusProvider).value ?? const []);
});

/// Routines of today that are not completed yet, to choose what to focus on.
final focusRoutinesProvider = Provider<List<FocusRoutine>>((ref) {
  return [
    for (final item in ref.watch(todayRoutinesProvider).value ?? const [])
      if (!item.status.isCompleted)
        (id: item.routine.id, name: item.routine.name),
  ];
});

/// Apps that would be paused for a routine (null: free session).
final focusBlockedAppsProvider =
    Provider.family<List<BlockableApp>, int?>((ref, routineId) {
  return [
    for (final app in ref.watch(blockedAppsProvider(routineId)).value ?? const [])
      (packageName: app.packageName, name: app.name),
  ];
});
