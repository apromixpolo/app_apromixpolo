import 'package:drift/drift.dart';

import 'app_database.dart';

extension AppLookup on AppDatabase {
  /// Id of the app with this package, creating it or updating its name.
  Future<int> ensureApp(String packageName, String name) async {
    final existing = await (select(app)
          ..where((a) => a.packageName.equals(packageName)))
        .getSingleOrNull();
    if (existing == null) {
      return into(app).insert(
        AppCompanion.insert(name: name, packageName: packageName),
      );
    }
    if (existing.name != name) {
      await (update(app)..where((a) => a.id.equals(existing.id)))
          .write(AppCompanion(name: Value(name)));
    }
    return existing.id;
  }
}
