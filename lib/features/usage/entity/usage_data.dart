import '../../../domain/routine_rules.dart';
import 'app_usage.dart';
import 'usage_totals.dart';

/// Usage per day, from daily_usage. Keys are 'YYYY-MM-DD'.
class UsageData {
  const UsageData(this.days);

  final Map<String, List<AppUsage>> days;

  /// Apps used on [date], the most used first.
  List<AppUsage> day(DateTime date) => days[dateKey(date)] ?? const [];

  UsageTotals totals(DateTime date) => day(date)
      .fold(const UsageTotals(), (sum, u) => sum.add(u.appClass, u.minutes));
}
