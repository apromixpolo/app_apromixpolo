import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../controller/progress_providers.dart';
import '../../controller/progress_tab_controller.dart';
import 'progress_performance_view.dart';
import 'progress_timeline_view.dart';

/// Loading, error or the chosen tab.
class ProgressBody extends ConsumerWidget {
  const ProgressBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timeline = ref.watch(progressShowTimelineProvider);
    return ref.watch(progressProvider).when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Text('Error: $error'),
          data: (data) => timeline
              ? ProgressTimelineView(entries: data.timeline)
              : ProgressPerformanceView(data: data),
        );
  }
}
