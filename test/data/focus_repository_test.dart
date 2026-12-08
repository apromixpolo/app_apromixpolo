import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/data/repositories/focus_repository.dart';
import 'package:app_apromixpolo/domain/focus_rules.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late FocusRepository repository;
  final now = DateTime(2026, 12, 7, 10, 0);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    repository = FocusRepository(database);
  });
  tearDown(() => database.close());

  test('a free session is recorded when it finishes', () async {
    final id = await repository.start(
      routineId: null,
      plannedMinutes: 25,
      now: now,
    );
    expect(await repository.getDay(now), isEmpty);

    await repository.finish(
      id,
      status: FocusStatus.completed,
      actualMinutes: 25,
      now: now.add(const Duration(minutes: 25)),
    );
    final records = await repository.getDay(now);
    expect(records.single.routineName, isNull);
    expect(records.single.session.actualMinutes, 25);
  });

  test('open sessions are closed as interrupted on the next run', () async {
    await repository.start(routineId: null, plannedMinutes: 25, now: now);
    await repository.closeStale(now);
    final record = (await repository.getDay(now)).single;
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
    expect(await repository.getDay(now.add(const Duration(days: 1))), isEmpty);
  });
}
