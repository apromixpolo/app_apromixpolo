import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/features/focus/control/focus_session_dao.dart';
import 'package:app_apromixpolo/features/focus/entity/focus_status.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late FocusSessionDao repository;
  final now = DateTime(2026, 12, 7, 10, 0);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    repository = FocusSessionDao(database);
  });
  tearDown(() => database.close());

  test('a free session is recorded when it finishes', () async {
    final id = await repository.start(
      routineId: null,
      plannedMinutes: 25,
      now: now,
    );
    expect(await repository.findDay(now), isEmpty);

    await repository.finish(
      id,
      status: FocusStatus.completed,
      actualMinutes: 25,
      now: now.add(const Duration(minutes: 25)),
    );
    final records = await repository.findDay(now);
    expect(records.single.routineName, isNull);
    expect(records.single.session.actualMinutes, 25);
  });

  test('open sessions are closed as interrupted on the next run', () async {
    await repository.start(routineId: null, plannedMinutes: 25, now: now);
    await repository.closeStale(now);
    final record = (await repository.findDay(now)).single;
    expect(record.status, FocusStatus.interrupted);
  });

  test('only sessions of the given day are listed', () async {
    final id = await repository.start(
      routineId: null,
      plannedMinutes: 25,
      now: now,
    );
    await repository.finish(
      id,
      status: FocusStatus.completed,
      actualMinutes: 25,
      now: now,
    );
    expect(await repository.findDay(now.add(const Duration(days: 1))), isEmpty);
  });

  test('the routine name comes with the record', () async {
    final routineId = await database.into(database.routine).insert(
          RoutineCompanion.insert(name: 'Read', priority: 1, weekdays: '1'),
        );
    final id = await repository.start(
      routineId: routineId,
      plannedMinutes: 25,
      now: now,
    );
    await repository.finish(
      id,
      status: FocusStatus.completed,
      actualMinutes: 25,
      now: now,
    );

    expect((await repository.findDay(now)).single.routineName, 'Read');
    expect((await repository.findFrom(now)).single.routineName, 'Read');
  });
}
