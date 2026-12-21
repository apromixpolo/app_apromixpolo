/// A routine as the reminders need it.
class ReminderRoutine {
  const ReminderRoutine({
    required this.id,
    required this.name,
    required this.time,
    required this.weekdays,
    this.minimumVersion,
  });

  final int id;
  final String name;

  /// 'HH:MM'.
  final String time;

  /// 1 is Monday.
  final Set<int> weekdays;
  final String? minimumVersion;
}
