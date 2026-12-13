import '../../../shared/routine_status.dart';

/// A routine that was completed, done in its minimum version or missed.
class TimelineEntry {
  const TimelineEntry({
    required this.date,
    required this.status,
    required this.routineName,
    this.emotion,
    this.note,
  });

  final DateTime date;
  final RoutineStatus status;
  final String routineName;
  final String? emotion;
  final String? note;
}
