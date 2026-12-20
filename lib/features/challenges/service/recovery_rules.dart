/// A recovery challenge has the level of the priority of the routine that
/// was missed: 1 low, 2 medium, 3 high.
int levelOfPriority(int priority) => priority.clamp(1, 3);

/// Low 5 minutes, medium 10 minutes, high 15 minutes.
int minutesOfLevel(int level) => switch (level) {
      1 => 5,
      2 => 10,
      _ => 15,
    };
