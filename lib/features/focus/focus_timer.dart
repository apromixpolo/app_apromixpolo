import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers/focus_providers.dart';
import '../../domain/focus_rules.dart';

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

/// Countdown based on an end time, so it stays right if the screen sleeps.
class FocusTimer extends Notifier<FocusTimerState> {
  Timer? _ticker;
  DateTime? _endsAt;

  @override
  FocusTimerState build() {
    ref.onDispose(() => _ticker?.cancel());
    return FocusTimerState.idle(FocusMode.focus);
  }

  void select({FocusMode? mode, int? routineId, bool free = false}) {
    if (state.active) return;
    state = FocusTimerState.idle(
      mode ?? state.mode,
      routineId: free ? null : (routineId ?? state.routineId),
    );
  }

  Future<void> start() async {
    if (state.running) return;
    final now = DateTime.now();
    var sessionId = state.sessionId;
    if (sessionId == null && state.mode.isRecorded) {
      sessionId = await ref.read(focusRepositoryProvider).start(
            routineId: state.routineId,
            plannedMinutes: state.mode.minutes,
            now: now,
          );
    }
    _endsAt = now.add(state.remaining);
    state = state.copyWith(running: true, sessionId: sessionId);
    if (state.mode.isRecorded) {
      await ref
          .read(focusBlockerProvider)
          .start(routineId: state.routineId, endsAt: _endsAt!);
    }
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void pause() {
    if (!state.running) return;
    _ticker?.cancel();
    ref.read(focusBlockerProvider).stop();
    state = state.copyWith(running: false, remaining: _left());
  }

  Duration _left() {
    final left = _endsAt!.difference(DateTime.now());
    return left.isNegative ? Duration.zero : left;
  }

  Future<void> _tick() async {
    final left = _left();
    if (left > Duration.zero) {
      state = state.copyWith(remaining: left);
      return;
    }
    _ticker?.cancel();
    ref.read(focusBlockerProvider).stop();
    await _save(FocusStatus.completed, state.mode.minutes);
    state = state.copyWith(
      remaining: Duration.zero,
      running: false,
      finished: true,
    );
  }

  /// Leaves before the end. Recorded as interrupted, without penalty.
  Future<void> exit() async {
    _ticker?.cancel();
    ref.read(focusBlockerProvider).stop();
    final remaining = state.running ? _left() : state.remaining;
    await _save(
      FocusStatus.interrupted,
      elapsedMinutes(state.planned, remaining),
    );
    reset();
  }

  /// Back to a new countdown of the same mode.
  void reset() {
    _ticker?.cancel();
    ref.read(focusBlockerProvider).stop();
    state = FocusTimerState.idle(state.mode, routineId: state.routineId);
  }

  Future<void> _save(FocusStatus status, int minutes) async {
    final id = state.sessionId;
    if (id == null) return;
    await ref.read(focusRepositoryProvider).finish(
          id,
          status: status,
          actualMinutes: minutes,
          now: DateTime.now(),
        );
  }
}

final focusTimerProvider =
    NotifierProvider<FocusTimer, FocusTimerState>(FocusTimer.new);
