import 'package:app_apromixpolo/core/platform/usage_service.dart';
import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/features/usage/control/usage_dao.dart';
import 'package:app_apromixpolo/features/usage/control/usage_source.dart';
import 'package:app_apromixpolo/features/usage/entity/app_class.dart';
import 'package:app_apromixpolo/features/usage/entity/usage_filter.dart';
import 'package:app_apromixpolo/features/usage/service/usage_stats_service.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late UsageStatsService repository;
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
    repository = UsageStatsService(
      dao: UsageDao(database),
      // Android is never reached: these tests only save and read.
      source: const UsageSource(UsageService()),
    );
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

  test('the day summary compares with the previous day', () async {
    final yesterday = day.subtract(const Duration(days: 1));
    await repository.saveDay(yesterday, [kindle]);
    await repository.saveDay(day, [instagram, kindle]);
    final data = await repository.load(yesterday, day);

    final summary = repository.summarizeDay(data, day);

    expect(summary.totals.total, 56);
    expect(summary.before, 32);
    expect(summary.diff, 24);
    expect(summary.longest, 32);
    expect(summary.apps.length, 2);
  });

  test('the week summary averages only the days with data', () async {
    // 2026-12-08 is a Tuesday: the week starts on 2026-12-07.
    await repository.saveDay(DateTime(2026, 12, 7), [kindle]);
    await repository.saveDay(day, [instagram, kindle]);
    final data = await repository.load(DateTime(2026, 12, 6), DateTime(2026, 12, 13));

    final summary = repository.summarizeWeek(data, day);

    expect(summary.days.length, 7);
    expect(summary.average, (32 + 56) ~/ 2);
    expect(summary.highest, 56);
  });

  test('the filter keeps only the chosen class', () async {
    await repository.saveDay(day, [instagram, kindle]);
    final id = (await repository.load(day, day))
        .day(day)
        .firstWhere((a) => a.app.name == 'Instagram')
        .app
        .id;
    await repository.addToBlacklist(id);
    final apps = (await repository.load(day, day)).day(day);

    expect(repository.filterApps(apps, UsageFilter.all).length, 2);
    expect(
      repository.filterApps(apps, UsageFilter.distracts).map((a) => a.app.name),
      ['Instagram'],
    );
    expect(repository.filterApps(apps, UsageFilter.helps), isEmpty);
  });
}
