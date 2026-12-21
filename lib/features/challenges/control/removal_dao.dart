import 'package:drift/drift.dart';

import '../../../core/data/base_dao.dart';
import '../../../data/database/app_database.dart';
import '../entity/removal_challenge.dart';

/// Reads and writes the challenges that take an app out of the blacklist
/// (`challenge_assignment` of type `remove_from_blacklist`).
class RemovalDao {
  RemovalDao(this._db);

  final AppDatabase _db;

  static const _type = 'remove_from_blacklist';

  /// The pending challenge of [appId], created with the challenge of the
  /// highest level (15 minutes) if there is none. Null if the app is not in
  /// the blacklist.
  Future<RemovalChallenge?> findOrCreate(int appId, int level) => guardDb(
        'findOrCreateRemoval',
        () => _db.transaction(() async {
          final app = await (_db.select(_db.app)
                ..where((a) => a.id.equals(appId) & a.isBlacklisted.equals(1)))
              .getSingleOrNull();
          if (app == null) return null;

          final a = _db.challengeAssignment;
          var assignment = await (_db.select(a)
                ..where(
                  (t) =>
                      t.type.equals(_type) &
                      t.appId.equals(appId) &
                      t.status.equals('pending'),
                )
                ..limit(1))
              .getSingleOrNull();
          final challenge = assignment == null
              ? await (_db.select(_db.challenge)
                    ..where((c) => c.level.equals(level))
                    ..limit(1))
                  .getSingle()
              : await (_db.select(_db.challenge)
                    ..where((c) => c.id.equals(assignment!.challengeId)))
                  .getSingle();
          assignment ??= await _db.into(a).insertReturning(
                ChallengeAssignmentCompanion.insert(
                  challengeId: challenge.id,
                  type: _type,
                  appId: Value(appId),
                ),
              );
          return RemovalChallenge(
            assignmentId: assignment.id,
            appId: appId,
            appName: app.name,
            title: challenge.title,
            instruction: challenge.instruction,
            reflection: assignment.reflection,
          );
        }),
      );

  /// Completes the challenge and takes the app out of the blacklist.
  Future<void> complete(RemovalChallenge challenge, String reflection, DateTime now) =>
      guardDb(
        'completeRemoval',
        () => _db.transaction(() async {
          await (_db.update(_db.challengeAssignment)
                ..where((t) => t.id.equals(challenge.assignmentId)))
              .write(
            ChallengeAssignmentCompanion(
              reflection: Value(reflection),
              completedAt: Value(now.toIso8601String()),
              status: const Value('completed'),
            ),
          );
          await (_db.update(_db.app)..where((t) => t.id.equals(challenge.appId)))
              .write(const AppCompanion(isBlacklisted: Value(0)));
        }),
      );

  /// Cancelling has no consequences: the app stays in the blacklist.
  Future<void> cancel(int assignmentId) => guardDb(
        'cancelRemoval',
        () => (_db.update(_db.challengeAssignment)
              ..where((t) => t.id.equals(assignmentId)))
            .write(
          const ChallengeAssignmentCompanion(status: Value('cancelled')),
        ),
      );
}
