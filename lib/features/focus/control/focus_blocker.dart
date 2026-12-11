import 'package:flutter/services.dart';

import '../../../core/platform/usage_service.dart';
import '../entity/focus_models.dart';

/// Android side of a focus session: the pause screen for distracting apps
/// and the permissions it needs. See WatchService.kt.
class FocusBlocker {
  const FocusBlocker(this._service);

  final UsageService _service;

  Future<void> start({
    required List<String> packages,
    required String label,
    required DateTime endsAt,
  }) async {
    try {
      await _service.startBlocking(
        packages: packages,
        label: label,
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

  Future<FocusPermissions> permissions() async => FocusPermissions(
        usageAccess: await _service.hasAccess(),
        overlay: await _service.hasOverlayPermission(),
      );

  /// Opens the Android settings screen for what is still missing.
  Future<void> openSettingsFor(FocusPermissions permissions) =>
      (permissions.usageAccess
          ? _service.openOverlaySettings
          : _service.openSettings)();
}
