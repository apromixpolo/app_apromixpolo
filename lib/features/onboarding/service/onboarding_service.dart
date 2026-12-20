/// Number of steps of the welcome flow.
const onboardingSteps = 3;

/// The welcome flow: the idea of the app, the personal reason and the
/// usage permission. The other modules are connected by functions.
class OnboardingService {
  OnboardingService({
    required Future<void> Function(String reason) saveReason,
    required Future<bool> Function() hasUsageAccess,
    required Future<void> Function() openUsageAccess,
  })  : _saveReason = saveReason,
        _hasUsageAccess = hasUsageAccess,
        _openUsageAccess = openUsageAccess;

  final Future<void> Function(String reason) _saveReason;
  final Future<bool> Function() _hasUsageAccess;
  final Future<void> Function() _openUsageAccess;

  /// Saves the reason and ends the flow. Skipping saves an empty reason.
  Future<void> finish(String reason) => _saveReason(reason);

  Future<bool> hasUsageAccess() => _hasUsageAccess();

  Future<void> openUsageAccess() => _openUsageAccess();
}
