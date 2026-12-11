/// An app that is paused during a focus session.
typedef BlockableApp = ({String packageName, String name});

/// A routine the user can focus on.
typedef FocusRoutine = ({int id, String name});

/// Totals of the focus sessions of one day.
typedef FocusDaySummary = ({int totalMinutes, int completedSessions});

/// Android permissions needed to pause apps during a session.
class FocusPermissions {
  const FocusPermissions({required this.usageAccess, required this.overlay});

  final bool usageAccess;
  final bool overlay;

  bool get granted => usageAccess && overlay;
}
