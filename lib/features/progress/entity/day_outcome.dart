enum DayOutcome {
  complete,
  minimum,
  missed;

  /// The minimum version keeps the streak.
  bool get counts => this != missed;
}
