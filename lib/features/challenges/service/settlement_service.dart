import '../../../shared/date_keys.dart';
import '../control/recovery_dao.dart';
import '../control/settlement_dao.dart';
import 'recovery_rules.dart';
import 'settlement_rules.dart';

/// Settles the days that already ended: a day with all routines completed is
/// done; a day with something missed gets a recovery challenge while the
/// deadline is open and is lost when it passes.
class SettlementService {
  SettlementService(this._dao, this._recovery);

  final SettlementDao _dao;
  final RecoveryDao _recovery;

  /// Safe to call many times: each day is settled once. The routine logs
  /// of past days must already be closed (see RoutineLogService.syncDay).
  Future<void> settle(DateTime now) => _dao.inTransaction(() async {
        for (final id in await _recovery.findOverdueIds(now)) {
          await _recovery.expire(id);
        }

        final today = DateTime(now.year, now.month, now.day);
        final days = await _dao.findUnsettled(dateKey(today));
        final dates = days.keys.toList()..sort();
        for (final date in dates) {
          final verdict = judgeDay(
            days[date]!,
            day: DateTime.parse(date),
            now: now,
          );
          switch (verdict.kind) {
            case DayVerdictKind.done:
              await _dao.insertDay(date, 'done');
            case DayVerdictKind.lost:
              await _dao.insertDay(date, 'lost');
            case DayVerdictKind.challenge:
              await _dao.insertDay(date, 'pending_challenge');
              await _dao.insertRecovery(
                date: date,
                logId: verdict.logId!,
                level: levelOfPriority(verdict.priority!),
                dueAt: verdict.dueAt!,
              );
          }
        }
      });
}
