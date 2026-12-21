import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'notification_gateway.dart';
import 'usage_service.dart';

const _usageService = UsageService();

/// Bridge to the Android side (usage stats, installed apps, pause screen).
/// Shared by the modules that talk to Android.
final usageServiceProvider = Provider((ref) => _usageService);

/// Icon of an app by package. It stays in memory, so each icon is read from
/// Android once.
final appIconProvider = FutureProvider.family<Uint8List?, String>(
  (ref, packageName) =>
      ref.watch(usageServiceProvider).appIcon(packageName),
);

final installedAppsProvider = FutureProvider<List<InstalledApp>>(
  (ref) => ref.watch(usageServiceProvider).installedApps(),
);

/// Android notifications. Shared by the modules that schedule or ask for
/// them.
final notificationGatewayProvider = Provider<NotificationGateway>(
  (ref) => LocalNotificationGateway(),
);
