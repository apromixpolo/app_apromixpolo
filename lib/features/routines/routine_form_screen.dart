import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/section_card.dart';
import '../../data/database/app_database.dart';
import '../../data/providers/routine_providers.dart';
import '../../data/providers/usage_providers.dart';
import '../../data/repositories/routine_repository.dart';
import '../../data/services/usage_service.dart';
import '../../domain/routine_rules.dart';
import 'app_picker_sheet.dart';
import 'routine_labels.dart';

class _SubtaskField {
  _SubtaskField({this.id, String name = ''})
      : controller = TextEditingController(text: name);

  final int? id;
  final TextEditingController controller;
}

class RoutineFormScreen extends ConsumerStatefulWidget {
  const RoutineFormScreen({super.key, this.routineId});

  /// Null when creating a routine.
  final int? routineId;

  @override
  ConsumerState<RoutineFormScreen> createState() => _RoutineFormScreenState();
}

class _RoutineFormScreenState extends ConsumerState<RoutineFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _reason = TextEditingController();
  final _minimum = TextEditingController();
  final List<_SubtaskField> _subtasks = [];
  Set<int> _weekdays = {1, 2, 3, 4, 5};
  int _priority = 2;
  String? _time;
  bool _autoStart = false;
  bool _loading = false;
  bool _saving = false;
  final Map<String, InstalledApp> _helps = {};
  final Map<String, InstalledApp> _distracts = {};
  final Set<String> _exceptions = {};
  String? _askingException;
  List<AppData> _blacklist = [];

  @override
  void initState() {
    super.initState();
    if (widget.routineId != null) _load(widget.routineId!);
    _loadBlacklist();
  }

  Future<void> _loadBlacklist() async {
    final apps = await ref.read(routineRepositoryProvider).blacklistedApps();
    if (mounted) setState(() => _blacklist = apps);
  }

  Future<void> _addApp({required bool helps}) async {
    final installed = await ref.read(installedAppsProvider.future);
    if (!mounted) return;
    final taken = {
      ..._helps.keys,
      ..._distracts.keys,
      ..._blacklist.map((a) => a.packageName),
    };
    final picked = await showAppPicker(
      context,
      title: helps ? 'Apps que ayudan' : 'Apps que distraen',
      apps: installed.where((a) => !taken.contains(a.packageName)).toList(),
    );
    if (picked == null || picked.isEmpty) return;
    setState(() {
      for (final app in picked) {
        (helps ? _helps : _distracts)[app.packageName] = app;
      }
    });
  }

  Future<void> _load(int id) async {
    _loading = true;
    final repository = ref.read(routineRepositoryProvider);
    final routine = await repository.getRoutine(id);
    final subtasks = await repository.getSubtasks(id);
    final links = await repository.getAppLinks(id);
    if (!mounted) return;
    setState(() {
      _name.text = routine.name;
      _reason.text = routine.reason ?? '';
      _minimum.text = routine.minimumVersion ?? '';
      _weekdays = parseWeekdays(routine.weekdays);
      _priority = routine.priority;
      _time = routine.time;
      _autoStart = routine.autoStart == 1;
      _subtasks.addAll(
        subtasks.map((s) => _SubtaskField(id: s.id, name: s.name)),
      );
      for (final link in links) {
        final app = InstalledApp(
          packageName: link.app.packageName,
          name: link.app.name,
        );
        switch (link.classification) {
          case 'helps':
            _helps[app.packageName] = app;
          case 'distracts':
            _distracts[app.packageName] = app;
          default:
            _exceptions.add(app.packageName);
        }
      }
      _loading = false;
    });
  }

  @override
  void dispose() {
    _name.dispose();
    _reason.dispose();
    _minimum.dispose();
    for (final field in _subtasks) {
      field.controller.dispose();
    }
    super.dispose();
  }

  Future<void> _pickTime() async {
    final parts = _time?.split(':');
    final picked = await showTimePicker(
      context: context,
      initialTime: parts == null
          ? TimeOfDay.now()
          : TimeOfDay(
              hour: int.parse(parts[0]),
              minute: int.parse(parts[1]),
            ),
    );
    if (picked == null || !mounted) return;
    setState(
      () => _time = '${picked.hour.toString().padLeft(2, '0')}:'
          '${picked.minute.toString().padLeft(2, '0')}',
    );
  }

  void _showMessage(String text) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(text)));

  String? _optional(TextEditingController controller) {
    final text = controller.text.trim();
    return text.isEmpty ? null : text;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_weekdays.isEmpty) return _showMessage('Elige al menos un día.');
    if (_autoStart && _time == null) {
      return _showMessage('La activación automática necesita una hora.');
    }

    setState(() => _saving = true);
    await ref.read(routineRepositoryProvider).save(
          RoutineDraft(
            id: widget.routineId,
            name: _name.text.trim(),
            reason: _optional(_reason),
            priority: _priority,
            weekdays: _weekdays,
            time: _time,
            minimumVersion: _optional(_minimum),
            autoStart: _autoStart,
            subtasks: [
              for (final field in _subtasks)
                if (field.controller.text.trim().isNotEmpty)
                  SubtaskDraft(
                    id: field.id,
                    name: field.controller.text.trim(),
                  ),
            ],
            apps: [
              for (final app in _helps.values)
                AppLinkDraft(
                  packageName: app.packageName,
                  name: app.name,
                  classification: 'helps',
                ),
              for (final app in _distracts.values)
                AppLinkDraft(
                  packageName: app.packageName,
                  name: app.name,
                  classification: 'distracts',
                ),
              for (final app in _blacklist)
                if (_exceptions.contains(app.packageName))
                  AppLinkDraft(
                    packageName: app.packageName,
                    name: app.name,
                    classification: 'exception',
                  ),
            ],
          ),
          DateTime.now(),
        );
    if (mounted) context.pop();
  }

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Eliminar rutina?'),
        content: const Text(
          'Tu historial se conservará. Si hoy está pendiente, '
          'se quitará desde mañana.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await ref
        .read(routineRepositoryProvider)
        .deactivate(widget.routineId!, DateTime.now());
    if (mounted) context.go('/today');
  }

  Widget _priorityOption(int value) {
    final scheme = Theme.of(context).colorScheme;
    const minutes = {1: 5, 2: 10, 3: 15};
    final selected = _priority == value;
    return Expanded(
      child: Semantics(
        selected: selected,
        button: true,
        child: Card(
          color: selected ? scheme.primaryContainer : null,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => setState(() => _priority = value),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                children: [
                  if (selected) const Icon(Icons.check, size: 16),
                  Text(priorityLabels[value]!),
                  Text('${minutes[value]} min'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.routineId != null;
    final title = Theme.of(context).textTheme.titleMedium;
    return Scaffold(
      appBar: AppBar(
        title: Text(editing ? 'Editar rutina' : 'Crear rutina'),
        actions: [
          const Padding(
            padding: EdgeInsets.only(right: 8),
            child: Tag(icon: Icons.psychology, label: 'B = MAP'),
          ),
          if (editing)
            IconButton(
              icon: const Icon(Icons.delete),
              tooltip: 'Eliminar',
              onPressed: _delete,
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            onPressed: _saving || _loading ? null : _save,
            icon: const Icon(Icons.check),
            label: const Text('Guardar rutina'),
          ),
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 12,
                  children: [
                    Text('Nombre de la rutina', style: title),
                    TextFormField(
                      controller: _name,
                      decoration: const InputDecoration(
                        hintText: 'Ej. Escribir 10 minutos al despertar',
                      ),
                      validator: (value) => (value ?? '').trim().isEmpty
                          ? 'Escribe un nombre'
                          : null,
                    ),
                    Text('Motivo personal', style: title),
                    TextFormField(
                      controller: _reason,
                      minLines: 2,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        hintText: '¿Por qué importa esto para tu vida?',
                      ),
                    ),
                    SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 8,
                        children: [
                          const Text('Días de la semana'),
                          Wrap(
                            spacing: 6,
                            children: [
                              for (final day in weekdayLabels.entries)
                                FilterChip(
                                  showCheckmark: false,
                                  label: Text(day.value),
                                  selected: _weekdays.contains(day.key),
                                  onSelected: (selected) => setState(
                                    () => selected
                                        ? _weekdays.add(day.key)
                                        : _weekdays.remove(day.key),
                                  ),
                                ),
                            ],
                          ),
                          const Divider(),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              'Activar automáticamente a la hora elegida',
                            ),
                            value: _autoStart,
                            onChanged: (value) =>
                                setState(() => _autoStart = value),
                          ),
                          Row(
                            children: [
                              const Expanded(child: Text('Hora de la señal')),
                              if (_autoStart) const Text('Obligatoria'),
                            ],
                          ),
                          OutlinedButton.icon(
                            onPressed: _pickTime,
                            icon: const Icon(Icons.schedule),
                            label: Text(_time ?? 'Elegir hora'),
                          ),
                        ],
                      ),
                    ),
                    Text('Prioridad y reto de recuperación', style: title),
                    Row(
                      spacing: 8,
                      children: [
                        for (final value in priorityLabels.keys)
                          _priorityOption(value),
                      ],
                    ),
                    SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 8,
                        children: [
                          Text('Versión mínima (días difíciles)', style: title),
                          TextFormField(controller: _minimum),
                          const Text(
                            'Tan pequeña que puedas cumplirla incluso con '
                            'poca energía.',
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(child: Text('Subtareas', style: title)),
                        TextButton.icon(
                          onPressed: () =>
                              setState(() => _subtasks.add(_SubtaskField())),
                          icon: const Icon(Icons.add),
                          label: const Text('Añadir paso'),
                        ),
                      ],
                    ),
                    for (final (index, field) in _subtasks.indexed)
                      TextFormField(
                        key: ObjectKey(field),
                        controller: field.controller,
                        decoration: InputDecoration(
                          prefixText: '${index + 1}. ',
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.close),
                            tooltip: 'Quitar paso',
                            onPressed: () {
                              setState(() => _subtasks.remove(field));
                              WidgetsBinding.instance.addPostFrameCallback(
                                (_) => field.controller.dispose(),
                              );
                            },
                          ),
                        ),
                      ),
                    _appsSection(title),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _appsSection(TextStyle? title) {
    final blacklisted = [
      for (final app in _blacklist)
        if (!_exceptions.contains(app.packageName)) app,
    ];
    final asking = _blacklist
        .where((a) => a.packageName == _askingException)
        .firstOrNull;
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Text('Apps vinculadas a esta rutina', style: title),
          const Row(
            spacing: 6,
            children: [
              Icon(Icons.thumb_up, size: 16),
              Expanded(child: Text('Contribuyen a esta rutina')),
            ],
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final app in _helps.values)
                InputChip(
                  avatar: const Icon(Icons.thumb_up, size: 16),
                  label: Text('${app.name} · Ayuda'),
                  deleteButtonTooltipMessage: 'Quitar',
                  onDeleted: () =>
                      setState(() => _helps.remove(app.packageName)),
                ),
              ActionChip(
                avatar: const Icon(Icons.add, size: 16),
                label: const Text('Añadir app'),
                onPressed: () => _addApp(helps: true),
              ),
            ],
          ),
          const Divider(),
          const Row(
            spacing: 6,
            children: [
              Icon(Icons.block, size: 16),
              Expanded(child: Text('Lista negra · marcadas como "distrae"')),
            ],
          ),
          if (_blacklist.isEmpty)
            const Text(
              'Aún no tienes apps en la lista negra. Puedes agregarlas '
              'desde Uso.',
            ),
          Wrap(
            spacing: 8,
            children: [
              for (final app in blacklisted)
                ActionChip(
                  avatar: const Icon(Icons.block, size: 16),
                  label: Text('${app.name} · Distrae'),
                  onPressed: () =>
                      setState(() => _askingException = app.packageName),
                ),
              for (final app in _blacklist)
                if (_exceptions.contains(app.packageName))
                  ActionChip(
                    avatar: const Icon(Icons.check, size: 16),
                    label: Text('${app.name} · Permitida'),
                    onPressed: () =>
                        setState(() => _exceptions.remove(app.packageName)),
                  ),
            ],
          ),
          if (asking != null)
            SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [
                  Text(
                    '¿Permitir una excepción para ${asking.name} en esta '
                    'rutina?',
                  ),
                  Row(
                    spacing: 8,
                    children: [
                      Expanded(
                        child: FilledButton(
                          onPressed: () => setState(() {
                            _exceptions.add(asking.packageName);
                            _askingException = null;
                          }),
                          child: const Text('Permitir excepción'),
                        ),
                      ),
                      TextButton(
                        onPressed: () =>
                            setState(() => _askingException = null),
                        child: const Text('Cancelar'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          const Divider(),
          Wrap(
            spacing: 8,
            children: [
              for (final app in _distracts.values)
                InputChip(
                  avatar: const Icon(Icons.block, size: 16),
                  label: Text('${app.name} · Distrae'),
                  deleteButtonTooltipMessage: 'Quitar',
                  onDeleted: () =>
                      setState(() => _distracts.remove(app.packageName)),
                ),
              ActionChip(
                avatar: const Icon(Icons.add, size: 16),
                label: const Text('Marcar otra app que distrae'),
                onPressed: () => _addApp(helps: false),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
