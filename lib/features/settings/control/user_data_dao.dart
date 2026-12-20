import '../../../core/data/base_dao.dart';
import '../../../data/database/app_database.dart';

/// Deletes everything the user created. The settings row and the catalog of
/// challenges stay, because the app needs them to work.
class UserDataDao {
  UserDataDao(this._db);

  final AppDatabase _db;

  /// Tables from the ones that point to others to the ones pointed at.
  static const _tables = [
    'challenge_assignment',
    'day',
    'routine_log_subtask',
    'routine_log',
    'focus_session_app',
    'focus_session',
    'routine_app',
    'subtask',
    'routine',
    'daily_usage',
    'app',
  ];

  Future<void> deleteAll() => guardDb(
        'deleteAllUserData',
        () => _db.transaction(() async {
          for (final table in _tables) {
            await _db.customStatement('DELETE FROM $table');
          }
        }),
      );
}
