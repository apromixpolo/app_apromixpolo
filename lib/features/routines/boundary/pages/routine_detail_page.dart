import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle de rutina'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Editar',
            onPressed: () => context.push('/routines/$routineId/edit'),
          ),
        ],
      ),
      // With subtasks, the routine completes when all of them are checked.
      bottomNavigationBar: !completed && total == 0
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () =>
                        ref.read(routineActionsProvider).complete(item),
                    icon: const Icon(Icons.check_circle),
                    label: const Text('Completar rutina'),
                  ),
                ),
              ),
            )
          : null,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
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
