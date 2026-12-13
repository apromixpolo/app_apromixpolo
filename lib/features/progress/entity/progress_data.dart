import 'progress_focus_session.dart';
import 'progress_summary.dart';
import 'timeline_entry.dart';

class ProgressData {
  const ProgressData({
    required this.summary,
    required this.timeline,
    required this.focusWeek,
  });

  final ProgressSummary summary;

  /// Most recent first, at most 60.
  final List<TimelineEntry> timeline;

  /// Finished focus sessions since Monday, newest first.
  final List<ProgressFocusSession> focusWeek;

  int get focusWeekMinutes => focusWeek.fold(0, (sum, s) => sum + s.minutes);
}
