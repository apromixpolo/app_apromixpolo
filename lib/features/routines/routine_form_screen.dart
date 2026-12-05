import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/providers/routine_providers.dart';
import '../../data/repositories/routine_repository.dart';
import '../../domain/routine_rules.dart';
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

  @override
  void initState() {
    super.initState();
    if (widget.routineId != null) _load(widget.routineId!);
  }

  Future<void> _load(int id) async {
    _loading = true;
    final repository = ref.read(routineRepositoryProvider);
    final routine = await repository.getRoutine(id);
    final subtasks = await repository.getSubtasks(id);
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
        content: const Text('Tu historial se conservará.'),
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

  @override
  Widget build(BuildContext context) {
    final editing = widget.routineId != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(editing ? 'Editar rutina' : 'Crear rutina'),
        actions: [
          if (editing)
            IconButton(
              icon: const Icon(Icons.delete),
              tooltip: 'Eliminar',
              onPressed: _delete,
            ),
        ],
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
                    TextFormField(
                      controller: _name,
                      decoration: const InputDecoration(
                        labelText: 'Nombre de la rutina',
                      ),
                      validator: (value) =>
                          (value ?? '').trim().isEmpty
                              ? 'Escribe un nombre'
                              : null,
                    ),
                    TextFormField(
                      controller: _reason,
                      decoration: const InputDecoration(
                        labelText: 'Motivo personal',
                      ),
                    ),
                    const Text('Días de la semana'),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final day in weekdayLabels.entries)
                          FilterChip(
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
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Activar automáticamente'),
                      subtitle: const Text('Necesita una hora'),
                      value: _autoStart,
                      onChanged: (value) => setState(() => _autoStart = value),
                    ),
                    OutlinedButton.icon(
                      onPressed: _pickTime,
                      icon: const Icon(Icons.schedule),
                      label: Text(_time ?? 'Elegir hora'),
                    ),
                    const Text('Prioridad'),
                    SegmentedButton<int>(
                      segments: [
                        for (final p in priorityLabels.entries)
                          ButtonSegment(value: p.key, label: Text(p.value)),
                      ],
                      selected: {_priority},
                      onSelectionChanged: (value) =>
                          setState(() => _priority = value.first),
                    ),
                    TextFormField(
                      controller: _minimum,
                      decoration: const InputDecoration(
                        labelText: 'Versión mínima (días difíciles)',
                      ),
                    ),
                    const Text('Subtareas'),
                    for (final field in _subtasks)
                      TextFormField(
                        key: ObjectKey(field),
                        controller: field.controller,
                        decoration: InputDecoration(
                          labelText: 'Paso',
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
                    TextButton.icon(
                      onPressed: () =>
                          setState(() => _subtasks.add(_SubtaskField())),
                      icon: const Icon(Icons.add),
                      label: const Text('Añadir paso'),
                    ),
                    FilledButton(
                      onPressed: _saving ? null : _save,
                      child: const Text('Guardar rutina'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
