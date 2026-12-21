import 'package:app_apromixpolo/core/platform/notification_gateway.dart';
import 'package:app_apromixpolo/features/reminders/entity/reminder_routine.dart';
import 'package:app_apromixpolo/features/reminders/service/reminder_rules.dart';
import 'package:app_apromixpolo/features/reminders/service/reminder_service.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeGateway implements NotificationGateway {
  List<ScheduledNotification> scheduled = [];
  int replaced = 0;

  @override
  Future<bool> requestPermission() async => true;

  @override
  Future<void> replaceAll(List<ScheduledNotification> items) async {
    replaced++;
    scheduled = items;
  }
}

void main() {
  // A Monday at 10:00.
  final now = DateTime(2026, 12, 21, 10);

  const everyDay = {1, 2, 3, 4, 5, 6, 7};
  const read = ReminderRoutine(
    id: 1,
    name: 'Leer 15 páginas',
    time: '07:30',
    weekdays: everyDay,
    minimumVersion: '2 páginas',
  );

  group('planReminders', () {
    test('today is skipped when its time already passed', () {
      final plan = planReminders([read], now);
      expect(plan.first.at, DateTime(2026, 12, 22, 7, 30));
    });

    test('today is included when its time is still ahead', () {
      final plan = planReminders([
        const ReminderRoutine(
          id: 2,
          name: 'Caminar',
          time: '19:00',
          weekdays: everyDay,
        ),
      ], now);
      expect(plan.first.at, DateTime(2026, 12, 21, 19));
      expect(plan.first.id, 200);
    });

    test('only the days of the routine are used', () {
      final plan = planReminders([
        const ReminderRoutine(
          id: 3,
          name: 'Gimnasio',
          time: '18:00',
          weekdays: {1, 3},
        ),
      ], now);
      expect(plan.map((p) => p.at.weekday).toSet(), {1, 3});
      expect(plan, hasLength(4));
    });

    test('it plans two weeks ahead and ids do not repeat', () {
      final plan = planReminders([read], now);
      expect(plan, hasLength(13));
      expect(plan.map((p) => p.id).toSet(), hasLength(13));
    });

    test('a routine completed today is not reminded again today', () {
      final plan = planReminders([
        const ReminderRoutine(
          id: 2,
          name: 'Caminar',
          time: '19:00',
          weekdays: everyDay,
        ),
      ], now, completedToday: {2});
      expect(plan.first.at, DateTime(2026, 12, 22, 19));
    });

    test('the text offers the minimum version when there is one', () {
      final plan = planReminders([read], now);
      expect(plan.first.title, 'Leer 15 páginas');
      expect(plan.first.body, contains('2 páginas'));
    });

    test('a routine with a wrong time is ignored', () {
      final plan = planReminders([
        const ReminderRoutine(
          id: 4,
          name: 'Rota',
          time: 'xx',
          weekdays: everyDay,
        ),
      ], now);
      expect(plan, isEmpty);
    });
  });

  group('ReminderService', () {
    test('it schedules the plan when the reminders are on', () async {
      final gateway = _FakeGateway();
      final service = ReminderService(gateway, clock: () => now);
      await service.sync(
        enabled: true,
        routines: [read],
        completedToday: const {},
      );
      expect(gateway.scheduled, isNotEmpty);
    });

    test('it cancels everything when the reminders are off', () async {
      final gateway = _FakeGateway();
      final service = ReminderService(gateway, clock: () => now);
      await service.sync(
        enabled: true,
        routines: [read],
        completedToday: const {},
      );
      await service.sync(
        enabled: false,
        routines: [read],
        completedToday: const {},
      );
      expect(gateway.scheduled, isEmpty);
      expect(gateway.replaced, 2);
    });
  });
}
