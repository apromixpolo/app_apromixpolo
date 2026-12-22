import '../entity/scroll_guard_plan.dart';

/// Keeps the Android guard in line with the settings. The other modules
/// reach it through the controller, so this file imports none of them.
class ScrollGuardService {
  ScrollGuardService({
    required Future<void> Function(ScrollGuardPlan plan) start,
    required Future<void> Function() stop,
    required Future<bool> Function() canDrawOverlay,
  })  : _start = start,
        _stop = stop,
        _canDrawOverlay = canDrawOverlay;

  final Future<void> Function(ScrollGuardPlan plan) _start;
  final Future<void> Function() _stop;
  final Future<bool> Function() _canDrawOverlay;

  /// Starts the guard when there is something to guard and Android lets the
  /// app draw over other apps; stops it otherwise.
  Future<void> apply(ScrollGuardPlan plan) async {
    if (plan.isEmpty || !await _canDrawOverlay()) {
      await _stop();
      return;
    }
    await _start(plan);
  }
}
