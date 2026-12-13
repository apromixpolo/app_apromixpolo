import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/data/database/app_database_extensions.dart';
import 'package:app_apromixpolo/data/repositories/routine_repository.dart';
import 'package:app_apromixpolo/features/routines/control/routine_dao.dart';
import 'package:app_apromixpolo/features/routines/control/routine_log_dao.dart';
import 'package:app_apromixpolo/features/routines/control/subtask_dao.dart';
import 'package:app_apromixpolo/features/routines/service/routine_log_service.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late RoutineRepository repository;
  // A Monday.
  final monday = DateTime(2026, 12, 7);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    final logService = RoutineLogService(
      logs: RoutineLogDao(database),
      routines: RoutineDao(database),
      subtasks: SubtaskDao(database),
    );
    repository = RoutineRepository(database, syncDay: logService.syncDay);
  });
  tearDown(() => database.close());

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
      RoutineDraft(name: 'Read', priority: 2, weekdays: {1}, apps: apps),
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

        final forRoutine = await repository.blockedApps(id);
        expect(forRoutine.map((a) => a.name), ['Reddit', 'TikTok']);
        final free = await repository.blockedApps(null);
        expect(free.map((a) => a.name), ['Instagram', 'TikTok']);
      },
    );

    test('lists only blacklisted apps', () async {
      await createWith([kindle]);
      expect(await repository.blacklistedApps(), isEmpty);
      await (database.update(database.app))
          .write(const AppCompanion(isBlacklisted: Value(1)));
      expect(await repository.blacklistedApps(), hasLength(1));
    });
  });
}
