import 'dart:ui' show FontFeature;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/section_card.dart';
import '../../data/providers/focus_providers.dart';
import '../../data/providers/routine_providers.dart';
import '../../data/repositories/focus_repository.dart';
import '../../data/repositories/routine_repository.dart';
import '../../domain/focus_rules.dart';
import '../../domain/routine_rules.dart';
import 'focus_timer.dart';

class FocusScreen extends ConsumerWidget {
  const FocusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(focusTimerProvider.select((s) => s.finished), (_, finished) {
      if (finished) _onFinished(context, ref);
    });

    final timer = ref.watch(focusTimerProvider);
    final theme = Theme.of(context);
    final records = ref.watch(todayFocusProvider).value ?? [];
    final routines = [
      for (final item in ref.watch(todayRoutinesProvider).value ?? <TodayRoutine>[])
        if (!item.status.isCompleted) item.routine,
    ];
    final totalMinutes = records
        .where((r) => r.status != FocusStatus.inProgress)
        .fold(0, (sum, r) => sum + (r.session.actualMinutes ?? 0));
    final completedToday = records
        .where((r) => r.status == FocusStatus.completed)
        .length;
    final controller = ref.read(focusTimerProvider.notifier);
    final selectedName = routines
        .where((r) => r.id == timer.routineId)
        .map((r) => r.name)
        .firstOrNull;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Text(
          'Concentración',
          style: theme.textTheme.headlineMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const Text('Pomodoro y registro'),
        const SizedBox(height: 16),
        SegmentedButton<FocusMode>(
          showSelectedIcon: false,
          segments: [
            for (final mode in FocusMode.values)
              ButtonSegment(
                value: mode,
                label: Text('${mode.label} ${mode.minutes}m'),
                enabled: !timer.active,
              ),
          ],
          selected: {timer.mode},
          onSelectionChanged: (value) => controller.select(mode: value.first),
        ),
        const SizedBox(height: 12),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [
              Row(
                children: [
                  Tag(
                    icon: Icons.timer,
                    label: timer.mode == FocusMode.rest
                        ? 'Descanso'
                        : 'Ciclo ${cycleNumber(completedToday)} de 4',
                  ),
                  const Spacer(),
                  Text(
                    timer.running
                        ? 'En curso'
                        : timer.active
                            ? 'En pausa'
                            : 'Listo',
                  ),
                ],
              ),
              _Clock(state: timer),
              if (timer.mode != FocusMode.rest) ...[
                Row(
                  children: [
                    const Expanded(child: Text('Enfoque en:')),
                    Text(timer.routineId == null ? 'Sesión libre' : 'Rutina'),
                  ],
                ),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final routine in routines)
                      ChoiceChip(
                        label: Text(routine.name),
                        selected: timer.routineId == routine.id,
                        onSelected: timer.active
                            ? null
                            : (_) => controller.select(routineId: routine.id),
                      ),
                    ChoiceChip(
                      label: const Text('Sesión libre'),
                      selected: timer.routineId == null,
                      onSelected: timer.active
                          ? null
                          : (_) => controller.select(free: true),
                    ),
                  ],
                ),
                SectionCard(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Sesión actual'),
                            Text(
                              selectedName ?? 'Sesión libre',
                              style: theme.textTheme.titleMedium,
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.menu_book),
                    ],
                  ),
                ),
              ],
              Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed:
                          timer.running ? controller.pause : controller.start,
                      icon: Icon(
                        timer.running ? Icons.pause : Icons.play_arrow,
                      ),
                      label: Text(
                        timer.running
                            ? 'Pausar'
                            : timer.active
                                ? 'Reanudar'
                                : 'Iniciar',
                      ),
                    ),
                  ),
                  if (timer.active)
                    OutlinedButton.icon(
                      onPressed: () => _confirmExit(context, ref),
                      icon: const Icon(Icons.logout),
                      label: const Text('Salir'),
                    ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // The blacklist is built in a later phase.
        const SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text('Apps limitadas ahora'),
              Text(
                'Aún no has elegido apps. Podrás hacerlo con la lista negra '
                'en Ajustes.',
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              Row(
                children: [
                  const Expanded(child: Text('Registros de hoy')),
                  Text('$totalMinutes min total'),
                ],
              ),
              if (records.isEmpty) const Text('Aún no hay sesiones hoy.'),
              for (final record in records) _RecordTile(record: record),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _confirmExit(BuildContext context, WidgetRef ref) async {
    final controller = ref.read(focusTimerProvider.notifier);
    final wasRunning = ref.read(focusTimerProvider).running;
    controller.pause();
    final leave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Salir de la sesión?'),
        content: const Text(
          'Se guardará el tiempo que llevas como sesión interrumpida. '
          'No hay castigo.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Seguir'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Salir'),
          ),
        ],
      ),
    );
    if (leave == true) {
      await controller.exit();
    } else if (wasRunning) {
      await controller.start();
    }
  }

  /// A finished focus session does not complete the routine by itself:
  /// the app asks.
  Future<void> _onFinished(BuildContext context, WidgetRef ref) async {
    final timer = ref.read(focusTimerProvider);
    final controller = ref.read(focusTimerProvider.notifier);
    final routineId = timer.routineId;
    final item = routineId == null || timer.mode == FocusMode.rest
        ? null
        : ref
            .read(todayRoutinesProvider)
            .value
            ?.where((i) => i.routine.id == routineId)
            .firstOrNull;

    final completed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          timer.mode == FocusMode.rest ? 'Descanso terminado' : '¡Sesión terminada!',
        ),
        content: Text(
          item == null
              ? 'Buen trabajo. Tómate un momento antes de seguir.'
              : '¿Completaste "${item.routine.name}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(item == null ? 'Aceptar' : 'Todavía no'),
          ),
          if (item != null)
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Sí, completada'),
            ),
        ],
      ),
    );
    if (completed == true && item != null) {
      await ref
          .read(routineRepositoryProvider)
          .setStatus(item.log.id, RoutineStatus.done);
    }
    controller.reset();
  }
}

class _Clock extends StatelessWidget {
  const _Clock({required this.state});

  final FocusTimerState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = 1 -
        state.remaining.inSeconds / state.planned.inSeconds;
    return Center(
      child: SizedBox(
        width: 200,
        height: 200,
        child: Stack(
          alignment: Alignment.center,
          children: [
            SizedBox.expand(
              child: CircularProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                strokeWidth: 8,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  formatClock(state.remaining),
                  style: theme.textTheme.displayMedium?.copyWith(
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                const Text('Restante'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RecordTile extends StatelessWidget {
  const _RecordTile({required this.record});

  final FocusRecord record;

  @override
  Widget build(BuildContext context) {
    final session = record.session;
    final status = record.status == FocusStatus.completed
        ? 'Completada'
        : 'Interrumpida';
    return SectionCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(record.routineName ?? 'Sesión libre'),
                Text('${session.startedAt.substring(11, 16)} · $status'),
              ],
            ),
          ),
          Text('${session.actualMinutes ?? 0} min'),
        ],
      ),
    );
  }
}
