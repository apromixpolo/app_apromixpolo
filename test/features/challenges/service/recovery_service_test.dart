import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/features/challenges/control/recovery_dao.dart';
import 'package:app_apromixpolo/features/challenges/service/recovery_rules.dart';
import 'package:app_apromixpolo/features/challenges/service/recovery_service.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late RecoveryService service;
  var now = DateTime(2026, 12, 20, 10);

  Future<void> missedDay({required int priority}) async {
    await database.customStatement(
      "INSERT INTO routine (id, name, priority, weekdays) "
      "VALUES (1, 'Leer 15 páginas', $priority, '1,2,3,4,5,6,7')",
    );
    await database.customStatement(
      "INSERT INTO routine_log (id, routine_id, date, status) "
      "VALUES (1, 1, '2026-12-19', 'missed')",
    );
    await database.customStatement(
      "INSERT INTO day (date, status) VALUES ('2026-12-19', 'pending_challenge')",
    );
    await database.customStatement(
      "INSERT INTO challenge_assignment "
      "(challenge_id, type, day_date, routine_log_id, due_at) "
      "VALUES (3, 'recover_streak', '2026-12-19', 1, '2026-12-20 23:59:00')",
    );
  }

  Future<String> dayStatus() async => (await database
          .customSelect("SELECT status FROM day WHERE date = '2026-12-19'")
          .getSingle())
      .read<String>('status');

  setUp(() {
    now = DateTime(2026, 12, 20, 10);
    database = AppDatabase(NativeDatabase.memory());
    service = RecoveryService(RecoveryDao(database), clock: () => now);
  });
  tearDown(() => database.close());

  test('minutes follow the level: low 5, medium 10, high 15', () {
    expect(minutesOfLevel(levelOfPriority(1)), 5);
    expect(minutesOfLevel(levelOfPriority(2)), 10);
    expect(minutesOfLevel(levelOfPriority(3)), 15);
  });

  test('there is no challenge when nothing is pending', () async {
    expect(await service.watchPending().first, isNull);
  });

  test('the pending challenge has the routine, level and deadline', () async {
    await missedDay(priority: 3);
    final challenge = (await service.watchPending().first)!;
    expect(challenge.routineName, 'Leer 15 páginas');
    expect(service.levelOf(challenge), 3);
    expect(service.minutesOf(challenge), 15);
    expect(challenge.dueAt, DateTime(2026, 12, 20, 23, 59));
  });

  test('completing it needs a reflection', () async {
    await missedDay(priority: 2);
    final challenge = (await service.watchPending().first)!;
    expect(() => service.complete(challenge, '   '), throwsArgumentError);
  });

  test('completing it in time recovers the day', () async {
    await missedDay(priority: 2);
    final challenge = (await service.watchPending().first)!;
    expect(await service.complete(challenge, ' Dejaré el móvil lejos '), isTrue);
    expect(await service.watchPending().first, isNull);
    expect(await dayStatus(), 'recovered');
    final saved = await database
        .customSelect('SELECT reflection FROM challenge_assignment')
        .getSingle();
    expect(saved.read<String>('reflection'), 'Dejaré el móvil lejos');
  });

  test('after the deadline the challenge expires and the day is lost',
      () async {
    await missedDay(priority: 1);
    final challenge = (await service.watchPending().first)!;
    now = DateTime(2026, 12, 21, 0, 1);
    expect(await service.complete(challenge, 'Tarde'), isFalse);
    expect(await service.watchPending().first, isNull);
    expect(await dayStatus(), 'lost');
  });
}
