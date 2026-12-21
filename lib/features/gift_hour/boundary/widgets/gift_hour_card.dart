import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../controller/gift_hour_providers.dart';
import '../../entity/gift_hour_state.dart';

/// The gift hour of today: locked, ready, running or finished. It is not
/// shown on days without routines.
class GiftHourCard extends ConsumerWidget {
  const GiftHourCard({super.key});

  Future<void> _activate(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Activar la hora de regalo'),
        content: const Text(
          'Corre seguida, sin pausas, y no se puede detener. Durante la hora '
          'no habrá avisos ni contará para tu límite diario. Termina a las '
          '23:59 como máximo.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Todavía no'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Activar'),
          ),
        ],
      ),
    );
    if (confirmed == true) await ref.read(activateGiftHourProvider)();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(giftHourProvider);
    if (state.phase == GiftHourPhase.none) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final (title, subtitle) = switch (state.phase) {
      GiftHourPhase.ready => (
          'Ganaste 1 hora de regalo',
          'Actívala cuando quieras. Corre seguida, sin pausas.',
        ),
      GiftHourPhase.active => (
          'Hora de regalo activa',
          'Sin avisos y sin contar para tu límite diario.',
        ),
      GiftHourPhase.finished => (
          'Tu hora de regalo terminó',
          'Mañana puedes ganar otra cumpliendo tus rutinas.',
        ),
      _ => (
          'Hora de regalo',
          'Disponible al cumplir todas tus rutinas de hoy',
        ),
    };
    final minutes = state.remaining.inMinutes.toString().padLeft(2, '0');
    final seconds = (state.remaining.inSeconds % 60).toString().padLeft(2, '0');
    final clock = state.phase == GiftHourPhase.finished
        ? null
        : state.phase == GiftHourPhase.active
            ? '$minutes:$seconds'
            : '60:00';

    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Row(
            spacing: AppSpacing.md,
            children: [
              Icon(
                Icons.redeem,
                color: state.phase == GiftHourPhase.locked
                    ? scheme.onSurfaceVariant
                    : scheme.primary,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium),
                    Text(subtitle, style: muted),
                  ],
                ),
              ),
              if (clock != null)
                Text(
                  clock,
                  style: AppNumbers.metric.copyWith(
                    fontSize: 24,
                    color: state.isActive
                        ? scheme.primary
                        : scheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
          if (state.phase == GiftHourPhase.ready ||
              state.phase == GiftHourPhase.locked)
            FilledButton.icon(
              onPressed: state.phase == GiftHourPhase.ready
                  ? () => _activate(context, ref)
                  : null,
              icon: const Icon(Icons.play_arrow),
              label: const Text('Activar 1 hora de regalo'),
            ),
        ],
      ),
    );
  }
}
