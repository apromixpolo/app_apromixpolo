import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/providers/database_provider.dart';
import '../../challenges/controller/settlement_providers.dart';
import '../../focus/controller/focus_providers.dart';
import '../../focus/entity/focus_mode.dart';
import '../../routines/controller/routine_providers.dart';
import '../control/progress_dao.dart';
import '../entity/progress_data.dart';
import '../service/progress_service.dart';

final progressDaoProvider = Provider(
  (ref) => ProgressDao(ref.watch(databaseProvider)),
);

/// The only place where Progress is connected to the focus module: the
/// service receives a function instead of importing its classes.
final progressServiceProvider = Provider((ref) {
  final focus = ref.watch(focusDaoProvider);
  return ProgressService(
    dao: ref.watch(progressDaoProvider),
    focusSessionsFrom: (from) async => [
      for (final record in await focus.findFrom(from))
        (
          routineName: record.routineName,
          startedAt: DateTime.parse(record.session.startedAt),
          isBlock: record.session.plannedMinutes == FocusMode.block.minutes,
          minutes: record.session.actualMinutes ?? 0,
        ),
    ],
  );
});

/// Waits for today's logs to be prepared, so a missed day is not counted
/// as open.
final progressProvider = StreamProvider<ProgressData>((ref) async* {
  await ref.watch(todayRoutinesProvider.future);
  await ref.watch(daySettlementProvider.future);
  yield* ref.watch(progressServiceProvider).watch(DateTime.now());
});
