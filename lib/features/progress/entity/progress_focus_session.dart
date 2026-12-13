/// A finished focus session, as Progress needs to show it. The focus module
/// provides these, so Progress does not depend on its classes.
typedef ProgressFocusSession = ({
  /// Null for a free session.
  String? routineName,
  DateTime startedAt,

  /// A 45 minute block instead of a pomodoro.
  bool isBlock,
  int minutes,
});
