import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/data/database/app_database_extensions.dart';
import 'package:app_apromixpolo/features/routines/control/routine_app_dao.dart';
import 'package:app_apromixpolo/features/routines/control/routine_dao.dart';
import 'package:app_apromixpolo/features/routines/control/routine_log_dao.dart';
import 'package:app_apromixpolo/features/routines/control/subtask_dao.dart';
import 'package:app_apromixpolo/features/routines/entity/routine_draft.dart';
import 'package:app_apromixpolo/features/routines/service/routine_log_service.dart';
import 'package:app_apromixpolo/features/routines/service/routine_service.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late RoutineService service;
  late RoutineLogService logService;
  // A Monday.
  final monday = DateTime(2026, 12, 7);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    final routines = RoutineDao(database);
    final subtasks = SubtaskDao(database);
    logService = RoutineLogService(
      logs: RoutineLogDao(database),
      routines: routines,
      subtasks: subtasks,
    );
    service = RoutineService(
      routines: routines,
      subtasks: subtasks,
      appLinks: RoutineAppDao(database),
      syncDay: logService.syncDay,
    );
  });
  tearDown(() => database.close());

  Future<int> createWith(List<AppLinkDraft> apps) => service.save(
        RoutineDraft(name: 'Read', priority: 2, weekdays: {1}, apps: apps),
        monday,
      );

  test('saving creates today\'s log', () async {
    await createWith(const []);
    expect(await logService.getDay(monday), hasLength(1));
  });

  test('editing keeps the kept subtasks and removes the others', () async {
    final id = await service.save(
      RoutineDraft(
        name: 'Read',
        priority: 2,
        weekdays: {1},
        subtasks: const [SubtaskDraft(name: 'A'), SubtaskDraft(name: 'B')],
      ),
      monday,
    );
    final first = (await service.loadForEdit(id)).subtasks;
    await service.save(
      RoutineDraft(
        id: id,
        name: 'Read',
        priority: 2,
        weekdays: {1},
        subtasks: [SubtaskDraft(id: first[1].id, name: 'B2')],
      ),
      monday,
    );
    final data = await service.loadForEdit(id);
    expect(data.subtasks.map((s) => s.name), ['B2']);
    expect(data.subtasks.single.id, first[1].id);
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

    test('are saved with the routine', () async {
      final id = await createWith([kindle, reddit]);
      final links = (await service.loadForEdit(id)).links;
      expect(
        {for (final l in links) l.app.name: l.classification},
        {'Kindle': 'helps', 'Reddit': 'distracts'},
      );
    });

    test('editing replaces the links without duplicating apps', () async {
      final id = await createWith([kindle, reddit]);
      await service.save(
        RoutineDraft(
          id: id,
          name: 'Read',
          priority: 2,
          weekdays: {1},
          apps: const [kindle],
        ),
        monday,
      );
      expect((await service.loadForEdit(id)).links, hasLength(1));
      expect(await database.select(database.app).get(), hasLength(2));
    });

    test(
      'blocked apps follow the blacklist, exceptions and the routine',
      () async {
        const instagram = AppLinkDraft(
          packageName: 'com.instagram.android',
          name: 'Instagram',
          classification: 'exception',
        );
        final id = await createWith([kindle, reddit, instagram]);
        await database.ensureApp('com.instagram.android', 'Instagram');
        await database.ensureApp('com.zhiliaoapp.musically', 'TikTok');
        await (database.update(database.app)..where(
              (a) => a.packageName.isIn([
                'com.instagram.android',
                'com.zhiliaoapp.musically',
              ]),
            ))
            .write(const AppCompanion(isBlacklisted: Value(1)));

        final forRoutine = await service.blockedApps(id);
        expect(forRoutine.map((a) => a.name), ['Reddit', 'TikTok']);
        final free = await service.blockedApps(null);
        expect(free.map((a) => a.name), ['Instagram', 'TikTok']);
      },
    );

    test('lists only blacklisted apps', () async {
      await createWith([kindle]);
      expect(await service.blacklistedApps(), isEmpty);
      await (database.update(database.app))
          .write(const AppCompanion(isBlacklisted: Value(1)));
      expect(await service.blacklistedApps(), hasLength(1));
    });
  });

  test('deactivating hides the routine but keeps today\'s log', () async {
    final id = await createWith(const []);
    await service.deactivate(id, monday);
    expect(await logService.getDay(monday), hasLength(1));
    expect(await service.watchActive().first, isEmpty);
  });
}
