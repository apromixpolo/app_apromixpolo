import '../../../core/data/base_dao.dart';
import '../../../data/database/app_database.dart';

/// Access to the `subtask` table.
class SubtaskDao extends BaseDao<Subtask, SubtaskData> {
  SubtaskDao(AppDatabase db) : super(db, db.subtask, db.subtask.id);
}
