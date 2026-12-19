import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:app_apromixpolo/features/settings/control/setting_dao.dart';
import 'package:app_apromixpolo/features/settings/service/settings_service.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late SettingsService service;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    service = SettingsService(SettingDao(database));
  });
  tearDown(() => database.close());

  test('the theme is dark by default', () async {
    expect(await service.watchIsDark().first, isTrue);
  });

  test('the theme can be switched and saved', () async {
    await service.setDark(false);
    expect(await service.watchIsDark().first, isFalse);
    await service.setDark(true);
    expect(await service.watchIsDark().first, isTrue);
  });

  test('the daily limit is 45 minutes by default', () async {
    expect(await service.watchDailyLimit().first, 45);
  });
}
