import '../../../shared/date_keys.dart';
import '../control/gift_hour_dao.dart';
import '../entity/gift_hour_state.dart';
import 'gift_hour_rules.dart';

/// The gift hour of today. Whether the routines are completed comes from
/// the caller, so this service does not import the routines module.
class GiftHourService {
  GiftHourService(this._dao, {DateTime Function()? clock})
      : _now = clock ?? DateTime.now;

  final GiftHourDao _dao;
  final DateTime Function() _now;

  /// When today's hour was activated, or null.
  Stream<DateTime?> watchStartedAt() => _dao.watchStartedAt(dateKey(_now()));

  GiftHourState stateAt(
    DateTime now, {
    required DateTime? startedAt,
    required bool hasRoutines,
    required bool allCompleted,
  }) =>
      giftHourState(
        startedAt: startedAt,
        now: now,
        hasRoutines: hasRoutines,
        allCompleted: allCompleted,
      );

  /// Starts the hour. It needs the gift to be ready and can be done once
  /// a day. Returns false if it was not allowed.
  Future<bool> activate({
    required bool hasRoutines,
    required bool allCompleted,
  }) async {
    final now = _now();
    final state = stateAt(
      now,
      startedAt: null,
      hasRoutines: hasRoutines,
      allCompleted: allCompleted,
    );
    if (state.phase != GiftHourPhase.ready) return false;
    return _dao.activate(dateKey(now), now);
  }
}
