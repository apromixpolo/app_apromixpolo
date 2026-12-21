import '../control/removal_dao.dart';
import '../entity/removal_challenge.dart';
import 'recovery_rules.dart';

/// Taking an app out of the blacklist needs the 15 minute challenge. It
/// does not affect or recover the streak.
class RemovalService {
  RemovalService(this._dao, {DateTime Function()? clock})
      : _now = clock ?? DateTime.now;

  final RemovalDao _dao;
  final DateTime Function() _now;

  /// Minutes of the challenge: always the highest level.
  static const level = 3;
  int get minutes => minutesOfLevel(level);

  /// Opens the challenge for [appId], or null if it is not blacklisted.
  Future<RemovalChallenge?> start(int appId) =>
      _dao.findOrCreate(appId, level);

  /// Completes it with a reflection and removes the app from the blacklist.
  Future<void> complete(RemovalChallenge challenge, String reflection) {
    final text = reflection.trim();
    if (text.isEmpty) {
      throw ArgumentError.value(reflection, 'reflection', 'Cannot be empty.');
    }
    return _dao.complete(challenge, text, _now());
  }

  Future<void> cancel(RemovalChallenge challenge) =>
      _dao.cancel(challenge.assignmentId);
}
