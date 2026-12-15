import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/features/routines/control/routine_app_dao.dart';
import 'package:app_apromixpolo/features/routines/control/routine_dao.dart';
import 'package:app_apromixpolo/features/routines/control/routine_log_dao.dart';
import 'package:app_apromixpolo/features/routines/control/subtask_dao.dart';
import 'package:app_apromixpolo/features/routines/entity/board_column.dart';
import 'package:app_apromixpolo/features/routines/entity/routine_draft.dart';
import 'package:app_apromixpolo/features/routines/service/routine_log_service.dart';
import 'package:app_apromixpolo/features/routines/service/routine_service.dart';
import 'package:app_apromixpolo/shared/routine_status.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late RoutineLogService service;
  late RoutineService repository;
  // A Monday.
  final monday = DateTime(2026, 12, 7);
  final tuesday = DateTime(2026, 12, 8);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    final routines = RoutineDao(database);
    final subtasks = SubtaskDao(database);
    service = RoutineLogService(
      logs: RoutineLogDao(database),
      routines: routines,
      subtasks: subtasks,
    );
    repository = RoutineService(
      routines: routines,
      subtasks: subtasks,
      appLinks: RoutineAppDao(database),
      syncDay: service.syncDay,
    );
  });
  tearDown(() => database.close());

  Future<void> create({List<SubtaskDraft> subtasks = const []}) =>
      repository.save(
        RoutineDraft(
          name: 'Read',
          priority: 3,
          weekdays: {1},
          subtasks: subtasks,
        ),
        monday,
      );

  test('a routine appears only on its weekdays', () async {
    await create();
    expect(await service.getDay(monday), hasLength(1));
    await service.syncDay(tuesday);
    expect(await service.getDay(tuesday), isEmpty);
  });

  test('completing every subtask completes the routine', () async {
    await create(
      subtasks: const [
        SubtaskDraft(name: 'A'),
        SubtaskDraft(name: 'B'),
      ],
    );
    var item = (await service.getDay(monday)).single;
    await service.setSubtask(
      item,
      item.subtasks[0].subtask.id,
      completed: true,
    );
    item = (await service.getDay(monday)).single;
    expect(item.column, BoardColumn.inProgress);

    await service.setSubtask(
      item,
      item.subtasks[1].subtask.id,
      completed: true,
    );
    item = (await service.getDay(monday)).single;
    expect(item.status, RoutineStatus.done);
  });

  test('a pending routine is missed once the day ends', () async {
    await create();
    await service.syncDay(tuesday);
    final item = (await service.getDay(monday)).single;
    expect(item.status, RoutineStatus.missed);
  });

  test('a pending routine deleted today still counts today', () async {
    await create();
    final item = (await service.getDay(monday)).single;
    await repository.deactivate(item.routine.id, monday);
    expect(await service.getDay(monday), hasLength(1));
  });

  test('deleting a routine keeps its history', () async {
    await create();
    final item = (await service.getDay(monday)).single;
    await service.setStatus(item.log.id, RoutineStatus.minimum);
    await repository.deactivate(item.routine.id, monday);
    expect(await service.getDay(monday), hasLength(1));
  });

  test('an empty note is stored as null', () async {
    await create();
    final item = (await service.getDay(monday)).single;
    await service.setNote(item.log.id, 'Good');
    expect((await service.getDay(monday)).single.log.note, 'Good');
    await service.setNote(item.log.id, '   ');
    expect((await service.getDay(monday)).single.log.note, isNull);
  });
}
