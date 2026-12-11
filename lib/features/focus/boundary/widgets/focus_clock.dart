import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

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
                    formatClock(remaining),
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
      ),
    );
  }
}
