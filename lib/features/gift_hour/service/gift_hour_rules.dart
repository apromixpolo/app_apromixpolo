/// Gift hour rules. See docs/reglas-de-negocio.md.
library;

import '../entity/gift_hour_state.dart';

/// Length of the gift hour.
const giftHourLength = Duration(hours: 1);

/// The hour ends 60 minutes after it started, or at 11:59 p. m. of that
/// day if that comes first.
DateTime giftHourEnd(DateTime startedAt) {
  final endOfDay = DateTime(
    startedAt.year,
    startedAt.month,
    startedAt.day,
    23,
    59,
  );
  final end = startedAt.add(giftHourLength);
  return end.isAfter(endOfDay) ? endOfDay : end;
}

/// [startedAt] is when the user activated it today, or null. It is earned
/// when today has routines and all of them are completed (the minimum
/// version counts).
GiftHourState giftHourState({
  required DateTime? startedAt,
  required DateTime now,
  required bool hasRoutines,
  required bool allCompleted,
}) {
  if (startedAt != null) {
    final end = giftHourEnd(startedAt);
    return now.isBefore(end)
        ? GiftHourState(GiftHourPhase.active, remaining: end.difference(now))
        : const GiftHourState(GiftHourPhase.finished);
  }
  if (!hasRoutines) return GiftHourState.none;
  return allCompleted
      ? const GiftHourState(GiftHourPhase.ready, remaining: giftHourLength)
      : const GiftHourState(GiftHourPhase.locked, remaining: giftHourLength);
}
