import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../platform/platform_providers.dart';

/// The launcher icon of an app. While it loads, or if Android cannot give
/// it, a rounded square with the first letter of the name is shown.
class AppIcon extends ConsumerWidget {
  const AppIcon({
    super.key,
    required this.packageName,
    required this.name,
    this.size = 36,
  });

  final String packageName;
  final String name;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bytes = ref.watch(appIconProvider(packageName)).value;
    final radius = BorderRadius.circular(size * 0.28);
    if (bytes != null) {
      return ClipRRect(
        borderRadius: radius,
        child: Image.memory(
          bytes,
          width: size,
          height: size,
          gaplessPlayback: true,
          excludeFromSemantics: true,
        ),
      );
    }
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: radius,
      ),
      child: Text(
        name.isEmpty ? '?' : name[0].toUpperCase(),
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontSize: size * 0.42,
            ),
      ),
    );
  }
}
