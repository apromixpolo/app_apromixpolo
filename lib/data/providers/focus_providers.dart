import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/focus_repository.dart';
import '../services/focus_blocker.dart';
import 'routine_providers.dart';
import 'usage_providers.dart';
import 'database_provider.dart';

final focusRepositoryProvider = Provider(
  (ref) => FocusRepository(ref.watch(databaseProvider)),
);

/// Closes sessions left open by a previous run, then lists today's.
final todayFocusProvider = StreamProvider<List<FocusRecord>>((ref) async* {
  final repository = ref.watch(focusRepositoryProvider);
  final now = DateTime.now();
  await repository.closeStale(now);
  yield* repository.watchDay(now);
});

final focusBlockerProvider = Provider(
  (ref) => FocusBlocker(
    ref.watch(routineRepositoryProvider),
    ref.watch(usageServiceProvider),
  ),
);
