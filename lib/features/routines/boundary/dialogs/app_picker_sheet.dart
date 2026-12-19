import 'package:material_ui/material_ui.dart';

import '../../../../core/platform/usage_service.dart';
import '../../../../core/theme/app_theme.dart';

/// Lets the user pick several of the phone's apps. Returns null if
/// dismissed.
Future<List<InstalledApp>?> showAppPicker(
  BuildContext context, {
  required String title,
  String? subtitle,
  required List<InstalledApp> apps,
}) => showModalBottomSheet<List<InstalledApp>>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  backgroundColor: Theme.of(context).colorScheme.surfaceContainerHigh,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(AppShapes.xl)),
  ),
  builder: (context) => _AppPicker(title: title, subtitle: subtitle, apps: apps),
);

class _AppPicker extends StatefulWidget {
  const _AppPicker({required this.title, this.subtitle, required this.apps});

  final String title;
  final String? subtitle;
  final List<InstalledApp> apps;

  @override
  State<_AppPicker> createState() => _AppPickerState();
}

class _AppPickerState extends State<_AppPicker> {
  String _query = '';
  final Set<String> _selected = {};

  void _toggle(String packageName) => setState(
    () => _selected.contains(packageName)
        ? _selected.remove(packageName)
        : _selected.add(packageName),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final shown = widget.apps
        .where((a) => a.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.78,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageMargin,
                0,
                AppSpacing.pageMargin,
                AppSpacing.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.md,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.title, style: theme.textTheme.headlineMedium),
                      if (widget.subtitle != null)
                        Text(
                          widget.subtitle!,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                  TextField(
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: 'Buscar app',
                    ),
                    onChanged: (value) => setState(() => _query = value),
                  ),
                ],
              ),
            ),
            Expanded(
              child: shown.isEmpty
                  ? Center(
                      child: Text(
                        'No encontré apps con ese nombre.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.pageMargin,
                      ),
                      itemCount: shown.length,
                      itemBuilder: (context, index) => _AppRow(
                        app: shown[index],
                        selected: _selected.contains(shown[index].packageName),
                        onTap: () => _toggle(shown[index].packageName),
                      ),
                    ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _selected.isEmpty
                        ? null
                        : () => Navigator.pop(context, [
                            for (final app in widget.apps)
                              if (_selected.contains(app.packageName)) app,
                          ]),
                    icon: const Icon(Icons.check),
                    label: Text(
                      _selected.isEmpty
                          ? 'Elige al menos una app'
                          : 'Añadir (${_selected.length})',
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One app: a letter avatar, its name and a round check.
class _AppRow extends StatelessWidget {
  const _AppRow({
    required this.app,
    required this.selected,
    required this.onTap,
  });

  final InstalledApp app;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Semantics(
        selected: selected,
        button: true,
        child: Material(
          color: selected ? scheme.primaryContainer : scheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppShapes.field),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Container(
              constraints: const BoxConstraints(minHeight: 56),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppShapes.field),
                border: Border.all(
                  color: selected
                      ? scheme.primary
                      : scheme.outlineVariant.withValues(alpha: 0.4),
                ),
              ),
              child: Row(
                spacing: AppSpacing.md,
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: scheme.surfaceContainerHighest,
                    child: Text(
                      app.name.isEmpty ? '?' : app.name[0].toUpperCase(),
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      app.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: selected ? scheme.onPrimaryContainer : null,
                      ),
                    ),
                  ),
                  AnimatedContainer(
                    duration: AppMotion.stateChange,
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: selected ? scheme.primary : Colors.transparent,
                      border: Border.all(
                        color: selected ? scheme.primary : scheme.outline,
                        width: 1.5,
                      ),
                    ),
                    child: selected
                        ? Icon(Icons.check, size: 16, color: scheme.onPrimary)
                        : null,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
