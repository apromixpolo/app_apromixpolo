import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';
import '../../entity/progress_summary.dart';

/// Current streak, best streak and monthly consistency.
class ProgressStreakCard extends StatelessWidget {
  const ProgressStreakCard({super.key, required this.summary});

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
