import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../controller/focus_timer_controller.dart';

String formatClock(Duration time) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(time.inMinutes)}:${two(time.inSeconds % 60)}';
}

/// The circular countdown. It is the only widget that changes every second.
class FocusClock extends ConsumerWidget {
  const FocusClock({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final remaining = ref.watch(focusRemainingProvider);
    final planned = ref.watch(
      focusTimerProvider.select((s) => s.planned),
    );
    final progress = 1 - remaining.inSeconds / planned.inSeconds;
    return RepaintBoundary(
      child: Center(
        child: SizedBox(
          width: 220,
          height: 220,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox.expand(
                child: CircularProgressIndicator(
                  value: progress.clamp(0.0, 1.0),
                  strokeWidth: 8,
                  strokeCap: StrokeCap.round,
                  backgroundColor: theme.colorScheme.surfaceContainerHighest,
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    formatClock(remaining),
                    style: AppNumbers.metric.copyWith(
                      fontSize: 44,
                      height: 1.1,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    'Restante',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
