import 'package:drift/drift.dart';

import '../../../core/data/base_dao.dart';
import '../../../data/database/app_database.dart';

/// The activation time of the gift hour, kept in the `day` row.
class GiftHourDao {
  GiftHourDao(this._db);

  final AppDatabase _db;

  /// When the hour of [dayKey] was activated, or null. Emits on changes.
  Stream<DateTime?> watchStartedAt(String dayKey) => (_db.select(_db.day)
        ..where((d) => d.date.equals(dayKey)))
      .watchSingleOrNull()
      .map((d) => d?.rewardHourStartedAt == null
          ? null
          : DateTime.parse(d!.rewardHourStartedAt!));

  /// Saves the activation. The day row is created as `in_progress` if it
  /// does not exist yet. Returns false if the hour was already activated.
  Future<bool> activate(String dayKey, DateTime now) => guardDb(
        'activateGiftHour',
        () => _db.transaction(() async {
          final row = await (_db.select(_db.day)
                ..where((d) => d.date.equals(dayKey)))
              .getSingleOrNull();
          if (row?.rewardHourStartedAt != null) return false;
          final stamp = _stamp(now);
          if (row == null) {
            await _db.into(_db.day).insert(
                  DayCompanion.insert(
                    date: Value(dayKey),
                    status: const Value('in_progress'),
                    rewardHourStartedAt: Value(stamp),
                  ),
                );
          } else {
            await (_db.update(_db.day)..where((d) => d.date.equals(dayKey)))
                .write(DayCompanion(rewardHourStartedAt: Value(stamp)));
          }
          return true;
        }),
      );

  static String _stamp(DateTime t) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${t.year}-${two(t.month)}-${two(t.day)} '
        '${two(t.hour)}:${two(t.minute)}:${two(t.second)}';
  }
}
