import 'package:material_ui/material_ui.dart';

import '../../entity/streak_day.dart';
import '../../service/today_rules.dart';
import 'today_overview_cards.dart';

/// Streak in days and a calendar of the current month, Monday to Sunday.
class TodayStreakCard extends StatelessWidget {
  const TodayStreakCard({
    super.key,
    required this.streak,
    required this.recent,
    required this.today,
  });

  final int streak;
  final List<StreakDay?> recent;

  /// Today. Days of other months are drawn lighter.
  final DateTime today;

  /// Spanish initials, Monday first. Wednesday is X to tell it from Monday.
  static const _initials = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final dates = streakGridDates(today);
    return OverviewCardFrame(
      title: 'Racha · $streak ${streak == 1 ? 'día' : 'días'}',
      trailing: Icon(
        Icons.local_fire_department,
        size: 18,
        color: scheme.secondary,
      ),
      children: [
        Semantics(
          label: 'Mes actual: racha de $streak',
          child: Column(
            spacing: 5,
            children: [
              Row(
                spacing: 5,
                children: [
                  for (final initial in _initials)
                    Expanded(
                      child: Text(
                        initial,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                ],
              ),
              for (var week = 0; week < dates.length ~/ 7; week++)
                Row(
                  spacing: 5,
                  children: [
                    for (var day = 0; day < 7; day++)
                      Expanded(child: _cell(scheme, dates[week * 7 + day])),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _cell(ColorScheme scheme, DateTime date) {
    final todayDate = DateTime(today.year, today.month, today.day);
    final daysAgo = todayDate.difference(date).inDays;
    // Days that have not happened yet have no result, but are still drawn.
    final index = recent.length - 1 - daysAgo;
    final hasResult = daysAgo >= 0 && index >= 0;
    return AspectRatio(
      aspectRatio: 1,
      child: _dot(
        scheme,
        hasResult ? recent[index] : null,
        isToday: daysAgo == 0,
        inMonth: date.month == today.month,
      ),
    );
  }

  Widget _dot(
    ColorScheme scheme,
    StreakDay? day, {
    required bool isToday,
    required bool inMonth,
  }) {
    final color = switch (day) {
      StreakDay.complete => scheme.primary,
      StreakDay.minimum => scheme.secondary,
      StreakDay.recovered => scheme.tertiary,
      StreakDay.missed => scheme.errorContainer,
      // Days of the month: light green. Days of other months: stronger green.
      null => scheme.primary.withValues(alpha: inMonth ? 0.1 : 0.28),
    };
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        border: isToday ? Border.all(color: scheme.onSurface, width: 1.5) : null,
      ),
    );
  }
}
