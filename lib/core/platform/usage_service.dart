import 'dart:typed_data';

import 'package:flutter/services.dart';

class UsageSample {
  const UsageSample({
    required this.packageName,
    required this.name,
    required this.minutes,
  });

  final String packageName;
  final String name;
  final int minutes;
}

class InstalledApp {
  const InstalledApp({required this.packageName, required this.name});

  final String packageName;
  final String name;
}

/// Reads app usage from Android. See UsageReader.kt.
class UsageService {
  const UsageService();

  static const _channel = MethodChannel('apromixpolo/usage');

  Future<bool> hasAccess() async {
    try {
      return await _channel.invokeMethod<bool>('hasUsageAccess') ?? false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Apps the user can open, sorted by name.
  Future<List<InstalledApp>> installedApps() async {
    try {
      final rows = await _channel
              .invokeListMethod<Map<Object?, Object?>>('installedApps') ??
          [];
      return [
        for (final row in rows)
          InstalledApp(
            packageName: row['packageName'] as String,
            name: row['name'] as String,
          ),
      ];
    } on MissingPluginException {
      return [];
    }
  }

  /// Launcher icon of an app as PNG bytes, or null if it cannot be read.
  Future<Uint8List?> appIcon(String packageName, {int size = 96}) async {
    try {
      return await _channel.invokeMethod<Uint8List>('appIcon', {
        'packageName': packageName,
        'size': size,
      });
    } on MissingPluginException {
      return null;
    }
  }

  Future<bool> hasOverlayPermission() async {
    try {
      return await _channel.invokeMethod<bool>('hasOverlayPermission') ??
          false;
    } on MissingPluginException {
      return false;
    }
  }

  Future<void> openOverlaySettings() =>
      _channel.invokeMethod<void>('openOverlaySettings');

  /// Pauses [packages] until [endsAt].
  Future<void> startBlocking({
    required List<String> packages,
    required String label,
    required DateTime endsAt,
  }) =>
      _channel.invokeMethod<void>('startBlocking', {
        'packages': packages,
        'label': label,
        'endsAt': endsAt.millisecondsSinceEpoch,
      });

  /// Sends the settings of the scroll notices to Android and starts the
  /// guard. See ScrollGuardService.kt.
  Future<void> configureScrollGuard({
    required List<String> packages,
    required int smallMinutes,
    required int fullMinutes,
    required int limitMinutes,
    required DateTime? giftUntil,
    required String routineName,
    required String routineMinimum,
    required String routineReason,
    required int streak,
  }) async {
    try {
      await _channel.invokeMethod<void>('configureScrollGuard', {
        'packages': packages,
        'smallMinutes': smallMinutes,
        'fullMinutes': fullMinutes,
        'limitMinutes': limitMinutes,
        'giftUntil': giftUntil?.millisecondsSinceEpoch ?? 0,
        'routineName': routineName,
        'routineMinimum': routineMinimum,
        'routineReason': routineReason,
        'streak': streak,
      });
    } on MissingPluginException {
      // Not running on Android (tests).
    }
  }

  Future<void> stopScrollGuard() async {
    try {
      await _channel.invokeMethod<void>('stopScrollGuard');
    } on MissingPluginException {
      // Not running on Android (tests).
    }
  }

  /// Route asked by a scroll notice ('/today', '/focus'), once.
  Future<String?> takeLaunchRoute() async {
    try {
      return await _channel.invokeMethod<String>('takeLaunchRoute');
    } on MissingPluginException {
      return null;
    }
  }

  Future<void> stopBlocking() => _channel.invokeMethod<void>('stopBlocking');

  Future<void> openSettings() =>
      _channel.invokeMethod<void>('openUsageSettings');

  /// Usage during one calendar day (until now, for today).
  Future<List<UsageSample>> usageForDay(DateTime day, DateTime now) async {
    final start = DateTime(day.year, day.month, day.day);
    var end = DateTime(day.year, day.month, day.day + 1);
    if (end.isAfter(now)) end = now;
    if (!end.isAfter(start)) return [];

    final rows = await _channel.invokeListMethod<Map<Object?, Object?>>(
          'usage',
          {
            'start': start.millisecondsSinceEpoch,
            'end': end.millisecondsSinceEpoch,
          },
        ) ??
        [];
    return [
      for (final row in rows)
        UsageSample(
          packageName: row['packageName'] as String,
          name: row['name'] as String,
          minutes: row['minutes'] as int,
        ),
    ];
  }
}
