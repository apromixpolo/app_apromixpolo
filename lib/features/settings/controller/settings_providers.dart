import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/providers/database_provider.dart';
import '../control/setting_dao.dart';
import '../service/settings_service.dart';

final settingDaoProvider = Provider(
  (ref) => SettingDao(ref.watch(databaseProvider)),
);

final settingsServiceProvider = Provider(
  (ref) => SettingsService(ref.watch(settingDaoProvider)),
);

/// True when the saved theme is dark.
final isDarkThemeProvider = StreamProvider<bool>(
  (ref) => ref.watch(settingsServiceProvider).watchIsDark(),
);

/// Shared daily limit of the blacklisted apps, in minutes.
final dailyLimitMinutesProvider = StreamProvider<int>(
  (ref) => ref.watch(settingsServiceProvider).watchDailyLimit(),
);

final setDarkThemeProvider = Provider(
  (ref) => ref.watch(settingsServiceProvider).setDark,
);
