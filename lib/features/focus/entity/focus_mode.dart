enum FocusMode {
  focus(25, 'Enfoque'),
  rest(5, 'Descanso'),
  block(45, 'Bloque');

  const FocusMode(this.minutes, this.label);

  final int minutes;
  final String label;

  /// Rests are not recorded: only focus time counts.
  bool get isRecorded => this != rest;
}
