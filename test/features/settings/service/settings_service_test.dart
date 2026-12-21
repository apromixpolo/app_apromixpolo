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

  test('the daily limit can be changed to an allowed option', () async {
    await service.setDailyLimit(90);
    expect(await service.watchDailyLimit().first, 90);
  });

  test('a daily limit outside the options is rejected', () async {
    expect(() => service.setDailyLimit(50), throwsArgumentError);
    expect(await service.watchDailyLimit().first, 45);
  });

  test('both scroll notices are on by default and can be turned off', () async {
    expect(await service.watchSmallNoticeOn().first, isTrue);
    expect(await service.watchFullscreenNoticeOn().first, isTrue);
    await service.setSmallNoticeOn(false);
    await service.setFullscreenNoticeOn(false);
    expect(await service.watchSmallNoticeOn().first, isFalse);
    expect(await service.watchFullscreenNoticeOn().first, isFalse);
    await service.setSmallNoticeOn(true);
    expect(await service.watchSmallNoticeOn().first, isTrue);
  });

  test('the welcome flow is pending until the reason is saved', () async {
    expect(await service.watchOnboardingDone().first, isFalse);
    await service.completeOnboarding('  Quiero tiempo para mis metas  ');
    expect(await service.watchOnboardingDone().first, isTrue);
    expect(await service.watchPersonalReason().first, 'Quiero tiempo para mis metas');
  });

  test('skipping the welcome flow saves an empty reason', () async {
    await service.completeOnboarding('');
    expect(await service.watchOnboardingDone().first, isTrue);
    expect(await service.watchPersonalReason().first, isNull);
  });

  test('the routine reminders are off by default and can be turned on',
      () async {
    expect(await service.watchRemindersOn().first, isFalse);
    await service.setRemindersOn(true);
    expect(await service.watchRemindersOn().first, isTrue);
    await service.setRemindersOn(false);
    expect(await service.watchRemindersOn().first, isFalse);
  });
}
