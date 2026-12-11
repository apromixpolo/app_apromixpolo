import 'package:drift/drift.dart';

import '../../domain/progress_rules.dart';
import '../../domain/routine_rules.dart';
import '../database/app_database.dart';
import '../../features/focus/control/focus_session_dao.dart';
import '../../features/focus/entity/focus_record.dart';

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

class ProgressData {
  const ProgressData({
    required this.summary,
    required this.timeline,
    required this.focusWeek,
  });

  final ProgressSummary summary;
  final List<TimelineEntry> timeline;

  /// Finished focus sessions since Monday, newest first.
  final List<FocusRecord> focusWeek;

  int get focusWeekMinutes =>
      focusWeek.fold(0, (sum, r) => sum + (r.session.actualMinutes ?? 0));
}

class ProgressRepository {
  ProgressRepository(this._db) : _focus = FocusSessionDao(_db);

  final AppDatabase _db;
  final FocusSessionDao _focus;

  Stream<ProgressData> watch(DateTime now) => _db
      .customSelect(
        'SELECT 1',
        readsFrom: {_db.routineLog, _db.routine, _db.focusSession},
      )
      .watch()
      .asyncMap((_) => load(now));

  Future<ProgressData> load(DateTime now) async {
    final logs = await (_db.select(_db.routineLog)
          ..orderBy([
            (l) => OrderingTerm.desc(l.date),
            (l) => OrderingTerm.desc(l.id),
          ]))
        .get();
    final names = {
      for (final r in await _db.select(_db.routine).get()) r.id: r.name,
    };

    final byDate = <String, List<RoutineStatus>>{};
    for (final log in logs) {
      byDate
          .putIfAbsent(log.date, () => [])
          .add(RoutineStatus.parse(log.status));
    }

    final monday = DateTime(now.year, now.month, now.day - (now.weekday - 1));
    return ProgressData(
      summary: buildProgress(byDate, now),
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
      ].take(60).toList(),
      focusWeek: await _focus.findFrom(monday),
    );
  }
}
