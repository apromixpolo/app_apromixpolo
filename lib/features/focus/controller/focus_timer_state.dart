import '../entity/focus_mode.dart';

/// State of the timer, without the seconds. The live countdown is in
/// `focusRemainingProvider`, so only the clock changes every second.
class FocusTimerState {
  const FocusTimerState({
    this.mode = FocusMode.focus,
    this.routineId,
    required this.remaining,
    this.sessionId,
    this.running = false,
    this.finished = false,
  });

  factory FocusTimerState.idle(FocusMode mode, {int? routineId}) =>
      FocusTimerState(
        mode: mode,
        routineId: routineId,
        remaining: Duration(minutes: mode.minutes),
      );

  final FocusMode mode;

  /// Null for a free session.
  final int? routineId;

  /// Time left when the timer was last started, paused or reset. While it
  /// is running, the live value is in `focusRemainingProvider`.
  final Duration remaining;
  final int? sessionId;
  final bool running;

  /// The countdown reached zero and the screen has not reacted yet.
  final bool finished;

  Duration get planned => Duration(minutes: mode.minutes);

  /// Started, either counting or paused.
  bool get active => (running || remaining < planned) && !finished;

  FocusTimerState copyWith({
    Duration? remaining,
    bool? running,
    bool? finished,
    int? sessionId,
  }) =>
      FocusTimerState(
        mode: mode,
        routineId: routineId,
        remaining: remaining ?? this.remaining,
        sessionId: sessionId ?? this.sessionId,
        running: running ?? this.running,
        finished: finished ?? this.finished,
      );
}
