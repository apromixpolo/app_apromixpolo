import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/data/repositories/routine_repository.dart';
import 'package:app_apromixpolo/domain/routine_rules.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late RoutineRepository repository;
  // A Monday.
  final monday = DateTime(2026, 12, 7);
  final tuesday = DateTime(2026, 12, 8);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    repository = RoutineRepository(database);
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
    expect(await repository.getDay(monday), hasLength(1));
    await repository.syncDay(tuesday);
    expect(await repository.getDay(tuesday), isEmpty);
  });

  test('completing every subtask completes the routine', () async {
    await create(
      subtasks: const [SubtaskDraft(name: 'A'), SubtaskDraft(name: 'B')],
    );
    var item = (await repository.getDay(monday)).single;
    await repository.setSubtask(item, item.subtasks[0].subtask.id,
        completed: true);
    item = (await repository.getDay(monday)).single;
    expect(item.column, BoardColumn.inProgress);

    await repository.setSubtask(item, item.subtasks[1].subtask.id,
        completed: true);
    item = (await repository.getDay(monday)).single;
    expect(item.status, RoutineStatus.done);
  });

  test('a pending routine is missed once the day ends', () async {
    await create();
    await repository.syncDay(tuesday);
    final item = (await repository.getDay(monday)).single;
    expect(item.status, RoutineStatus.missed);
  });

  test('a pending routine deleted today still counts today', () async {
    await create();
    final item = (await repository.getDay(monday)).single;
    await repository.deactivate(item.routine.id, monday);
    expect(await repository.getDay(monday), hasLength(1));
  });

  test('deleting a routine keeps its history', () async {
    await create();
    final item = (await repository.getDay(monday)).single;
    await repository.setStatus(item.log.id, RoutineStatus.minimum);
    await repository.deactivate(item.routine.id, monday);
    expect(await repository.getDay(monday), hasLength(1));
  });

  group('linked apps', () {
    const kindle = AppLinkDraft(
      packageName: 'com.amazon.kindle',
      name: 'Kindle',
      classification: 'helps',
    );
    const reddit = AppLinkDraft(
      packageName: 'com.reddit.frontpage',
      name: 'Reddit',
      classification: 'distracts',
    );

    Future<int> createWith(List<AppLinkDraft> apps) => repository.save(
          RoutineDraft(
            name: 'Read',
            priority: 2,
            weekdays: {1},
            apps: apps,
          ),
          monday,
        );

    test('are saved with the routine', () async {
      final id = await createWith([kindle, reddit]);
      final links = await repository.getAppLinks(id);
      expect(
        {for (final l in links) l.app.name: l.classification},
        {'Kindle': 'helps', 'Reddit': 'distracts'},
      );
    });

    test('editing replaces the links without duplicating apps', () async {
      final id = await createWith([kindle, reddit]);
      await repository.save(
        RoutineDraft(
          id: id,
          name: 'Read',
          priority: 2,
          weekdays: {1},
          apps: const [kindle],
        ),
        monday,
      );
      expect(await repository.getAppLinks(id), hasLength(1));
      expect(await database.select(database.app).get(), hasLength(2));
    });

    test('lists only blacklisted apps', () async {
      await createWith([kindle]);
      expect(await repository.blacklistedApps(), isEmpty);
      await (database.update(database.app))
          .write(const AppCompanion(isBlacklisted: Value(1)));
      expect(await repository.blacklistedApps(), hasLength(1));
    });
  });
}
