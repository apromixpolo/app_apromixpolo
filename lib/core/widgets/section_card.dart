import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Rounded card used to group content, as in the design.
class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    required this.child,
    this.onTap,
    this.color,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
  });

  final Widget child;
  final VoidCallback? onTap;

  /// Overrides the card color (for highlighted cards).
  final Color? color;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Pill-shaped label with an icon. Color always comes with an icon and text.
class Tag extends StatelessWidget {
  const Tag({
    super.key,
    required this.icon,
    required this.label,
    this.mono = false,
  });

  final IconData icon;
  final String label;

  /// Uses the number font, for times and counters.
  final bool mono;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = scheme.onSecondaryContainer;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.secondaryContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.xs,
        children: [
          Icon(icon, size: 14, color: color),
          Text(
            label,
            style: (mono
                    ? AppNumbers.small
                    : Theme.of(context).textTheme.labelMedium)
                ?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
