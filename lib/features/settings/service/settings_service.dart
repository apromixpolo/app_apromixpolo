import '../control/setting_dao.dart';

/// App preferences: theme, scroll notices and the shared daily limit.
class SettingsService {
  SettingsService(this._dao);

  final SettingDao _dao;

  /// Limits the user can choose for the blacklist, in minutes.
  static const dailyLimitOptions = [30, 45, 60, 90];

  /// Minutes of continuous scrolling before each notice, when turned on.
  /// A saved value of 0 means the notice is turned off.
  static const smallNoticeMinutes = 15;
  static const fullscreenNoticeMinutes = 30;

  /// True when the saved theme is dark.
  Stream<bool> watchIsDark() =>
      _dao.watchSettings().map((s) => s.theme == 'dark');

  /// Shared daily limit, in minutes, for the blacklisted apps.
  Stream<int> watchDailyLimit() =>
      _dao.watchSettings().map((s) => s.dailyLimitMinutes);

  Stream<bool> watchSmallNoticeOn() =>
      _dao.watchSettings().map((s) => s.smallNoticeMinutes > 0);

  Stream<bool> watchFullscreenNoticeOn() =>
      _dao.watchSettings().map((s) => s.fullscreenNoticeMinutes > 0);

  Stream<bool> watchRemindersOn() =>
      _dao.watchSettings().map((s) => s.remindersEnabled == 1);

  Future<void> setRemindersOn(bool on) => _dao.setRemindersEnabled(on);

  /// The welcome flow is done once the personal reason is saved. An empty
  /// reason means the user skipped writing it.
  Stream<bool> watchOnboardingDone() =>
      _dao.watchSettings().map((s) => s.personalReason != null);

  /// The reason the user wrote, if any.
  Stream<String?> watchPersonalReason() => _dao.watchSettings().map(
        (s) => (s.personalReason ?? '').isEmpty ? null : s.personalReason,
      );

  /// Ends the welcome flow. [reason] may be empty.
  Future<void> completeOnboarding(String reason) =>
      _dao.setPersonalReason(reason.trim());

  Future<void> setDark(bool dark) => _dao.setTheme(dark ? 'dark' : 'light');

  /// Only the options of [dailyLimitOptions] are accepted.
  Future<void> setDailyLimit(int minutes) {
    if (!dailyLimitOptions.contains(minutes)) {
      throw ArgumentError.value(minutes, 'minutes', 'Not an allowed limit.');
    }
    return _dao.setDailyLimit(minutes);
  }

  Future<void> setSmallNoticeOn(bool on) =>
      _dao.setSmallNotice(on ? smallNoticeMinutes : 0);

  Future<void> setFullscreenNoticeOn(bool on) =>
      _dao.setFullscreenNotice(on ? fullscreenNoticeMinutes : 0);
}
