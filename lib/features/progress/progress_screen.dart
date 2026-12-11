import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/section_card.dart';
import '../../data/providers/progress_providers.dart';
import '../../data/repositories/progress_repository.dart';
import '../focus/entity/focus_mode.dart';
import '../../domain/progress_rules.dart';
import '../../domain/routine_rules.dart';
import '../routines/routine_labels.dart';

class ProgressScreen extends ConsumerStatefulWidget {
  const ProgressScreen({super.key});

  @override
  ConsumerState<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends ConsumerState<ProgressScreen> {
  bool _timeline = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final data = ref.watch(progressProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Text(
          'Progreso',
          style: theme.textTheme.headlineMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const Text('Constancia y línea de tiempo'),
        const SizedBox(height: 16),
        SegmentedButton<bool>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(
              value: false,
              icon: Icon(Icons.bar_chart),
              label: Text('Rendimiento'),
            ),
            ButtonSegment(
              value: true,
              icon: Icon(Icons.timeline),
              label: Text('Línea de tiempo'),
            ),
          ],
          selected: {_timeline},
          onSelectionChanged: (value) =>
              setState(() => _timeline = value.first),
        ),
        const SizedBox(height: 12),
        ...data.when(
          loading: () => [const Center(child: CircularProgressIndicator())],
          error: (error, _) => [Text('Error: $error')],
          data: (data) => _timeline
              ? _timelineView(data)
              : [
                  _StreakCard(summary: data.summary),
                  const SizedBox(height: 12),
                  _WeekCard(summary: data.summary),
                  const SizedBox(height: 12),
                  _WeeksCard(summary: data.summary),
                  const SizedBox(height: 12),
                  _FocusCard(data: data),
                ],
        ),
      ],
    );
  }

  List<Widget> _timelineView(ProgressData data) {
    if (data.timeline.isEmpty) {
      return [
        const Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Aquí aparecerán tus rutinas cumplidas y no cumplidas.',
            textAlign: TextAlign.center,
          ),
        ),
      ];
    }
    final now = DateTime.now();
    return [
      for (final entry in data.timeline)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _TimelineTile(entry: entry, now: now),
        ),
    ];
  }
}

class _StreakCard extends StatelessWidget {
  const _StreakCard({required this.summary});

  final ProgressSummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final days = summary.currentStreak;
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Racha de constancia'),
                    Text(
                      '$days ${days == 1 ? 'día' : 'días'}',
                      style: theme.textTheme.headlineMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
              CircleAvatar(
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Icon(
                  Icons.local_fire_department,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
            ],
          ),
          Text(
            summary.monthTotal == 0
                ? 'Aún no hay días con rutinas.'
                : '${summary.monthDone} de ${summary.monthTotal} días '
                    'cumplidos. La versión mínima cuenta.',
          ),
          const Divider(),
          Row(
            children: [
              Expanded(
                child: _Figure('Mejor racha', '${summary.bestStreak} días'),
              ),
              Expanded(
                child: _Figure(
                  'Constancia mensual',
                  '${summary.monthPercent}%',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Figure extends StatelessWidget {
  const _Figure(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label),
          Text(value, style: Theme.of(context).textTheme.titleLarge),
        ],
      );
}

class _WeekCard extends StatelessWidget {
  const _WeekCard({required this.summary});

  final ProgressSummary summary;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const barHeight = 96.0;
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Row(
            children: [
              const Expanded(child: Text('Esta semana')),
              Text('${summary.weekDone}/${summary.weekTotal} días'),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: 8,
            children: [
              for (final (index, outcome) in summary.week.indexed)
                Expanded(
                  child: Semantics(
                    label: '${weekdayLabels[index + 1]}: ${switch (outcome) {
                      DayOutcome.complete => 'completa',
                      DayOutcome.minimum => 'versión mínima',
                      DayOutcome.missed => 'no cumplida',
                      null => 'sin datos',
                    }}',
                    child: Column(
                      spacing: 4,
                      children: [
                        SizedBox(
                          height: barHeight,
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              height: barHeight *
                                  switch (outcome) {
                                    DayOutcome.complete => 1.0,
                                    DayOutcome.minimum => 0.65,
                                    _ => 0.12,
                                  },
                              decoration: BoxDecoration(
                                color: switch (outcome) {
                                  DayOutcome.complete => scheme.primary,
                                  DayOutcome.minimum =>
                                    scheme.primaryContainer,
                                  _ => scheme.surfaceContainerHighest,
                                },
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                        Text(weekdayLabels[index + 1]!),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const Wrap(
            spacing: 16,
            children: [
              Text('● Completa'),
              Text('◐ Mínima'),
              Text('▁ Sin cumplir o sin datos'),
            ],
          ),
        ],
      ),
    );
  }
}

class _WeeksCard extends StatelessWidget {
  const _WeeksCard({required this.summary});

  final ProgressSummary summary;

  @override
  Widget build(BuildContext context) {
    final trend = summary.trend;
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(
            children: [
              const Expanded(child: Text('Últimas 4 semanas')),
              if (trend != null) Text('Tendencia ${trend >= 0 ? '+' : ''}$trend%'),
            ],
          ),
          for (final (index, value) in summary.weeks.indexed)
            Row(
              spacing: 12,
              children: [
                Text('Sem ${index + 1}'),
                Expanded(child: LinearProgressIndicator(value: value ?? 0)),
                SizedBox(
                  width: 40,
                  child: Text(
                    value == null ? '—' : '${(value * 100).round()}%',
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _FocusCard extends StatelessWidget {
  const _FocusCard({required this.data});

  final ProgressData data;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(
            children: [
              const Expanded(child: Text('Tracker de concentración')),
              Text('${formatMinutes(data.focusWeekMinutes)} sem'),
            ],
          ),
          if (data.focusWeek.isEmpty)
            const Text('Aún no hay sesiones esta semana.'),
          for (final record in data.focusWeek.take(3))
            SectionCard(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(record.routineName ?? 'Sesión libre'),
                        Text(
                          '${relativeDate(DateTime.parse(record.session.startedAt), now)}'
                          ' · ${record.session.startedAt.substring(11, 16)}'
                          ' · ${record.session.plannedMinutes == FocusMode.block.minutes ? 'Bloque' : 'Pomodoro'}',
                        ),
                      ],
                    ),
                  ),
                  Text('${record.session.actualMinutes ?? 0} min'),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _TimelineTile extends StatelessWidget {
  const _TimelineTile({required this.entry, required this.now});

  final TimelineEntry entry;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (icon, title) = switch (entry.status) {
      RoutineStatus.done => (Icons.check_circle, 'Cumplida'),
      RoutineStatus.minimum => (Icons.bolt, 'Versión mínima'),
      _ => (Icons.cancel_outlined, 'No cumplida'),
    };
    final detail = entry.note ??
        (entry.emotion == null ? null : 'Emoción registrada: ${entry.emotion}.');
    return SectionCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(title)),
                    Text(relativeDate(entry.date, now)),
                  ],
                ),
                Text(entry.routineName, style: theme.textTheme.titleMedium),
                if (detail != null) Text(detail),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
