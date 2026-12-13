import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/features/routines/entity/board_column.dart';
import 'package:app_apromixpolo/features/routines/entity/today_routine.dart';
import 'package:app_apromixpolo/features/routines/service/routine_rules.dart';
import 'package:app_apromixpolo/shared/routine_status.dart';
import 'package:flutter_test/flutter_test.dart';

TodayRoutine _item(int id, String? time, RoutineStatus status) {
  return TodayRoutine(
    RoutineData(
      id: id,
      name: 'R$id',
      priority: 2,
      weekdays: '1',
      time: time,
      autoStart: 0,
      isActive: 1,
      createdAt: '2026-12-07',
    ),
    RoutineLogData(
      id: id,
      routineId: id,
      date: '2026-12-07',
      status: status.name,
    ),
    const [],
  );
}

void main() {
  test('the minimum version stays completed without subtasks', () {
    expect(
      statusFromSubtasks(RoutineStatus.minimum, completed: 0, total: 2),
      RoutineStatus.minimum,
    );
  });

  test('weekdays are stored sorted', () {
    expect(formatWeekdays({5, 1, 3}), '1,3,5');
    expect(parseWeekdays('1,3,5'), {1, 3, 5});
  });

  test('board column follows status and checked subtasks', () {
    expect(boardColumn(RoutineStatus.pending, 0), BoardColumn.todo);
    expect(boardColumn(RoutineStatus.pending, 1), BoardColumn.inProgress);
    expect(boardColumn(RoutineStatus.minimum, 0), BoardColumn.done);
    expect(boardColumn(RoutineStatus.done, 2), BoardColumn.done);
  });

  test('next routine skips completed ones and falls back to the first', () {
    final items = [
      _item(1, '07:00', RoutineStatus.done),
      _item(2, '09:00', RoutineStatus.pending),
      _item(3, '18:00', RoutineStatus.pending),
    ];
    expect(nextRoutine(items, '08:00')!.routine.id, 2);
    expect(nextRoutine(items, '10:00')!.routine.id, 3);
    expect(nextRoutine(items, '20:00')!.routine.id, 2);
    expect(nextRoutine([items[0]], '08:00'), isNull);
  });
}
