import '../../../data/database/app_database.dart';
import 'app_class.dart';

/// Minutes of use of one app on one day, with how it is classified.
class AppUsage {
  const AppUsage({
    required this.app,
    required this.minutes,
    required this.appClass,
    required this.routineNames,
  });

  final AppData app;
  final int minutes;
  final AppClass appClass;

  /// Routines that link this app as helping or distracting.
  final List<String> routineNames;

  bool get blacklisted => app.isBlacklisted == 1;
}
