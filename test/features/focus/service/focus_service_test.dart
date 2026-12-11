import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/core/platform/usage_service.dart';
import 'package:app_apromixpolo/features/focus/control/focus_blocker.dart';
import 'package:app_apromixpolo/features/focus/control/focus_session_dao.dart';
import 'package:app_apromixpolo/features/focus/entity/focus_mode.dart';
import 'package:app_apromixpolo/features/focus/entity/focus_status.dart';
import 'package:app_apromixpolo/features/focus/service/focus_service.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late FocusService service;
  final now = DateTime(2026, 12, 7, 10, 0);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    service = FocusService(
      dao: FocusSessionDao(database),
      blocker: const FocusBlocker(UsageService()),
      // No app to pause, so the Android side is never reached.
      blockedApps: (_) async => [],
      routineName: (_) async => null,
      todayRoutineName: (id) async => id == 1 ? 'Read' : null,
      completeRoutine: (_) async {},
    );
  });
  tearDown(() => database.close());

  test('a rest is not recorded', () async {
    final id = await service.startSession(
      mode: FocusMode.rest,
      routineId: null,
      now: now,
    );
    expect(id, isNull);
    expect(await service.recordsFrom(now), isEmpty);
  });

  test('summary adds minutes and counts completed sessions', () async {
    final done = await service.startSession(
      mode: FocusMode.focus,
      routineId: null,
      now: now,
    );
    await service.finishSession(
      done!,
      status: FocusStatus.completed,
      actualMinutes: 25,
      now: now,
    );
    final left = await service.startSession(
      mode: FocusMode.focus,
      routineId: null,
      now: now.add(const Duration(hours: 1)),
    );
    await service.finishSession(
      left!,
      status: FocusStatus.interrupted,
      actualMinutes: 10,
      now: now,
    );

    final summary = service.summarize(await service.recordsFrom(now));

    expect(summary.totalMinutes, 35);
    expect(summary.completedSessions, 1);
  });

  test('no permissions are requested when there is nothing to pause', () async {
    expect(
      await service.missingPermissions(mode: FocusMode.focus, routineId: 1),
      isNull,
    );
  });

  test('the routine to confirm comes from the injected function', () async {
    expect(await service.routineToConfirm(1), 'Read');
    expect(await service.routineToConfirm(2), isNull);
  });
}
