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

  group('period', () {
    test('the label shows the start and the end', () {
      expect(periodLabel('07:30', '08:15'), '07:30 – 08:15');
      expect(periodLabel('07:30', null), '07:30');
      expect(periodLabel(null, null), isNull);
    });

    test('the end must be after the start', () {
      expect(periodError('07:30', '08:15'), isNull);
      expect(periodError('07:30', null), isNull);
      expect(periodError('08:00', '08:00'), isNotNull);
      expect(periodError('08:00', '07:00'), isNotNull);
      expect(periodError(null, '07:00'), isNotNull);
    });

    test('inside the period from the start up to the end', () {
      expect(isInPeriod('07:30', '08:15', '07:29'), isFalse);
      expect(isInPeriod('07:30', '08:15', '07:30'), isTrue);
      expect(isInPeriod('07:30', '08:15', '08:14'), isTrue);
      expect(isInPeriod('07:30', '08:15', '08:15'), isFalse);
      expect(isInPeriod('07:30', null, '07:45'), isFalse);
    });
  });
}
