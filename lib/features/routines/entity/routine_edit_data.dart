import '../../../data/database/app_database.dart';

/// An app linked to a routine with its classification.
typedef RoutineAppLink = ({AppData app, String classification});

/// Everything the form needs to edit a routine.
class RoutineEditData {
  const RoutineEditData(this.routine, this.subtasks, this.links);

  final RoutineData routine;
  final List<SubtaskData> subtasks;
  final List<RoutineAppLink> links;
}
