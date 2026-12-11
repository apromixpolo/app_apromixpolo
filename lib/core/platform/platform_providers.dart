import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'usage_service.dart';

const _usageService = UsageService();

/// Bridge to the Android side (usage stats, installed apps, pause screen).
/// Shared by the modules that talk to Android.
final usageServiceProvider = Provider((ref) => _usageService);

final installedAppsProvider = FutureProvider<List<InstalledApp>>(
  (ref) => ref.watch(usageServiceProvider).installedApps(),
);
