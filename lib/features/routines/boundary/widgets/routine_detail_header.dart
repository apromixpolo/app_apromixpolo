import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../shared/labels.dart';
import '../../controller/routine_providers.dart';
import '../../service/routine_rules.dart';
import '../../entity/board_column.dart';
import '../../entity/routine_apps.dart';
import '../../entity/today_routine.dart';

/// Priority, time and state, the name, the reason and the linked apps.
class RoutineDetailHeader extends ConsumerWidget {
  const RoutineDetailHeader({super.key, required this.item});

  final TodayRoutine item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final routine = item.routine;
    final apps = ref.watch(routineAppsProvider(routine.id)).value ??
        const RoutineApps();
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Row(
            spacing: AppSpacing.sm,
            children: [
              Tag(icon: Icons.flag, label: priorityLabels[routine.priority]!),
              if (routine.time != null)
                Tag(
                  icon: Icons.schedule,
                  label: periodLabel(routine.time, routine.endTime)!,
                  mono: true,
                ),
              const Spacer(),
              _StateChip(column: item.column),
            ],
          ),
          Text(routine.name, style: theme.textTheme.headlineMedium),
          if (routine.reason != null)
            Text(
              'Motivo: ${routine.reason}',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          if (apps.helps.isNotEmpty || apps.distracts.isNotEmpty)
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (final app in apps.helps)
                  _AppChip(
                    app: app,
                    suffix: 'Ayuda',
                    icon: Icons.thumb_up_outlined,
                  ),
                for (final app in apps.distracts)
                  _AppChip(app: app, suffix: 'Distrae', icon: Icons.block),
              ],
            ),
        ],
      ),
    );
  }
}

class _StateChip extends StatelessWidget {
  const _StateChip({required this.column});

  final BoardColumn column;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final label = switch (column) {
      BoardColumn.todo => 'Por hacer',
      BoardColumn.inProgress => 'En curso',
      BoardColumn.done => 'Hecho',
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: scheme.onPrimaryContainer,
            ),
      ),
    );
  }
}

class _AppChip extends StatelessWidget {
  const _AppChip({
    required this.app,
    required this.suffix,
    required this.icon,
  });

  final LinkedApp app;
  final String suffix;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppShapes.field),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          AppIcon(packageName: app.packageName, name: app.name, size: 20),
          Text(
            '${app.name} · $suffix',
            style: Theme.of(context).textTheme.labelLarge,
          ),
          Icon(icon, size: 14, color: scheme.onSurfaceVariant),
        ],
      ),
    );
  }
}
