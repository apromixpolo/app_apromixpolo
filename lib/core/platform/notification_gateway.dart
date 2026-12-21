import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

/// A notification to show at a given moment.
class ScheduledNotification {
  const ScheduledNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.at,
  });

  final int id;
  final String title;
  final String body;
  final DateTime at;
}

/// What the app needs from Android notifications. An interface so the
/// modules and the tests do not depend on the plugin.
abstract class NotificationGateway {
  /// Asks for the notification permission (Android 13 and later). True when
  /// it is granted.
  Future<bool> requestPermission();

  /// Cancels the notifications scheduled before and schedules [items].
  Future<void> replaceAll(List<ScheduledNotification> items);
}

/// Implementation with `flutter_local_notifications`.
class LocalNotificationGateway implements NotificationGateway {
  final _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'routine_reminders',
      'Recordatorios de rutinas',
      channelDescription: 'Una señal serena a la hora de cada rutina.',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    ),
  );

  Future<void> _init() async {
    if (_ready) return;
    await _plugin.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
    );
    _ready = true;
  }

  @override
  Future<bool> requestPermission() async {
    await _init();
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    return await android?.requestNotificationsPermission() ?? false;
  }

  @override
  Future<void> replaceAll(List<ScheduledNotification> items) async {
    await _init();
    // Only the scheduled ones are cancelled, not every notification of the
    // app (the focus service has its own).
    for (final pending in await _plugin.pendingNotificationRequests()) {
      await _plugin.cancel(pending.id);
    }
    for (final item in items) {
      await _plugin.zonedSchedule(
        item.id,
        item.title,
        item.body,
        // The exact moment is what matters, so UTC is enough.
        tz.TZDateTime.from(item.at, tz.UTC),
        _details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    }
  }
}
