// Spike: temporary screen to validate usage access and overlays.
// Run with: flutter run -t lib/spike_main.dart
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

const _channel = MethodChannel('apromixpolo/spike');

void main() {
  runApp(
    MaterialApp(
      theme: ThemeData.dark(),
      home: const SpikeScreen(),
    ),
  );
}

class SpikeScreen extends StatefulWidget {
  const SpikeScreen({super.key});

  @override
  State<SpikeScreen> createState() => _SpikeScreenState();
}

class _SpikeScreenState extends State<SpikeScreen> with WidgetsBindingObserver {
  bool _usageAccess = false;
  bool _overlayPermission = false;
  List<Map<Object?, Object?>> _usage = [];
  String _message = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // Refresh when the user comes back from Android settings.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh();
  }

  Future<void> _refresh() async {
    try {
      final usageAccess =
          await _channel.invokeMethod<bool>('hasUsageAccess') ?? false;
      final overlay =
          await _channel.invokeMethod<bool>('hasOverlayPermission') ?? false;
      final usage = usageAccess
          ? await _channel.invokeListMethod<Map<Object?, Object?>>('todayUsage')
          : null;
      if (!mounted) return;
      setState(() {
        _usageAccess = usageAccess;
        _overlayPermission = overlay;
        _usage = usage ?? [];
      });
    } on PlatformException catch (e) {
      if (mounted) setState(() => _message = 'Error: ${e.message}');
    }
  }

  Future<void> _run(String method, [String message = '']) async {
    try {
      await _channel.invokeMethod<void>(method);
      if (mounted) setState(() => _message = message);
    } on PlatformException catch (e) {
      if (mounted) setState(() => _message = 'Error: ${e.message}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final ready = _usageAccess && _overlayPermission;
    return Scaffold(
      appBar: AppBar(title: const Text('Prueba de permisos')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FilledButton(
            onPressed: () => _run('openUsageSettings'),
            child: Text(
              _usageAccess ? 'Acceso a uso: activo' : 'Dar acceso a uso',
            ),
          ),
          FilledButton(
            onPressed: () => _run('openOverlaySettings'),
            child: Text(
              _overlayPermission
                  ? 'Mostrar sobre apps: activo'
                  : 'Permitir mostrar sobre apps',
            ),
          ),
          FilledButton(
            onPressed: ready
                ? () => _run('startWatching', 'Vigilando. Abre Instagram.')
                : null,
            child: const Text('Iniciar vigilancia (aviso a 1 min)'),
          ),
          OutlinedButton(
            onPressed: () => _run('stopWatching', 'Vigilancia detenida.'),
            child: const Text('Detener'),
          ),
          OutlinedButton(
            onPressed: _refresh,
            child: const Text('Actualizar uso de hoy'),
          ),
          Text(_message),
          for (final app in _usage)
            ListTile(
              title: Text('${app['name']}'),
              trailing: Text('${app['minutes']} min'),
            ),
        ],
      ),
    );
  }
}
