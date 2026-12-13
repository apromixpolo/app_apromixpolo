/// Status of a routine on a given day. Shared because routines, focus,
/// progress and usage all read it.
enum RoutineStatus {
  pending,
  done,
  minimum,
  missed;

  static RoutineStatus parse(String value) => values.byName(value);

  bool get isCompleted => this == done || this == minimum;
}
