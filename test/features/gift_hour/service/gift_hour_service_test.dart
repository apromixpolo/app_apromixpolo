import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/features/challenges/control/recovery_dao.dart';
import 'package:app_apromixpolo/features/challenges/control/settlement_dao.dart';
import 'package:app_apromixpolo/features/challenges/service/settlement_service.dart';
import 'package:app_apromixpolo/features/gift_hour/control/gift_hour_dao.dart';
import 'package:app_apromixpolo/features/gift_hour/entity/gift_hour_state.dart';
import 'package:app_apromixpolo/features/gift_hour/service/gift_hour_rules.dart';
import 'package:app_apromixpolo/features/gift_hour/service/gift_hour_service.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('giftHourState', () {
    final now = DateTime(2026, 12, 21, 18);

    GiftHourState state({
      DateTime? startedAt,
      bool hasRoutines = true,
      bool allCompleted = true,
      DateTime? at,
    }) =>
        giftHourState(
          startedAt: startedAt,
          now: at ?? now,
          hasRoutines: hasRoutines,
          allCompleted: allCompleted,
        );

    test('there is no gift on days without routines', () {
      expect(
        state(hasRoutines: false, allCompleted: false).phase,
        GiftHourPhase.none,
      );
    });

    test('it is locked while a routine is missing', () {
      expect(state(allCompleted: false).phase, GiftHourPhase.locked);
    });

    test('it is ready when all routines are completed', () {
      expect(state().phase, GiftHourPhase.ready);
    });

    test('it runs for 60 minutes after it started', () {
      final started = DateTime(2026, 12, 21, 18);
      final running = state(
        startedAt: started,
        at: started.add(const Duration(minutes: 20)),
      );
      expect(running.phase, GiftHourPhase.active);
      expect(running.remaining, const Duration(minutes: 40));
      expect(
        state(startedAt: started, at: started.add(const Duration(hours: 1)))
            .phase,
        GiftHourPhase.finished,
      );
    });

    test('it ends at 11:59 p. m. if that comes first', () {
      final started = DateTime(2026, 12, 21, 23, 30);
      expect(giftHourEnd(started), DateTime(2026, 12, 21, 23, 59));
      expect(
        state(startedAt: started, at: DateTime(2026, 12, 21, 23, 59)).phase,
        GiftHourPhase.finished,
      );
    });

    test('it stays active even if a routine is unchecked later', () {
      final started = DateTime(2026, 12, 21, 18);
      expect(
        state(
          startedAt: started,
          allCompleted: false,
          at: started.add(const Duration(minutes: 5)),
        ).phase,
        GiftHourPhase.active,
      );
    });
  });

  group('GiftHourService', () {
    late AppDatabase database;
    late GiftHourService service;
    final now = DateTime(2026, 12, 21, 18);

    setUp(() {
      database = AppDatabase(NativeDatabase.memory());
      service = GiftHourService(GiftHourDao(database), clock: () => now);
    });
    tearDown(() => database.close());

    test('it cannot be activated when it is not ready', () async {
      expect(
        await service.activate(hasRoutines: true, allCompleted: false),
        isFalse,
      );
      expect(await service.watchStartedAt().first, isNull);
    });

    test('it is activated once a day', () async {
      expect(
        await service.activate(hasRoutines: true, allCompleted: true),
        isTrue,
      );
      expect(await service.watchStartedAt().first, now);
      expect(
        await service.activate(hasRoutines: true, allCompleted: true),
        isFalse,
      );
    });

    test('the open day keeps its gift hour when it is settled later',
        () async {
      await service.activate(hasRoutines: true, allCompleted: true);
      await database.customStatement(
        "INSERT INTO routine (id, name, priority, weekdays) "
        "VALUES (1, 'R', 2, '1,2,3,4,5,6,7')",
      );
      await database.customStatement(
        "INSERT INTO routine_log (id, routine_id, date, status) "
        "VALUES (1, 1, '2026-12-21', 'done')",
      );
      final settlement = SettlementService(
        SettlementDao(database),
        RecoveryDao(database),
      );

      // Still today: the day is not settled.
      await settlement.settle(DateTime(2026, 12, 21, 20));
      var row = await database
          .customSelect("SELECT status FROM day WHERE date='2026-12-21'")
          .getSingle();
      expect(row.read<String>('status'), 'in_progress');

      // The next day: it is settled and keeps the activation time.
      await settlement.settle(DateTime(2026, 12, 22, 8));
      row = await database
          .customSelect(
            "SELECT status, reward_hour_started_at FROM day "
            "WHERE date='2026-12-21'",
          )
          .getSingle();
      expect(row.read<String>('status'), 'done');
      expect(row.read<String?>('reward_hour_started_at'), isNotNull);
    });
  });
}
