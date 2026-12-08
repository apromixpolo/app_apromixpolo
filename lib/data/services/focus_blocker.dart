import 'package:flutter/services.dart';

import '../repositories/routine_repository.dart';
import 'usage_service.dart';

/// Starts and stops the pause screen for distracting apps during a session.
class FocusBlocker {
  FocusBlocker(this._routines, this._service);

  final RoutineRepository _routines;
  final UsageService _service;

  Future<void> start({required int? routineId, required DateTime endsAt}) async {
    try {
      final apps = await _routines.blockedApps(routineId);
      if (apps.isEmpty) return;
      final name =
          routineId == null ? null : (await _routines.getRoutine(routineId)).name;
      await _service.startBlocking(
        packages: [for (final app in apps) app.packageName],
        label: name ?? '',
        endsAt: endsAt,
      );
    } on PlatformException {
      // The session still works without blocking.
    }
  }

  Future<void> stop() async {
    try {
      await _service.stopBlocking();
    } on PlatformException {
      // Nothing to stop.
    } on MissingPluginException {
      // Not running on Android.
    }
  }
}
