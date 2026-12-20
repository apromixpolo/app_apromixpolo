import '../../../core/platform/usage_service.dart';

/// State of the two Android permissions the app asks for.
typedef PermissionsState = ({bool usageAccess, bool overlay});

class PermissionsService {
  PermissionsService(this._android);

  final UsageService _android;

  Future<PermissionsState> read() async => (
        usageAccess: await _android.hasAccess(),
        overlay: await _android.hasOverlayPermission(),
      );

  Future<void> openUsageAccess() => _android.openSettings();

  Future<void> openOverlay() => _android.openOverlaySettings();
}
