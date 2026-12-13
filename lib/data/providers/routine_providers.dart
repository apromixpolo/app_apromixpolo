import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/routines/controller/routine_providers.dart';
import '../database/app_database.dart';
import '../repositories/routine_repository.dart';
import 'database_provider.dart';

final routineRepositoryProvider = Provider(
  (ref) => RoutineRepository(
    ref.watch(databaseProvider),
    syncDay: ref.watch(routineLogServiceProvider).syncDay,
  ),
);

final activeRoutinesProvider = StreamProvider<List<RoutineData>>(
  (ref) => ref.watch(routineRepositoryProvider).watchActiveRoutines(),
);

/// Apps paused for a routine (null: free session).
final blockedAppsProvider =
    StreamProvider.family<List<BlockedApp>, int?>((ref, routineId) {
  return ref.watch(routineRepositoryProvider).watchBlockedApps(routineId);
});
