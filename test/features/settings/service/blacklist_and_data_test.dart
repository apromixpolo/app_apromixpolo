import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/features/settings/control/blacklist_dao.dart';
import 'package:app_apromixpolo/features/settings/control/user_data_dao.dart';
import 'package:app_apromixpolo/features/settings/service/blacklist_service.dart';
import 'package:app_apromixpolo/features/settings/service/user_data_service.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late BlacklistService blacklist;
  late UserDataService userData;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    blacklist = BlacklistService(BlacklistDao(database));
    userData = UserDataService(UserDataDao(database));
  });
  tearDown(() => database.close());

  test('apps are added to the blacklist, ordered by name', () async {
    await blacklist.add([
      (packageName: 'com.tiktok', name: 'TikTok'),
      (packageName: 'com.instagram', name: 'Instagram'),
    ]);
    final apps = await blacklist.watchAll().first;
    expect(apps.map((a) => a.name), ['Instagram', 'TikTok']);
  });

  test('adding an app twice keeps one row', () async {
    await blacklist.add([(packageName: 'com.x', name: 'X')]);
    await blacklist.add([(packageName: 'com.x', name: 'X')]);
    expect(await blacklist.watchAll().first, hasLength(1));
  });

  test('deleting the data clears the blacklist but keeps the settings',
      () async {
    await blacklist.add([(packageName: 'com.x', name: 'X')]);
    await userData.deleteAll();
    expect(await blacklist.watchAll().first, isEmpty);
    final settings = await database.select(database.setting).get();
    expect(settings, hasLength(1));
    final challenges = await database.select(database.challenge).get();
    expect(challenges, hasLength(3));
  });
}
