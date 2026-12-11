import '../../../core/platform/usage_service.dart';

/// Usage statistics read from Android. See UsageReader.kt.
class UsageSource {
  const UsageSource(this._service);

  final UsageService _service;

  Future<bool> hasAccess() => _service.hasAccess();

  /// Usage during one calendar day (until [now], for today).
  Future<List<UsageSample>> usageForDay(DateTime day, DateTime now) =>
      _service.usageForDay(day, now);

  Future<void> openAccessSettings() => _service.openSettings();
}
