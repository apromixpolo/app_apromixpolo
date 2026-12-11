import '../control/focus_blocker.dart';
import '../control/focus_session_dao.dart';
import '../entity/focus_mode.dart';
import '../entity/focus_models.dart';
import '../entity/focus_record.dart';
import '../entity/focus_status.dart';

/// Business logic of the focus module. It talks to its own `control` classes
/// and, for everything that belongs to other modules (routines), only to the
/// functions it receives. It never imports another module.
class FocusService {
  FocusService({
    required FocusSessionDao dao,
    required FocusBlocker blocker,
    required Future<List<BlockableApp>> Function(int? routineId) blockedApps,
    required Future<String?> Function(int routineId) routineName,
    required Future<String?> Function(int routineId) todayRoutineName,
    required Future<void> Function(int routineId) completeRoutine,
  })  : _dao = dao,
        _blocker = blocker,
        _blockedApps = blockedApps,
        _routineName = routineName,
        _todayRoutineName = todayRoutineName,
        _completeRoutine = completeRoutine;

  final FocusSessionDao _dao;
  final FocusBlocker _blocker;

  /// Apps to pause for a routine (null: free session).
  final Future<List<BlockableApp>> Function(int? routineId) _blockedApps;
  final Future<String?> Function(int routineId) _routineName;

  /// Name of the routine if it is in today's list, otherwise null.
  final Future<String?> Function(int routineId) _todayRoutineName;
  final Future<void> Function(int routineId) _completeRoutine;

  /// Registers a new session. Rests are not recorded, so they return null.
  Future<int?> startSession({
    required FocusMode mode,
    required int? routineId,
    required DateTime now,
  }) async {
    if (!mode.isRecorded) return null;
    return _dao.start(
      routineId: routineId,
      plannedMinutes: mode.minutes,
      now: now,
    );
  }

  Future<void> finishSession(
    int id, {
    required FocusStatus status,
    required int actualMinutes,
    required DateTime now,
  }) =>
      _dao.finish(id, status: status, actualMinutes: actualMinutes, now: now);

  /// Sessions left open by a previous run are saved as interrupted.
  Future<void> closeStale(DateTime now) => _dao.closeStale(now);

  Stream<List<FocusRecord>> watchDay(DateTime day) => _dao.watchDay(day);

  Future<List<FocusRecord>> recordsFrom(DateTime start) =>
      _dao.findFrom(start);

  /// Total minutes and completed sessions of a list of records.
  FocusDaySummary summarize(List<FocusRecord> records) => (
        totalMinutes: records
            .where((r) => r.status != FocusStatus.inProgress)
            .fold(0, (sum, r) => sum + (r.session.actualMinutes ?? 0)),
        completedSessions:
            records.where((r) => r.status == FocusStatus.completed).length,
      );

  /// Starts the pause screen, if the routine has apps to pause.
  Future<void> startBlocking({
    required int? routineId,
    required DateTime endsAt,
  }) async {
    final apps = await _blockedApps(routineId);
    if (apps.isEmpty) return;
    final name = routineId == null ? null : await _routineName(routineId);
    await _blocker.start(
      packages: [for (final app in apps) app.packageName],
      label: name ?? '',
      endsAt: endsAt,
    );
  }

  Future<void> stopBlocking() => _blocker.stop();

  /// Permissions still missing to pause apps, or null when nothing is
  /// missing or there is nothing to pause. Without them the session still
  /// works, only without the pause screen.
  Future<FocusPermissions?> missingPermissions({
    required FocusMode mode,
    required int? routineId,
  }) async {
    if (!mode.isRecorded) return null;
    if ((await _blockedApps(routineId)).isEmpty) return null;
    final permissions = await _blocker.permissions();
    return permissions.granted ? null : permissions;
  }

  Future<void> openPermissionSettings(FocusPermissions permissions) =>
      _blocker.openSettingsFor(permissions);

  /// Name of the routine to ask about when a session ends, or null.
  Future<String?> routineToConfirm(int routineId) =>
      _todayRoutineName(routineId);

  Future<void> completeRoutine(int routineId) => _completeRoutine(routineId);
}
