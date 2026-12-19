import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../controller/routine_providers.dart';
import '../widgets/routine_detail_header.dart';
import '../widgets/routine_done_card.dart';
import '../widgets/routine_minimum_card.dart';
import '../widgets/routine_reflection_card.dart';
import '../widgets/routine_subtasks_card.dart';

/// A routine of today: subtasks, minimum version, emotion and note.
class RoutineDetailPage extends ConsumerWidget {
  const RoutineDetailPage({super.key, required this.routineId});

  final int routineId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final item = ref.watch(todayRoutineProvider(routineId));
    if (item == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Esta rutina no está programada hoy.')),
      );
    }

    final completed = item.status.isCompleted;
    final total = item.subtasks.length;

    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final circle = IconButton.styleFrom(
      backgroundColor: scheme.surfaceContainerHigh,
      foregroundColor: scheme.onSurface,
    );

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 72,
        leading: Padding(
          padding: const EdgeInsets.only(left: AppSpacing.sm),
          child: IconButton.filledTonal(
            style: circle,
            icon: const Icon(Icons.arrow_back),
            tooltip: 'Volver',
            onPressed: () => context.pop(),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Detalle de rutina', style: theme.textTheme.headlineMedium),
            Text(
              'apromixpolo',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        actions: [
          IconButton.filledTonal(
            style: circle,
            icon: const Icon(Icons.edit),
            tooltip: 'Editar',
            onPressed: () => context.push('/routines/$routineId/edit'),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      // With subtasks, the routine completes when all of them are checked.
      bottomNavigationBar: completed
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Row(
                  spacing: AppSpacing.md,
                  children: [
                    if (total == 0)
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () =>
                              ref.read(routineActionsProvider).complete(item),
                          icon: const Icon(Icons.check_circle_outline),
                          label: const Text('Completar rutina'),
                        ),
                      ),
                    if (total == 0)
                      OutlinedButton.icon(
                        onPressed: () => context.go('/focus?routine=$routineId'),
                        icon: const Icon(Icons.center_focus_strong),
                        label: const Text('Enfoque'),
                      )
                    else
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () =>
                              context.go('/focus?routine=$routineId'),
                          icon: const Icon(Icons.center_focus_strong),
                          label: const Text('Iniciar concentración'),
                        ),
                      ),
                  ],
                ),
              ),
            ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.pageMargin),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.lg,
          children: [
            RoutineDetailHeader(item: item),
            if (total > 0) RoutineSubtasksCard(item: item),
            if (completed)
              RoutineDoneCard(item: item)
            else if (item.routine.minimumVersion != null)
              RoutineMinimumCard(item: item),
            RoutineReflectionCard(item: item),
          ],
        ),
      ),
    );
  }
}
