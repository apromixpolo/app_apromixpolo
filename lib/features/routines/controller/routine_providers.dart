import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/providers/database_provider.dart';
import '../control/routine_dao.dart';
import '../control/routine_log_dao.dart';
import '../control/subtask_dao.dart';
import '../entity/today_routine.dart';
import '../service/routine_log_service.dart';
import 'routine_actions.dart';

final routineDaoProvider = Provider(
  (ref) => RoutineDao(ref.watch(databaseProvider)),
);

final subtaskDaoProvider = Provider(
  (ref) => SubtaskDao(ref.watch(databaseProvider)),
);

final routineLogDaoProvider = Provider(
  (ref) => RoutineLogDao(ref.watch(databaseProvider)),
);

final routineLogServiceProvider = Provider(
  (ref) => RoutineLogService(
    logs: ref.watch(routineLogDaoProvider),
    routines: ref.watch(routineDaoProvider),
    subtasks: ref.watch(subtaskDaoProvider),
  ),
);

final routineActionsProvider = Provider(
  (ref) => RoutineActions(ref.watch(routineLogServiceProvider)),
);

/// Routines of today. Invalidate it when the app resumes, in case the date
/// changed.
final todayRoutinesProvider = StreamProvider<List<TodayRoutine>>((ref) async* {
  final service = ref.watch(routineLogServiceProvider);
  final now = DateTime.now();
  await service.syncDay(now);
  yield* service.watchDay(now);
});

/// A routine of today by id, or null if it is not scheduled today.
final todayRoutineProvider = Provider.family<TodayRoutine?, int>((ref, id) {
  return ref
      .watch(todayRoutinesProvider)
      .value
      ?.where((item) => item.routine.id == id)
      .firstOrNull;
});
