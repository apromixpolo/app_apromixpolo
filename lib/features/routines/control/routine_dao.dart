import 'package:drift/drift.dart';

import '../../../core/data/base_dao.dart';
import '../../../data/database/app_database.dart';

/// Access to the `routine` table.
class RoutineDao extends BaseDao<Routine, RoutineData> {
  RoutineDao(AppDatabase db)
      : _db = db,
        super(db, db.routine, db.routine.id);

  final AppDatabase _db;

  /// Runs [action] in one transaction. Other DAOs of the same database that
  /// run inside it join the transaction.
  Future<T> inTransaction<T>(Future<T> Function() action) =>
      runDb('transaction', () => _db.transaction(action));

  /// Active routines ordered by name, every time they change.
  Stream<List<RoutineData>> watchActive() => (_db.select(_db.routine)
        ..where((r) => r.isActive.equals(1))
        ..orderBy([(r) => OrderingTerm(expression: r.name)]))
      .watch();

  /// Routines are never deleted, so their history is kept.
  Future<void> deactivate(int id) =>
      update(id, const RoutineCompanion(isActive: Value(0)));
}
