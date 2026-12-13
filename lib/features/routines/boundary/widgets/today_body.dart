import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../shared/labels.dart';
import '../../controller/routine_providers.dart';
import '../../controller/today_view_controller.dart';
import 'today_column_selector.dart';
import 'today_routine_list.dart';
import 'today_summary.dart';

/// Loading, error or the board of today.
class TodayBody extends ConsumerWidget {
  const TodayBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(todayRoutinesProvider).when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(child: Text('Error: $error')),
          data: (items) => ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            children: [
              Text(
                'Hoy',
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              Text(spanishDate(DateTime.now())),
              const SizedBox(height: 16),
              TodaySummary(
                items: items,
                next: ref.watch(todayNextRoutineProvider),
                onOpen: (item) => context.push('/today/${item.routine.id}'),
              ),
              const SizedBox(height: 16),
              const TodayColumnSelector(),
              const SizedBox(height: 12),
              if (items.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    'No tienes rutinas para hoy.',
                    textAlign: TextAlign.center,
                  ),
                ),
              const TodayRoutineList(),
              TextButton(
                onPressed: () => context.push('/routines'),
                child: const Text('Ver todas mis rutinas'),
              ),
            ],
          ),
        );
  }
}
