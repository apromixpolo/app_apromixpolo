import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/controller/settings_providers.dart';
import '../service/onboarding_service.dart';

/// The only place where the welcome flow is connected to Settings.
final onboardingServiceProvider = Provider((ref) {
  final settings = ref.watch(settingsServiceProvider);
  final permissions = ref.watch(permissionsServiceProvider);
  return OnboardingService(
    saveReason: settings.completeOnboarding,
    hasUsageAccess: () async => (await permissions.read()).usageAccess,
    openUsageAccess: permissions.openUsageAccess,
  );
});

/// Whether the user already went through the welcome flow. Null while it
/// is being read.
final onboardingDoneValueProvider = Provider<bool?>(
  (ref) => ref.watch(onboardingDoneProvider).value,
);

/// Whether the usage access permission is granted. Invalidate it when the
/// app resumes, because the user grants it in Android settings.
final onboardingUsageAccessProvider = FutureProvider.autoDispose<bool>(
  (ref) => ref.watch(onboardingServiceProvider).hasUsageAccess(),
);
