enum DayOutcome {
  complete,
  minimum,

  /// A missed day that was recovered with a challenge.
  recovered,
  missed;

  /// The minimum version and a recovered day keep the streak.
  bool get counts => this != missed;
}
