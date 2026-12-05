import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;

  setUp(() => database = AppDatabase(NativeDatabase.memory()));
  tearDown(() => database.close());

  Future<int> count(String sql) async {
    final row = await database.customSelect('SELECT COUNT(*) AS c FROM $sql')
        .getSingle();
    return row.read<int>('c');
  }

  test('creates the 13 tables with their seed data', () async {
    expect(
      await count(
        "sqlite_master WHERE type = 'table' AND name NOT LIKE 'sqlite_%'",
      ),
      13,
    );
    expect(await count('setting'), 1);
    expect(await count('challenge'), 3);
  });

  test('an automatic routine requires a time', () async {
    expect(
      database.customStatement(
        'INSERT INTO routine (name, priority, weekdays, auto_start) '
        "VALUES ('Read', 1, '1', 1)",
      ),
      throwsA(anything),
    );
  });
}
