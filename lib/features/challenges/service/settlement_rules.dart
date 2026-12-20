/// A routine log of a closed day, as the settlement needs it.
typedef ClosedLog = ({int logId, String status, int priority});

/// What happens to a closed day.
enum DayVerdictKind {
  /// Every routine was completed.
  done,

  /// Something was missed and the deadline of the challenge is still open.
  challenge,

  /// Something was missed and the deadline already passed.
  lost,
}

class DayVerdict {
  const DayVerdict(this.kind, {this.logId, this.priority, this.dueAt});

  final DayVerdictKind kind;

  /// For a challenge: the log of the missed routine with the highest priority.
  final int? logId;
  final int? priority;
  final DateTime? dueAt;
}

/// The deadline of the challenge of [day]: 11:59 p. m. of the next day.
DateTime challengeDeadline(DateTime day) =>
    DateTime(day.year, day.month, day.day + 1, 23, 59);

/// Decides a closed [day] from its logs. If several routines were missed,
/// one challenge is given: the one of the highest priority (the oldest log
/// wins a tie). See docs/reglas-de-negocio.md.
DayVerdict judgeDay(List<ClosedLog> logs, {
  required DateTime day,
  required DateTime now,
}) {
  final missed = [
    for (final log in logs)
      if (log.status == 'missed' || log.status == 'pending') log,
  ];
  if (missed.isEmpty) return const DayVerdict(DayVerdictKind.done);

  final due = challengeDeadline(day);
  if (now.isAfter(due)) return const DayVerdict(DayVerdictKind.lost);

  final top = missed.reduce(
    (best, log) => log.priority > best.priority ||
            (log.priority == best.priority && log.logId < best.logId)
        ? log
        : best,
  );
  return DayVerdict(
    DayVerdictKind.challenge,
    logId: top.logId,
    priority: top.priority,
    dueAt: due,
  );
}
