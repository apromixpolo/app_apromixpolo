import '../control/setting_dao.dart';

/// App preferences. For now, the theme.
class SettingsService {
  SettingsService(this._dao);

  final SettingDao _dao;

  /// True when the saved theme is dark.
  Stream<bool> watchIsDark() =>
      _dao.watchSettings().map((s) => s.theme == 'dark');

  Future<void> setDark(bool dark) =>
      _dao.setTheme(dark ? 'dark' : 'light');
}
