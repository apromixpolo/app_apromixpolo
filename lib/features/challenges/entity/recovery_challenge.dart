/// The challenge that recovers the streak after a day with a missed routine.
class RecoveryChallenge {
  const RecoveryChallenge({
    required this.assignmentId,
    required this.routineName,
    required this.priority,
    required this.title,
    required this.instruction,
    required this.dueAt,
    this.missedCount = 1,
    this.reflection,
  });

  final int assignmentId;

  /// The routine that was not completed. With several, the one with the
  /// highest priority.
  final String routineName;

  /// 1 low, 2 medium, 3 high. It sets the level of the challenge.
  final int priority;
  final String title;
  final String instruction;
  final DateTime dueAt;

  /// How many routines were missed that day. Only one challenge is given.
  final int missedCount;

  /// What the user wrote so far.
  final String? reflection;
}
