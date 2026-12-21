import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/platform/platform_providers.dart';
import '../../../data/providers/database_provider.dart';
import '../../../core/platform/platform_providers.dart' show notificationGatewayProvider;
import '../control/blacklist_dao.dart';
import '../control/setting_dao.dart';
import '../control/user_data_dao.dart';
import '../service/blacklist_service.dart';
import '../service/permissions_service.dart';
import '../service/settings_service.dart';
import '../service/user_data_service.dart';

final settingDaoProvider = Provider(
  (ref) => SettingDao(ref.watch(databaseProvider)),
);

final settingsServiceProvider = Provider(
  (ref) => SettingsService(ref.watch(settingDaoProvider)),
);

final blacklistServiceProvider = Provider(
  (ref) => BlacklistService(BlacklistDao(ref.watch(databaseProvider))),
);

final userDataServiceProvider = Provider(
  (ref) => UserDataService(UserDataDao(ref.watch(databaseProvider))),
);

final permissionsServiceProvider = Provider(
  (ref) => PermissionsService(ref.watch(usageServiceProvider)),
);

/// True when the saved theme is dark.
final isDarkThemeProvider = StreamProvider<bool>(
  (ref) => ref.watch(settingsServiceProvider).watchIsDark(),
);

/// Shared daily limit of the blacklisted apps, in minutes.
final dailyLimitMinutesProvider = StreamProvider<int>(
  (ref) => ref.watch(settingsServiceProvider).watchDailyLimit(),
);

final smallNoticeOnProvider = StreamProvider<bool>(
  (ref) => ref.watch(settingsServiceProvider).watchSmallNoticeOn(),
);

final fullscreenNoticeOnProvider = StreamProvider<bool>(
  (ref) => ref.watch(settingsServiceProvider).watchFullscreenNoticeOn(),
);

final remindersOnProvider = StreamProvider<bool>(
  (ref) => ref.watch(settingsServiceProvider).watchRemindersOn(),
);

/// Turns the routine reminders on or off. Turning them on asks for the
/// notification permission first: it returns false, and they stay off, if
/// the user does not allow it.
final setRemindersProvider = Provider((ref) {
  return (bool on) async {
    final settings = ref.read(settingsServiceProvider);
    if (on) {
      final granted =
          await ref.read(notificationGatewayProvider).requestPermission();
      if (!granted) {
        await settings.setRemindersOn(false);
        return false;
      }
    }
    await settings.setRemindersOn(on);
    return true;
  };
});

final blacklistedAppsProvider = StreamProvider(
  (ref) => ref.watch(blacklistServiceProvider).watchAll(),
);

/// Invalidate it when the app resumes: the user grants permissions in
/// Android settings and comes back.
final permissionsProvider = FutureProvider<PermissionsState>(
  (ref) => ref.watch(permissionsServiceProvider).read(),
);

/// Null while it is being read.
final onboardingDoneProvider = StreamProvider<bool>(
  (ref) => ref.watch(settingsServiceProvider).watchOnboardingDone(),
);

final setDarkThemeProvider = Provider(
  (ref) => ref.watch(settingsServiceProvider).setDark,
);
