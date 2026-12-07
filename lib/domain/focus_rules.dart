/// Business rules for focus sessions. See docs/reglas-de-negocio.md.
library;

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

/// Date and time as stored in the database: YYYY-MM-DD HH:MM:SS.
String dateTimeKey(DateTime time) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${time.year.toString().padLeft(4, '0')}-${two(time.month)}-'
      '${two(time.day)} ${two(time.hour)}:${two(time.minute)}:'
      '${two(time.second)}';
}

/// Whole minutes worked. An exit within the first minute counts as zero.
int elapsedMinutes(Duration planned, Duration remaining) =>
    (planned - remaining).inMinutes.clamp(0, planned.inMinutes);

/// Position in the pomodoro cycle (1 to 4) given the focus sessions
/// already completed today.
int cycleNumber(int completedToday) => completedToday % 4 + 1;

String formatClock(Duration time) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(time.inMinutes)}:${two(time.inSeconds % 60)}';
}
