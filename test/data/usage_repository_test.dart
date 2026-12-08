import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/data/repositories/usage_repository.dart';
import 'package:app_apromixpolo/data/services/usage_service.dart';
import 'package:app_apromixpolo/domain/usage_rules.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late UsageRepository repository;
  final day = DateTime(2026, 12, 8);

  const instagram = UsageSample(
    packageName: 'com.instagram.android',
    name: 'Instagram',
    minutes: 24,
  );
  const kindle = UsageSample(
    packageName: 'com.amazon.kindle',
    name: 'Kindle',
    minutes: 32,
  );

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    repository = UsageRepository(database);
  });
  tearDown(() => database.close());

  test('saving a day twice does not duplicate and drops stale apps', () async {
    await repository.saveDay(day, [instagram, kindle]);
    await repository.saveDay(day, [kindle]);
    final apps = (await repository.load(day, day)).day(day);
    expect(apps.map((a) => a.app.name), ['Kindle']);
  });

  test('apps are sorted by minutes and unclassified by default', () async {
    await repository.saveDay(day, [instagram, kindle]);
    final apps = (await repository.load(day, day)).day(day);
    expect(apps.first.app.name, 'Kindle');
    expect(apps.every((a) => a.appClass == AppClass.other), isTrue);
  });

  test('adding to the blacklist makes the app distract', () async {
    await repository.saveDay(day, [instagram, kindle]);
    final id = (await repository.load(day, day))
        .day(day)
        .firstWhere((a) => a.app.name == 'Instagram')
        .app
        .id;
    await repository.addToBlacklist(id);
    final data = await repository.load(day, day);
    expect(data.totals(day).distracts, 24);
    expect(data.totals(day).total, 56);
  });

  test('a routine link marks the app as helping', () async {
    await repository.saveDay(day, [kindle]);
    final routineId = await database.into(database.routine).insert(
          RoutineCompanion.insert(
            name: 'Read',
            priority: 2,
            weekdays: '1',
            time: const Value('07:30'),
          ),
        );
    final appId = (await repository.load(day, day)).day(day).single.app.id;
    await database.into(database.routineApp).insert(
          RoutineAppCompanion.insert(
            routineId: routineId,
            appId: appId,
            classification: 'helps',
          ),
        );
    final usage = (await repository.load(day, day)).day(day).single;
    expect(usage.appClass, AppClass.helps);
    expect(usage.routineNames, ['Read']);
  });
}
