import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

@DriftDatabase(include: {'schema.drift'})
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'apromixpolo'));

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (migrator) async {
          await migrator.createAll();
          await _seed();
        },
        onUpgrade: (migrator, from, to) async {
          if (from < 2) {
            await migrator.addColumn(routineLog, routineLog.note);
          }
          if (from < 3) {
            await migrator.addColumn(setting, setting.remindersEnabled);
          }
          if (from < 4) {
            await migrator.addColumn(routine, routine.endTime);
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  /// Initial rows. Challenge texts are shown to the user, so they are Spanish.
  Future<void> _seed() async {
    await customStatement('INSERT INTO setting (id) VALUES (1)');
    await customStatement('''
      INSERT INTO challenge (title, instruction, level) VALUES
        ('Qué te lo impidió', 'Escribe qué te frenó y cómo lo harás más fácil.', 1),
        ('Aprende sobre hábitos', 'Lee sobre hábitos y anota una idea que aplicarás.', 2),
        ('Historia de constancia', 'Investiga una historia de constancia y decide qué cambiarás mañana.', 3)
    ''');
  }
}
