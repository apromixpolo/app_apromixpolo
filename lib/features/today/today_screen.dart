import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/providers/routine_providers.dart';
import '../../data/repositories/routine_repository.dart';
import '../../domain/routine_rules.dart';
import '../routines/routine_labels.dart';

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
    final visible = items.where((i) => i.column == _column).toList();
    final next = _nextRoutine(items);
    int count(BoardColumn c) => items.where((i) => i.column == c).length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      children: [
        if (items.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Text(
              'No tienes rutinas para hoy.',
              textAlign: TextAlign.center,
            ),
          )
        else ...[
          Card(
            child: ListTile(
              title: Text(
                next == null
                    ? '¡Listo por hoy!'
                    : 'Sigue: ${next.routine.name}',
              ),
              subtitle: Text(
                '${count(BoardColumn.done)} de ${items.length} hechas',
              ),
              onTap: next == null ? null : () => _open(next),
            ),
          ),
          const SizedBox(height: 8),
          SegmentedButton<BoardColumn>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(
                value: BoardColumn.todo,
                label: Text('Por hacer (${count(BoardColumn.todo)})'),
              ),
              ButtonSegment(
                value: BoardColumn.inProgress,
                label: Text('En curso (${count(BoardColumn.inProgress)})'),
              ),
              ButtonSegment(
                value: BoardColumn.done,
                label: Text('Hecho (${count(BoardColumn.done)})'),
              ),
            ],
            selected: {_column},
            onSelectionChanged: (value) =>
                setState(() => _column = value.first),
          ),
          const SizedBox(height: 8),
          for (final item in visible)
            Card(
              child: ListTile(
                title: Text(item.routine.name),
                subtitle: Text(_details(item)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _open(item),
              ),
            ),
        ],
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

  String _details(TodayRoutine item) => [
        ?item.routine.time,
        'Prioridad ${priorityLabels[item.routine.priority]!.toLowerCase()}',
        if (item.subtasks.isNotEmpty)
          '${item.completedSubtasks}/${item.subtasks.length}',
        if (item.status == RoutineStatus.minimum) 'Versión mínima',
      ].join(' · ');

  void _open(TodayRoutine item) => context.push('/today/${item.routine.id}');
}
