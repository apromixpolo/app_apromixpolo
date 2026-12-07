import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/progress_repository.dart';
import 'database_provider.dart';
import 'routine_providers.dart';

final progressRepositoryProvider = Provider(
  (ref) => ProgressRepository(ref.watch(databaseProvider)),
);

/// Waits for today's logs to be prepared, so a missed day is not counted
/// as open.
final progressProvider = StreamProvider<ProgressData>((ref) async* {
  await ref.watch(todayRoutinesProvider.future);
  yield* ref.watch(progressRepositoryProvider).watch(DateTime.now());
});
