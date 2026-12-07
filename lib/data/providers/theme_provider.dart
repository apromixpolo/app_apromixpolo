import 'package:app_apromixpolo/data/database/app_database.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'database_provider.dart';

/// True when the saved theme is dark.
final isDarkThemeProvider = StreamProvider<bool>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.setting).watchSingle().map((s) => s.theme == 'dark');
});

final setDarkThemeProvider = Provider((ref) {
  final db = ref.watch(databaseProvider);
  return (bool dark) => db.update(db.setting).write(
        SettingCompanion(theme: Value(dark ? 'dark' : 'light')),
      );
});
