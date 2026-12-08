import 'package:material_ui/material_ui.dart';

import '../../data/services/usage_service.dart';

/// Lets the user pick one of the phone's apps. Returns null if dismissed.
Future<InstalledApp?> showAppPicker(
  BuildContext context, {
  required String title,
  required List<InstalledApp> apps,
}) =>
    showModalBottomSheet<InstalledApp>(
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
                  Text(
                    widget.title,
                    style: Theme.of(context).textTheme.titleLarge,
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
                          ListTile(
                            title: Text(app.name),
                            onTap: () => Navigator.pop(context, app),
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
