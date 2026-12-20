import '../control/recovery_dao.dart';
import '../entity/recovery_challenge.dart';
import 'recovery_rules.dart';

/// The recovery challenge of a missed day.
class RecoveryService {
  RecoveryService(this._dao, {DateTime Function()? clock})
      : _now = clock ?? DateTime.now;

  final RecoveryDao _dao;
  final DateTime Function() _now;

  Stream<RecoveryChallenge?> watchPending() => _dao.watchPending();

  int levelOf(RecoveryChallenge challenge) =>
      levelOfPriority(challenge.priority);

  int minutesOf(RecoveryChallenge challenge) => minutesOfLevel(levelOf(challenge));

  /// Completes the challenge. It needs a reflection. If the deadline passed,
  /// the challenge expires instead and this returns false.
  Future<bool> complete(RecoveryChallenge challenge, String reflection) async {
    final text = reflection.trim();
    if (text.isEmpty) {
      throw ArgumentError.value(reflection, 'reflection', 'Cannot be empty.');
    }
    final now = _now();
    if (now.isAfter(challenge.dueAt)) {
      await _dao.expire(challenge.assignmentId);
      return false;
    }
    await _dao.complete(challenge.assignmentId, text, now);
    return true;
  }
}
