import 'package:drift/drift.dart';

import '../../../core/data/base_dao.dart';
import '../../../data/database/app_database.dart';
import '../../../data/database/app_database_extensions.dart';

/// An app to put in the blacklist, as the phone reports it.
typedef BlacklistCandidate = ({String packageName, String name});

/// The apps marked as blacklisted in the `app` table.
class BlacklistDao {
  BlacklistDao(this._db);

  final AppDatabase _db;

  /// Blacklisted apps by name. Emits every time they change.
  Stream<List<AppData>> watchAll() => (_db.select(_db.app)
        ..where((a) => a.isBlacklisted.equals(1))
        ..orderBy([(a) => OrderingTerm.asc(a.name)]))
      .watch();

  Future<void> add(List<BlacklistCandidate> apps) => guardDb(
        'addToBlacklist',
        () => _db.transaction(() async {
          for (final candidate in apps) {
            final id = await _db.ensureApp(
              candidate.packageName,
              candidate.name,
            );
            await (_db.update(_db.app)..where((a) => a.id.equals(id)))
                .write(const AppCompanion(isBlacklisted: Value(1)));
          }
        }),
      );
}
