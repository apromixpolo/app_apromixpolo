import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../entity/today_overview.dart';
import '../../entity/today_routine.dart';
import '../../service/today_rules.dart';
import 'today_next_routine_card.dart';
import 'today_ring_card.dart';
import 'today_streak_card.dart';

/// The four summary cards at the top of Today.
class TodayOverviewCards extends StatelessWidget {
  const TodayOverviewCards({
    super.key,
    required this.overview,
    required this.items,
    required this.next,
    required this.onOpen,
  });

  final TodayOverview overview;
  final List<TodayRoutine> items;
  final TodayRoutine? next;
  final void Function(TodayRoutine) onOpen;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.md,
      children: [
        _pair(
          TodayStreakCard(
            streak: overview.streak,
            recent: overview.recent,
            today: DateTime.now(),
          ),
          TodayNextRoutineCard(items: items, next: next, onOpen: onOpen),
        ),
        _pair(
          TodayRingCard(
            title: 'Concentración',
            percent: percentOf(overview.focusMinutes, focusGoalMinutes),
            minutes: overview.focusMinutes,
            label: 'Enfoque',
            detail: 'de $focusGoalMinutes min',
          ),
          TodayRingCard(
            title: 'Redes sociales',
            percent: percentOf(overview.socialMinutes, overview.dailyLimit),
            minutes: overview.socialMinutes,
            label: 'Límite',
            detail: 'de ${overview.dailyLimit} min',
          ),
        ),
      ],
    );
  }

  Widget _pair(Widget left, Widget right) => IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [Expanded(child: left), Expanded(child: right)],
        ),
      );
}

/// Card with a title row and an optional trailing icon or text.
class OverviewCardFrame extends StatelessWidget {
  const OverviewCardFrame({
    super.key,
    required this.title,
    this.trailing,
    this.onTap,
    required this.children,
  });

  final String title;
  final Widget? trailing;
  final VoidCallback? onTap;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SectionCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.sm,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              ?trailing,
            ],
          ),
          ...children,
        ],
      ),
    );
  }
}
