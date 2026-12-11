enum FocusStatus {
  inProgress('in_progress'),
  completed('completed'),
  interrupted('interrupted');

  const FocusStatus(this.value);

  /// Value stored in the database.
  final String value;

  static FocusStatus parse(String value) =>
      values.firstWhere((s) => s.value == value);
}
