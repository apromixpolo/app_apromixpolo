import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/features/challenges/control/removal_dao.dart';
import 'package:app_apromixpolo/features/challenges/service/removal_service.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late RemovalService service;

  Future<bool> blacklisted() async => (await database
              .customSelect('SELECT is_blacklisted AS b FROM app WHERE id = 1')
              .getSingle())
          .read<int>('b') ==
      1;

  Future<List<String>> statuses() async => [
        for (final row in await database
            .customSelect('SELECT status FROM challenge_assignment')
            .get())
          row.read<String>('status'),
      ];

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    service = RemovalService(RemovalDao(database));
    await database.customStatement(
      "INSERT INTO app (id, name, package_name, is_blacklisted) "
      "VALUES (1, 'Instagram', 'com.instagram', 1)",
    );
  });
  tearDown(() => database.close());

  test('the challenge lasts 15 minutes', () {
    expect(service.minutes, 15);
  });

  test('starting gives the challenge of the highest level', () async {
    final challenge = (await service.start(1))!;
    expect(challenge.appName, 'Instagram');
    expect(challenge.title, 'Historia de constancia');
  });

  test('starting twice reuses the pending challenge', () async {
    final first = (await service.start(1))!;
    final second = (await service.start(1))!;
    expect(second.assignmentId, first.assignmentId);
    expect(await statuses(), ['pending']);
  });

  test('an app that is not blacklisted has no challenge', () async {
    await database.customStatement('UPDATE app SET is_blacklisted = 0');
    expect(await service.start(1), isNull);
    expect(await service.start(99), isNull);
  });

  test('completing needs a reflection and keeps the app until then', () async {
    final challenge = (await service.start(1))!;
    expect(() => service.complete(challenge, '  '), throwsArgumentError);
    expect(await blacklisted(), isTrue);
  });

  test('completing removes the app from the blacklist', () async {
    final challenge = (await service.start(1))!;
    await service.complete(challenge, ' Ya no lo necesito ');
    expect(await blacklisted(), isFalse);
    expect(await statuses(), ['completed']);
  });

  test('cancelling keeps the app and has no other effect', () async {
    final challenge = (await service.start(1))!;
    await service.cancel(challenge);
    expect(await blacklisted(), isTrue);
    expect(await statuses(), ['cancelled']);
    final again = (await service.start(1))!;
    expect(again.assignmentId, isNot(challenge.assignmentId));
  });
}
