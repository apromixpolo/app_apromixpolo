import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/providers/database_provider.dart';
import '../../../shared/routine_status.dart';
import '../../routines/controller/routine_providers.dart';
import '../control/gift_hour_dao.dart';
import '../entity/gift_hour_state.dart';
import '../service/gift_hour_service.dart';

final giftHourServiceProvider = Provider(
  (ref) => GiftHourService(GiftHourDao(ref.watch(databaseProvider))),
);

final _giftHourStartedAtProvider = StreamProvider<DateTime?>(
  (ref) => ref.watch(giftHourServiceProvider).watchStartedAt(),
);

/// Whether today has routines and all of them are completed. This is the
/// only place where the gift hour reads from the routines.
final _giftEligibilityProvider =
    Provider<({bool hasRoutines, bool allCompleted})>((ref) {
  final items = ref.watch(todayRoutinesProvider).value ?? const [];
  return (
    hasRoutines: items.isNotEmpty,
    allCompleted: items.isNotEmpty &&
        items.every((i) => i.status.isCompleted),
  );
});

/// Ticks every second, but only while somebody listens and the hour runs.
final _giftHourClockProvider = StreamProvider.autoDispose<DateTime>(
  (ref) => Stream.periodic(const Duration(seconds: 1), (_) => DateTime.now()),
);

/// The gift hour of today. While it is active it updates every second.
final giftHourProvider = Provider<GiftHourState>((ref) {
  final service = ref.watch(giftHourServiceProvider);
  final startedAt = ref.watch(_giftHourStartedAtProvider).value;
  final eligibility = ref.watch(_giftEligibilityProvider);
  final now = startedAt == null
      ? DateTime.now()
      : ref.watch(_giftHourClockProvider).value ?? DateTime.now();
  return service.stateAt(
    now,
    startedAt: startedAt,
    hasRoutines: eligibility.hasRoutines,
    allCompleted: eligibility.allCompleted,
  );
});

/// True while the gift hour runs: no warnings and the time does not count
/// for the daily limit.
final giftHourActiveProvider = Provider<bool>(
  (ref) => ref.watch(giftHourProvider).isActive,
);

/// Activates the hour if the gift is ready. Returns false if it was not.
final activateGiftHourProvider = Provider((ref) {
  return () {
    final eligibility = ref.read(_giftEligibilityProvider);
    return ref.read(giftHourServiceProvider).activate(
          hasRoutines: eligibility.hasRoutines,
          allCompleted: eligibility.allCompleted,
        );
  };
});
