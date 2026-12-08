import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/app_database.dart';
import '../repositories/routine_repository.dart';
import 'database_provider.dart';

final routineRepositoryProvider = Provider(
  (ref) => RoutineRepository(ref.watch(databaseProvider)),
);

/// Invalidate it when the app resumes, in case the date changed.
final todayRoutinesProvider = StreamProvider<List<TodayRoutine>>((ref) async* {
  final repository = ref.watch(routineRepositoryProvider);
  final now = DateTime.now();
  await repository.syncDay(now);
  yield* repository.watchDay(now);
});

final activeRoutinesProvider = StreamProvider<List<RoutineData>>(
  (ref) => ref.watch(routineRepositoryProvider).watchActiveRoutines(),
);

/// Apps paused for a routine (null: free session).
final blockedAppsProvider =
    StreamProvider.family<List<BlockedApp>, int?>((ref, routineId) {
  return ref.watch(routineRepositoryProvider).watchBlockedApps(routineId);
});
