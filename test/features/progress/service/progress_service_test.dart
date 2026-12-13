import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/shared/routine_status.dart';
import 'package:app_apromixpolo/features/progress/control/progress_dao.dart';
import 'package:app_apromixpolo/features/progress/entity/progress_focus_session.dart';
import 'package:app_apromixpolo/features/progress/service/progress_service.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late ProgressService service;
  // A Wednesday.
  final now = DateTime(2026, 12, 9, 10);
  DateTime? askedFrom;

  setUp(() {
    askedFrom = null;
    database = AppDatabase(NativeDatabase.memory());
    service = ProgressService(
      dao: ProgressDao(database),
      focusSessionsFrom: (from) async {
        askedFrom = from;
        final ProgressFocusSession session = (
          routineName: null,
          startedAt: DateTime(2026, 12, 8, 9),
          isBlock: false,
          minutes: 25,
        );
        return [session];
      },
    );
  });
  tearDown(() => database.close());

  Future<int> addRoutine(String name) => database.into(database.routine).insert(
        RoutineCompanion.insert(name: name, priority: 1, weekdays: '1,2,3'),
      );

  Future<void> addLog(int routineId, String date, RoutineStatus status) =>
      database.into(database.routineLog).insert(
            RoutineLogCompanion.insert(
              routineId: routineId,
              date: date,
              status: Value(status.name),
            ),
          );

  test('the timeline leaves out pending routines and names the rest', () async {
    final read = await addRoutine('Read');
    await addLog(read, '2026-12-07', RoutineStatus.done);
    await addLog(read, '2026-12-08', RoutineStatus.missed);
    await addLog(read, '2026-12-09', RoutineStatus.pending);

    final data = await service.load(now);

    expect(data.timeline.map((e) => e.status), [
      RoutineStatus.missed,
      RoutineStatus.done,
    ]);
    expect(data.timeline.first.routineName, 'Read');
  });

  test('the streak counts the logs read from the database', () async {
    final read = await addRoutine('Read');
    await addLog(read, '2026-12-07', RoutineStatus.done);
    await addLog(read, '2026-12-08', RoutineStatus.minimum);

    final data = await service.load(now);

    expect(data.summary.currentStreak, 2);
  });

  test('focus sessions are asked from Monday and summed', () async {
    final data = await service.load(now);

    expect(askedFrom, DateTime(2026, 12, 7));
    expect(data.focusWeek.length, 1);
    expect(data.focusWeekMinutes, 25);
  });

  test('the timeline keeps at most 60 entries', () async {
    final read = await addRoutine('Read');
    for (var i = 0; i < 70; i++) {
      final day = DateTime(2026, 9, 1).add(Duration(days: i));
      final key =
          '${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}';
      await addLog(read, key, RoutineStatus.done);
    }

    final data = await service.load(now);

    expect(data.timeline.length, ProgressService.timelineLimit);
  });
}
