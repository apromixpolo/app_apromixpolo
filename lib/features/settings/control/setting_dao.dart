import 'package:drift/drift.dart';

import '../../../core/data/base_dao.dart';
import '../../../data/database/app_database.dart';

/// Access to the `setting` table, which always has one row with id 1.
class SettingDao extends BaseDao<Setting, SettingData> {
  SettingDao(AppDatabase db)
      : _db = db,
        super(db, db.setting, db.setting.id);

  static const rowId = 1;

  final AppDatabase _db;

  /// Emits the settings row every time it changes.
  Stream<SettingData> watchSettings() => _db.select(_db.setting).watchSingle();

  Future<bool> setTheme(String theme) =>
      update(rowId, SettingCompanion(theme: Value(theme)));
}
