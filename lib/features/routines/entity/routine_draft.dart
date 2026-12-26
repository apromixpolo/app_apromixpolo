class SubtaskDraft {
  const SubtaskDraft({this.id, required this.name});

  /// Null for a new subtask.
  final int? id;
  final String name;
}

class AppLinkDraft {
  const AppLinkDraft({
    required this.packageName,
    required this.name,
    required this.classification,
  });

  final String packageName;
  final String name;

  /// 'helps', 'distracts' or 'exception'.
  final String classification;
}

/// What the form sends to create or update a routine.
class RoutineDraft {
  const RoutineDraft({
    this.id,
    required this.name,
    this.reason,
    required this.priority,
    required this.weekdays,
    this.time,
    this.endTime,
    this.minimumVersion,
    this.autoStart = false,
    this.subtasks = const [],
    this.apps = const [],
  });

  final int? id;
  final String name;
  final String? reason;
  final int priority;
  final Set<int> weekdays;
  final String? time;

  /// 'HH:MM', after [time]. Optional: it makes the routine a period.
  final String? endTime;
  final String? minimumVersion;
  final bool autoStart;
  final List<SubtaskDraft> subtasks;
  final List<AppLinkDraft> apps;
}
