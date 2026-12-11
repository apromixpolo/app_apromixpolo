import 'app_usage.dart';
import 'usage_totals.dart';

/// Everything the day view shows, already computed.
typedef UsageDaySummary = ({
  UsageTotals totals,

  /// Total minutes of the previous day.
  int before,

  /// Total minutes minus [before].
  int diff,

  /// All apps of the day, the most used first.
  List<AppUsage> apps,

  /// Minutes of the most used app (at least 1, to draw the bars).
  int longest,
  int helpsCount,
  int distractsCount,
});

/// Everything the week view shows, Monday to Sunday.
typedef UsageWeekSummary = ({
  List<UsageTotals> days,

  /// Average of the days that have data.
  int average,

  /// Highest daily total (at least 1, to draw the bars).
  int highest,
});
