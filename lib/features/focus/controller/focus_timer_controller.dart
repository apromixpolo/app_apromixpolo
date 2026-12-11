import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../entity/focus_mode.dart';
import '../entity/focus_models.dart';
import '../entity/focus_status.dart';
import '../service/focus_rules.dart';
import 'focus_providers.dart';
import 'focus_timer_state.dart';

/// Live countdown. Separate from [FocusTimerState] so the per-second
/// updates only rebuild the clock and not the whole screen.
class FocusRemaining extends Notifier<Duration> {
  @override
  Duration build() => Duration(minutes: FocusMode.focus.minutes);

  void set(Duration value) => state = value;
}

final focusRemainingProvider =
    NotifierProvider<FocusRemaining, Duration>(FocusRemaining.new);

/// Countdown based on an end time, so it stays right if the screen sleeps.
class FocusTimerController extends Notifier<FocusTimerState> {
  Timer? _ticker;
  DateTime? _endsAt;

  @override
  FocusTimerState build() {
    ref.onDispose(() => _ticker?.cancel());
    return FocusTimerState.idle(FocusMode.focus);
  }

  void _setRemaining(Duration value) =>
      ref.read(focusRemainingProvider.notifier).set(value);

  void select({FocusMode? mode, int? routineId, bool free = false}) {
    if (state.active) return;
    state = FocusTimerState.idle(
      mode ?? state.mode,
      routineId: free ? null : (routineId ?? state.routineId),
    );
    _setRemaining(state.remaining);
  }

  Future<void> start() async {
    if (state.running) return;
    final service = ref.read(focusServiceProvider);
    final now = DateTime.now();
    final remaining = state.remaining;
    var sessionId = state.sessionId;
    sessionId ??= await service.startSession(
      mode: state.mode,
      routineId: state.routineId,
      now: now,
    );
    _endsAt = now.add(remaining);
    state = state.copyWith(running: true, sessionId: sessionId);
    if (state.mode.isRecorded) {
      await service.startBlocking(
        routineId: state.routineId,
        endsAt: _endsAt!,
      );
    }
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void pause() {
    if (!state.running) return;
    _ticker?.cancel();
    unawaited(ref.read(focusServiceProvider).stopBlocking());
    final left = _left();
    _setRemaining(left);
    state = state.copyWith(running: false, remaining: left);
  }

  Duration _left() {
    final left = _endsAt!.difference(DateTime.now());
    return left.isNegative ? Duration.zero : left;
  }

  Future<void> _tick() async {
    final left = _left();
    if (left > Duration.zero) {
      _setRemaining(left);
      return;
    }
    _ticker?.cancel();
    unawaited(ref.read(focusServiceProvider).stopBlocking());
    await _save(FocusStatus.completed, state.mode.minutes);
    _setRemaining(Duration.zero);
    state = state.copyWith(
      remaining: Duration.zero,
      running: false,
      finished: true,
    );
  }

  /// Leaves before the end. Recorded as interrupted, without penalty.
  Future<void> exit() async {
    _ticker?.cancel();
    unawaited(ref.read(focusServiceProvider).stopBlocking());
    final remaining =
        state.running ? _left() : ref.read(focusRemainingProvider);
    await _save(
      FocusStatus.interrupted,
      elapsedMinutes(state.planned, remaining),
    );
    reset();
  }

  /// Back to a new countdown of the same mode.
  void reset() {
    _ticker?.cancel();
    unawaited(ref.read(focusServiceProvider).stopBlocking());
    state = FocusTimerState.idle(state.mode, routineId: state.routineId);
    _setRemaining(state.remaining);
  }

  Future<void> _save(FocusStatus status, int minutes) async {
    final id = state.sessionId;
    if (id == null) return;
    await ref.read(focusServiceProvider).finishSession(
          id,
          status: status,
          actualMinutes: minutes,
          now: DateTime.now(),
        );
  }

  /// Permissions to ask for before starting, or null to start right away.
  Future<FocusPermissions?> missingPermissions() {
    if (state.active) return Future.value();
    return ref.read(focusServiceProvider).missingPermissions(
          mode: state.mode,
          routineId: state.routineId,
        );
  }

  Future<void> openPermissionSettings(FocusPermissions permissions) =>
      ref.read(focusServiceProvider).openPermissionSettings(permissions);

  /// Name of the routine to ask about when a session finishes, or null
  /// for a rest, a free session or a routine that is not in today's list.
  Future<String?> routineToConfirm() async {
    final id = state.routineId;
    if (id == null || state.mode == FocusMode.rest) return null;
    return ref.read(focusServiceProvider).routineToConfirm(id);
  }

  Future<void> completeRoutine() async {
    final id = state.routineId;
    if (id == null) return;
    await ref.read(focusServiceProvider).completeRoutine(id);
  }
}

final focusTimerProvider =
    NotifierProvider<FocusTimerController, FocusTimerState>(
  FocusTimerController.new,
);
