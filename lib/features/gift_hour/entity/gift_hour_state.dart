/// Where the gift hour of today stands.
enum GiftHourPhase {
  /// Today has no routines: there is no gift.
  none,

  /// Routines are still missing.
  locked,

  /// Everything is done and the hour was not activated.
  ready,

  /// The hour is running.
  active,

  /// The hour ended.
  finished,
}

class GiftHourState {
  const GiftHourState(this.phase, {this.remaining = Duration.zero});

  static const none = GiftHourState(GiftHourPhase.none);

  final GiftHourPhase phase;

  /// Time left while it is active.
  final Duration remaining;

  bool get isActive => phase == GiftHourPhase.active;
}
