import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// One option of [PillTabs].
class PillTab<T> {
  const PillTab({required this.value, required this.label, this.icon});

  final T value;
  final String label;
  final IconData? icon;
}

/// Segmented tabs in a rounded container; the selected one is filled.
class PillTabs<T> extends StatelessWidget {
  const PillTabs({
    super.key,
    required this.tabs,
    required this.selected,
    required this.onSelected,
    this.enabled = true,
  });

  final List<PillTab<T>> tabs;
  final T selected;
  final ValueChanged<T> onSelected;

  /// When false the tabs are dimmed and ignore taps.
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          for (final tab in tabs)
            Expanded(child: _option(context, tab, tab.value == selected)),
        ],
      ),
    );
  }

  Widget _option(BuildContext context, PillTab<T> tab, bool isSelected) {
    final scheme = Theme.of(context).colorScheme;
    final color = (isSelected ? scheme.onPrimary : scheme.onSurface)
        .withValues(alpha: enabled ? 1 : 0.5);
    return Semantics(
      selected: isSelected,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: enabled ? () => onSelected(tab.value) : null,
        child: AnimatedContainer(
          duration: AppMotion.stateChange,
          curve: Curves.easeOut,
          constraints: const BoxConstraints(minHeight: 40),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          decoration: BoxDecoration(
            color: isSelected ? scheme.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              if (tab.icon != null) Icon(tab.icon, size: 18, color: color),
              Flexible(
                child: Text(
                  tab.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: color),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
