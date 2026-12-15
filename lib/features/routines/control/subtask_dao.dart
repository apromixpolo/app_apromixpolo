import 'package:drift/drift.dart';

import '../../../core/data/base_dao.dart';
import '../../../data/database/app_database.dart';

/// Access to the `subtask` table.
class SubtaskDao extends BaseDao<Subtask, SubtaskData> {
  SubtaskDao(AppDatabase db)
      : _db = db,
        super(db, db.subtask, db.subtask.id);

  final AppDatabase _db;

  Future<List<SubtaskData>> findByRoutine(int routineId) => runDb(
        'findByRoutine',
        () => (_db.select(_db.subtask)
              ..where((s) => s.routineId.equals(routineId))
              ..orderBy([(s) => OrderingTerm(expression: s.position)]))
            .get(),
      );

  /// Removes the subtasks of a routine that are not in [keptIds].
  Future<void> deleteExcept(int routineId, List<int> keptIds) => runDb(
        'deleteExcept',
        () => (_db.delete(_db.subtask)
              ..where(
                (s) => s.routineId.equals(routineId) & s.id.isNotIn(keptIds),
              ))
            .go(),
      );

  Future<void> createFor(int routineId, String name, int position) =>
      insert(
        SubtaskCompanion.insert(
          routineId: routineId,
          name: name,
          position: position,
        ),
      );

  Future<void> rename(int id, String name, int position) => update(
        id,
        SubtaskCompanion(name: Value(name), position: Value(position)),
      );
}
