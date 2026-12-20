/// A missed day of yesterday whose challenge is still open.
class PendingRecovery {
  const PendingRecovery({required this.missedCount});

  /// Routines that were not completed.
  final int missedCount;
}
