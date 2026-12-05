import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/providers/routine_providers.dart';
import '../../data/repositories/routine_repository.dart';
import '../../domain/routine_rules.dart';
import '../routines/routine_labels.dart';
import 'today_widgets.dart';

class TodayScreen extends ConsumerStatefulWidget {
  const TodayScreen({super.key});

  @override
  ConsumerState<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends ConsumerState<TodayScreen> {
  late final AppLifecycleListener _lifecycle;
  BoardColumn _column = BoardColumn.todo;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () => ref.invalidate(todayRoutinesProvider),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/routines/new'),
        icon: const Icon(Icons.add),
        label: const Text('Nueva rutina'),
      ),
      body: ref.watch(todayRoutinesProvider).when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, _) => Center(child: Text('Error: $error')),
            data: _content,
          ),
    );
  }

  Widget _content(List<TodayRoutine> items) {
    final theme = Theme.of(context);
    final visible = items.where((i) => i.column == _column).toList();
    int count(BoardColumn c) => items.where((i) => i.column == c).length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      children: [
        Text(
          'Hoy',
          style: theme.textTheme.headlineMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        Text(spanishDate(DateTime.now())),
        const SizedBox(height: 16),
        TodaySummary(items: items, next: _nextRoutine(items), onOpen: _open),
        const SizedBox(height: 16),
        SegmentedButton<BoardColumn>(
          showSelectedIcon: false,
          segments: [
            for (final (column, label) in const [
              (BoardColumn.todo, 'Por hacer'),
              (BoardColumn.inProgress, 'En curso'),
              (BoardColumn.done, 'Hecho'),
            ])
              ButtonSegment(
                value: column,
                label: Text('$label (${count(column)})'),
              ),
          ],
          selected: {_column},
          onSelectionChanged: (value) => setState(() => _column = value.first),
        ),
        const SizedBox(height: 12),
        if (items.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Text(
              'No tienes rutinas para hoy.',
              textAlign: TextAlign.center,
            ),
          ),
        for (final item in visible)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: RoutineCard(
              item: item,
              onOpen: () => _open(item),
              onMinimum: () => ref
                  .read(routineRepositoryProvider)
                  .setStatus(item.log.id, RoutineStatus.minimum),
            ),
          ),
        TextButton(
          onPressed: () => context.push('/routines'),
          child: const Text('Ver todas mis rutinas'),
        ),
      ],
    );
  }

  /// The next pending routine by time, or the first overdue one.
  TodayRoutine? _nextRoutine(List<TodayRoutine> items) {
    final pending = items.where((i) => !i.status.isCompleted).toList();
    if (pending.isEmpty) return null;
    final now = TimeOfDay.now();
    final time = '${now.hour.toString().padLeft(2, '0')}:'
        '${now.minute.toString().padLeft(2, '0')}';
    return pending.firstWhere(
      (i) => (i.routine.time ?? '99').compareTo(time) >= 0,
      orElse: () => pending.first,
    );
  }

  void _open(TodayRoutine item) => context.push('/today/${item.routine.id}');
}
