import 'package:app_apromixpolo/core/data/base_dao.dart';
import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Minimal DAO over the `app` table, only to exercise [BaseDao].
class _AppDao extends BaseDao<App, AppData> {
  _AppDao(AppDatabase db) : super(db, db.app, db.app.id);
}

void main() {
  late AppDatabase database;
  late _AppDao dao;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    dao = _AppDao(database);
  });
  tearDown(() => database.close());

  Future<int> add(String name) =>
      dao.insert(AppCompanion.insert(name: name, packageName: 'pkg.$name'));

  test('insert returns the id and findById reads the row', () async {
    final id = await add('a');

    final row = await dao.findById(id);

    expect(row, isNotNull);
    expect(row!.name, 'a');
    expect(row.isBlacklisted, isFalse);
  });

  test('findById returns null when the row does not exist', () async {
    expect(await dao.findById(999), isNull);
  });

  test('update changes only the given fields', () async {
    final id = await add('a');

    final found = await dao.update(id, AppCompanion(name: const Value('b')));

    expect(found, isTrue);
    final row = await dao.findById(id);
    expect(row!.name, 'b');
    expect(row.packageName, 'pkg.a');
  });

  test('update returns false when the row does not exist', () async {
    expect(await dao.update(999, AppCompanion(name: const Value('x'))), false);
  });

  test('deleteById removes the row and reports whether it existed', () async {
    final id = await add('a');

    expect(await dao.deleteById(id), isTrue);
    expect(await dao.findById(id), isNull);
    expect(await dao.deleteById(id), isFalse);
  });

  test('count returns the number of rows', () async {
    expect(await dao.count(), 0);

    await add('a');
    await add('b');

    expect(await dao.count(), 2);
  });

  test('findAll orders by id and paginates', () async {
    for (final name in ['a', 'b', 'c', 'd', 'e']) {
      await add(name);
    }

    final all = await dao.findAll();
    final page = await dao.findAll(offset: 1, limit: 2);
    final tail = await dao.findAll(offset: 3);

    expect(all.map((r) => r.name), ['a', 'b', 'c', 'd', 'e']);
    expect(page.map((r) => r.name), ['b', 'c']);
    expect(tail.map((r) => r.name), ['d', 'e']);
  });

  test('findAll rejects invalid offset and limit', () {
    expect(() => dao.findAll(offset: -1), throwsArgumentError);
    expect(() => dao.findAll(limit: 0), throwsArgumentError);
  });

  test('database errors become DaoException with the cause', () async {
    await add('a');

    // package_name is UNIQUE, so inserting the same one again must fail.
    expect(
      () => dao.insert(
        AppCompanion.insert(name: 'other', packageName: 'pkg.a'),
      ),
      throwsA(
        isA<DaoException>().having((e) => e.cause, 'cause', isNotNull),
      ),
    );
  });

  test('watchAll emits again when the table changes', () async {
    final emissions = dao.watchAll().map((rows) => rows.length);

    final done = expectLater(emissions, emitsInOrder([0, 1]));
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await add('a');
    await done;
  });
}
