import 'package:material_ui/material_ui.dart';

import '../../entity/streak_day.dart';
import 'today_overview_cards.dart';

/// Streak in days and a grid with the last days.
class TodayStreakCard extends StatelessWidget {
  const TodayStreakCard({
    super.key,
    required this.streak,
    required this.recent,
    required this.today,
  });

  final int streak;
  final List<StreakDay?> recent;

  /// Date of the last cell. Days of other months are drawn lighter.
  final DateTime today;

  static const _columns = 8;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return OverviewCardFrame(
      title: 'Racha · $streak ${streak == 1 ? 'día' : 'días'}',
      trailing: Icon(
        Icons.local_fire_department,
        size: 18,
        color: scheme.secondary,
      ),
      children: [
        Semantics(
          label: 'Últimos días: racha de $streak',
          child: Column(
            spacing: 5,
            children: [
              for (var row = 0; row * _columns < recent.length; row++)
                Row(
                  spacing: 5,
                  children: [
                    for (var col = 0; col < _columns; col++)
                      Expanded(child: _cell(scheme, row * _columns + col)),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _cell(ColorScheme scheme, int index) {
    if (index >= recent.length) return const SizedBox.shrink();
    return AspectRatio(
      aspectRatio: 1,
      child: _dot(
        scheme,
        recent[index],
        isToday: index == recent.length - 1,
        inMonth: _dateOf(index).month == today.month,
      ),
    );
  }

  DateTime _dateOf(int index) => DateTime(
        today.year,
        today.month,
        today.day - (recent.length - 1 - index),
      );

  Widget _dot(
    ColorScheme scheme,
    StreakDay? day, {
    required bool isToday,
    required bool inMonth,
  }) {
    final color = switch (day) {
      StreakDay.complete => scheme.primary,
      StreakDay.minimum => scheme.secondary,
      StreakDay.missed => scheme.errorContainer,
      // Empty days: a green tint for this month, a lighter one before it.
      null => scheme.primary.withValues(alpha: inMonth ? 0.28 : 0.1),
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
