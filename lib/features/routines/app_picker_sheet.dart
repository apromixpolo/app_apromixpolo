import 'package:material_ui/material_ui.dart';

import '../../data/services/usage_service.dart';

/// Lets the user pick several of the phone's apps. Returns null if
/// dismissed.
Future<List<InstalledApp>?> showAppPicker(
  BuildContext context, {
  required String title,
  required List<InstalledApp> apps,
}) =>
    showModalBottomSheet<List<InstalledApp>>(
      context: context,
      isScrollControlled: true,
      builder: (context) => _AppPicker(title: title, apps: apps),
    );

class _AppPicker extends StatefulWidget {
  const _AppPicker({required this.title, required this.apps});

  final String title;
  final List<InstalledApp> apps;

  @override
  State<_AppPicker> createState() => _AppPickerState();
}

class _AppPickerState extends State<_AppPicker> {
  String _query = '';
  final Set<String> _selected = {};

  @override
  Widget build(BuildContext context) {
    final shown = widget.apps
        .where((a) => a.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.7,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 12,
                children: [
                  Row(
                    spacing: 8,
                    children: [
                      Expanded(
                        child: Text(
                          widget.title,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      FilledButton(
                        onPressed: _selected.isEmpty
                            ? null
                            : () => Navigator.pop(context, [
                                  for (final app in widget.apps)
                                    if (_selected.contains(app.packageName))
                                      app,
                                ]),
                        child: Text(
                          _selected.isEmpty
                              ? 'Agregar'
                              : 'Agregar (${_selected.length})',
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
                  ? const Center(child: Text('No encontré apps para mostrar.'))
                  : ListView(
                      children: [
                        for (final app in shown)
                          CheckboxListTile(
                            controlAffinity: ListTileControlAffinity.leading,
                            title: Text(app.name),
                            value: _selected.contains(app.packageName),
                            onChanged: (checked) => setState(
                              () => checked ?? false
                                  ? _selected.add(app.packageName)
                                  : _selected.remove(app.packageName),
                            ),
                          ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
