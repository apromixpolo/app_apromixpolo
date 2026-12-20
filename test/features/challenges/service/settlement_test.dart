import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/features/challenges/control/recovery_dao.dart';
import 'package:app_apromixpolo/features/challenges/control/settlement_dao.dart';
import 'package:app_apromixpolo/features/challenges/service/settlement_rules.dart';
import 'package:app_apromixpolo/features/challenges/service/settlement_service.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('judgeDay', () {
    final day = DateTime(2026, 12, 19);
    final now = DateTime(2026, 12, 20, 9);

    test('a day with everything completed is done', () {
      final verdict = judgeDay([
        (logId: 1, status: 'done', priority: 3),
        (logId: 2, status: 'minimum', priority: 1),
      ], day: day, now: now);
      expect(verdict.kind, DayVerdictKind.done);
    });

    test('several missed routines give one challenge of the highest priority',
        () {
      final verdict = judgeDay([
        (logId: 1, status: 'missed', priority: 1),
        (logId: 2, status: 'missed', priority: 3),
        (logId: 3, status: 'missed', priority: 3),
        (logId: 4, status: 'done', priority: 3),
      ], day: day, now: now);
      expect(verdict.kind, DayVerdictKind.challenge);
      expect(verdict.logId, 2);
      expect(verdict.priority, 3);
      expect(verdict.dueAt, DateTime(2026, 12, 20, 23, 59));
    });

    test('after 11:59 p. m. of the next day the day is lost', () {
      final verdict = judgeDay([
        (logId: 1, status: 'missed', priority: 2),
      ], day: day, now: DateTime(2026, 12, 21, 0, 5));
      expect(verdict.kind, DayVerdictKind.lost);
    });
  });

  group('SettlementService', () {
    late AppDatabase database;
    late SettlementService service;

    Future<void> sql(String statement) => database.customStatement(statement);

    Future<List<Map<String, Object?>>> rows(String query) async => [
          for (final row in await database.customSelect(query).get()) row.data,
        ];

    setUp(() {
      database = AppDatabase(NativeDatabase.memory());
      service = SettlementService(
        SettlementDao(database),
        RecoveryDao(database),
      );
    });
    tearDown(() => database.close());

    Future<void> routine(int id, int priority) => sql(
          "INSERT INTO routine (id, name, priority, weekdays) "
          "VALUES ($id, 'R$id', $priority, '1,2,3,4,5,6,7')",
        );

    Future<void> log(int id, int routineId, String date, String status) => sql(
          "INSERT INTO routine_log (id, routine_id, date, status) "
          "VALUES ($id, $routineId, '$date', '$status')",
        );

    test('yesterday with a missed routine gets a challenge of its level',
        () async {
      await routine(1, 3);
      await log(1, 1, '2026-12-19', 'missed');
      await service.settle(DateTime(2026, 12, 20, 9));

      final day = await rows("SELECT status FROM day WHERE date='2026-12-19'");
      expect(day.single['status'], 'pending_challenge');
      final assignment = await rows(
        'SELECT a.status, a.due_at, c.level FROM challenge_assignment a '
        'JOIN challenge c ON c.id = a.challenge_id',
      );
      expect(assignment.single['status'], 'pending');
      expect(assignment.single['level'], 3);
      expect(assignment.single['due_at'], '2026-12-20 23:59:00');
    });

    test('settling twice does not repeat the challenge', () async {
      await routine(1, 2);
      await log(1, 1, '2026-12-19', 'missed');
      await service.settle(DateTime(2026, 12, 20, 9));
      await service.settle(DateTime(2026, 12, 20, 10));
      expect(await rows('SELECT id FROM challenge_assignment'), hasLength(1));
    });

    test('a completed day is done and gets no challenge', () async {
      await routine(1, 2);
      await log(1, 1, '2026-12-19', 'minimum');
      await service.settle(DateTime(2026, 12, 20, 9));
      final day = await rows("SELECT status FROM day WHERE date='2026-12-19'");
      expect(day.single['status'], 'done');
      expect(await rows('SELECT id FROM challenge_assignment'), isEmpty);
    });

    test('older missed days are lost and today is not settled', () async {
      await routine(1, 1);
      await log(1, 1, '2026-12-15', 'missed');
      await log(2, 1, '2026-12-20', 'pending');
      await service.settle(DateTime(2026, 12, 20, 9));
      final days = await rows('SELECT date, status FROM day');
      expect(days, hasLength(1));
      expect(days.single['date'], '2026-12-15');
      expect(days.single['status'], 'lost');
    });

    test('a challenge past its deadline expires and the day is lost',
        () async {
      await routine(1, 1);
      await log(1, 1, '2026-12-19', 'missed');
      await service.settle(DateTime(2026, 12, 20, 9));
      await service.settle(DateTime(2026, 12, 21, 8));
      final day = await rows("SELECT status FROM day WHERE date='2026-12-19'");
      expect(day.single['status'], 'lost');
      final assignment = await rows('SELECT status FROM challenge_assignment');
      expect(assignment.single['status'], 'expired');
    });
  });
}
