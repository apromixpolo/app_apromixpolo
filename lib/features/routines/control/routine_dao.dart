import '../../../core/data/base_dao.dart';
import '../../../data/database/app_database.dart';

/// Access to the `routine` table. The next branch (routines-manage) adds the
/// create, update and deactivate operations here.
class RoutineDao extends BaseDao<Routine, RoutineData> {
  RoutineDao(AppDatabase db) : super(db, db.routine, db.routine.id);
}
