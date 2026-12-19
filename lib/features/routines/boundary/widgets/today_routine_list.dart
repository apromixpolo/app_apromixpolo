import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../controller/routine_providers.dart';
import '../../controller/today_view_controller.dart';
import 'routine_card.dart';

/// The routines of the open column.
class TodayRoutineList extends ConsumerWidget {
  const TodayRoutineList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visible = ref.watch(todayVisibleRoutinesProvider);
    final actions = ref.read(routineActionsProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final item in visible)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.lg),
            child: RoutineCard(
              item: item,
              onOpen: () => context.push('/today/${item.routine.id}'),
              onMinimum: () => actions.completeMinimum(item),
            ),
          ),
      ],
    );
  }
}
