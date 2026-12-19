import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../entity/progress_data.dart';
import 'progress_focus_card.dart';
import 'progress_streak_card.dart';
import 'progress_week_card.dart';
import 'progress_weeks_card.dart';

/// Rendimiento tab: streak, this week, last 4 weeks and focus time.
class ProgressPerformanceView extends StatelessWidget {
  const ProgressPerformanceView({super.key, required this.data});

  final ProgressData data;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        ProgressStreakCard(summary: data.summary),
        ProgressWeekCard(summary: data.summary),
        ProgressWeeksCard(summary: data.summary),
        ProgressFocusCard(
          sessions: data.focusWeek,
          totalMinutes: data.focusWeekMinutes,
        ),
      ],
    );
  }
}
