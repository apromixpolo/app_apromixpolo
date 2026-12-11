/// Business rules for focus sessions. See docs/reglas-de-negocio.md.
library;

/// Whole minutes worked. An exit within the first minute counts as zero.
int elapsedMinutes(Duration planned, Duration remaining) =>
    (planned - remaining).inMinutes.clamp(0, planned.inMinutes);

/// Position in the pomodoro cycle (1 to 4) given the focus sessions
/// already completed today.
int cycleNumber(int completedToday) => completedToday % 4 + 1;
