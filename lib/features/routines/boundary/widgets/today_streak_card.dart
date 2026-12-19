import 'package:material_ui/material_ui.dart';

import '../../entity/streak_day.dart';
import 'today_overview_cards.dart';

/// Streak in days and a grid with the last days.
class TodayStreakCard extends StatelessWidget {
  const TodayStreakCard({
    super.key,
    required this.streak,
    required this.recent,
  });

  final int streak;
  final List<StreakDay?> recent;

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
      child: _dot(scheme, recent[index], isToday: index == recent.length - 1),
    );
  }

  Widget _dot(ColorScheme scheme, StreakDay? day, {required bool isToday}) {
    final color = switch (day) {
      StreakDay.complete => scheme.primary,
      StreakDay.minimum => scheme.secondary,
      StreakDay.missed => scheme.errorContainer,
      null => scheme.surfaceContainerHighest,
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
