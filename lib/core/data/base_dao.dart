import 'package:drift/drift.dart';

/// Single error type for the data layer. Keeps the original cause so the
/// layers above never depend on database-specific exceptions.
class DaoException implements Exception {
  DaoException(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() =>
      'DaoException: $message${cause != null ? ' (cause: $cause)' : ''}';
}

/// Base class for the DAOs of tables that have an integer `id` column.
///
/// It gives every module the common CRUD operations. Each module extends it
/// and adds its own queries. Tables with a composite key do not use it.
///
/// Example:
/// ```dart
/// class AppDao extends BaseDao<App, AppData> {
///   AppDao(AppDatabase db) : super(db, db.app, db.app.id);
/// }
/// ```
abstract class BaseDao<T extends Table, D> {
  BaseDao(this.db, this.table, this.idColumn);

  final GeneratedDatabase db;
  final TableInfo<T, D> table;
  final GeneratedColumn<int> idColumn;

  /// Returns a page of rows ordered by id.
  ///
  /// [offset] must be >= 0 and, if given, [limit] must be > 0.
  Future<List<D>> findAll({int offset = 0, int? limit}) {
    if (offset < 0) {
      throw ArgumentError('offset must not be negative.');
    }
    if (limit != null && limit <= 0) {
      throw ArgumentError('limit must be greater than 0.');
    }
    return runDb('findAll', () {
      final query = db.select(table)
        ..orderBy([(_) => OrderingTerm.asc(idColumn)]);
      // SQLite needs a LIMIT to use an OFFSET; -1 means "no limit".
      if (limit != null || offset > 0) {
        query.limit(limit ?? -1, offset: offset);
      }
      return query.get();
    });
  }

  /// Returns the row with [id], or null if it does not exist.
  Future<D?> findById(int id) {
    return runDb(
      'findById',
      () => (db.select(table)..where((_) => idColumn.equals(id)))
          .getSingleOrNull(),
    );
  }

  /// Inserts a row and returns its new id.
  Future<int> insert(Insertable<D> entry) {
    return runDb('insert', () => db.into(table).insert(entry));
  }

  /// Updates the row with [id] with the fields set in [changes].
  /// Returns true if the row existed.
  Future<bool> update(int id, Insertable<D> changes) {
    return runDb('update', () async {
      final rows = await (db.update(table)..where((_) => idColumn.equals(id)))
          .write(changes);
      return rows > 0;
    });
  }

  /// Deletes the row with [id]. Returns true if the row existed.
  Future<bool> deleteById(int id) {
    return runDb('deleteById', () async {
      final rows =
          await (db.delete(table)..where((_) => idColumn.equals(id))).go();
      return rows > 0;
    });
  }

  /// Number of rows in the table.
  Future<int> count() {
    return runDb('count', () {
      final total = countAll();
      final query = db.selectOnly(table)..addColumns([total]);
      return query.map((row) => row.read(total)!).getSingle();
    });
  }

  /// Emits all rows, ordered by id, every time the table changes.
  Stream<List<D>> watchAll() {
    return (db.select(table)..orderBy([(_) => OrderingTerm.asc(idColumn)]))
        .watch();
  }

  /// Runs a database operation and turns any failure into a [DaoException],
  /// keeping the original stack trace for debugging. Subclasses use it for
  /// their own queries so every DAO reports errors the same way.
  Future<R> runDb<R>(String operation, Future<R> Function() action) =>
      guardDb(operation, action);
}

/// Same as [BaseDao.runDb], for DAOs of tables without an integer `id`
/// that cannot extend [BaseDao].
Future<R> guardDb<R>(String operation, Future<R> Function() action) async {
  try {
    return await action();
  } on DaoException {
    rethrow;
  } catch (error, stackTrace) {
    Error.throwWithStackTrace(
      DaoException('Database error in $operation', error),
      stackTrace,
    );
  }
}
