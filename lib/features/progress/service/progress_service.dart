import '../../../shared/routine_status.dart';
import '../control/progress_dao.dart';
import '../entity/progress_data.dart';
import '../entity/progress_focus_session.dart';
import '../entity/timeline_entry.dart';
import 'progress_rules.dart';

/// Builds what the Progress screen shows. It only reads: routine logs from
/// its own DAO and focus sessions from a function it receives, so it does
/// not import the focus module.
class ProgressService {
  ProgressService({
    required this._dao,
    required this._focusSessionsFrom,
  });

  final ProgressDao _dao;

  /// Finished focus sessions from the given day onwards, newest first.
  final Future<List<ProgressFocusSession>> Function(DateTime from)
      _focusSessionsFrom;

  /// How many entries the timeline keeps.
  static const timelineLimit = 60;

  Stream<ProgressData> watch(DateTime now) =>
      _dao.changes().asyncMap((_) => load(now));

  Future<ProgressData> load(DateTime now) async {
    final logs = await _dao.findLogs();
    final names = await _dao.findRoutineNames();
    final recovered = await _dao.findDaysWithStatus('recovered');
    final pending = await _dao.findDaysWithStatus('pending_challenge');

    final byDate = <String, List<RoutineStatus>>{};
    for (final log in logs) {
      byDate
          .putIfAbsent(log.date, () => [])
          .add(RoutineStatus.parse(log.status));
    }

    final monday = DateTime(now.year, now.month, now.day - (now.weekday - 1));
    return ProgressData(
      summary: buildProgress(
        byDate,
        now,
        recovered: recovered,
        pending: pending,
      ),
      timeline: [
        for (final log in logs)
          if (log.status != RoutineStatus.pending.name)
            TimelineEntry(
              date: DateTime.parse(log.date),
              status: RoutineStatus.parse(log.status),
              routineName: names[log.routineId] ?? '',
              emotion: log.emotion,
              note: log.note,
            ),
      ].take(timelineLimit).toList(),
      focusWeek: await _focusSessionsFrom(monday),
    );
  }
}
