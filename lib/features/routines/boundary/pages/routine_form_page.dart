import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/platform/platform_providers.dart';
import '../../../../core/platform/usage_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../data/database/app_database.dart';
import '../../controller/routine_providers.dart';
import '../../entity/routine_draft.dart';
import '../../service/routine_rules.dart';
import '../dialogs/app_picker_sheet.dart';
import '../dialogs/delete_routine_dialog.dart';
import '../widgets/routine_apps_section.dart';
import '../widgets/routine_form_minimum_card.dart';
import '../widgets/routine_form_schedule_card.dart';
import '../widgets/routine_priority_selector.dart';
import '../widgets/routine_subtasks_editor.dart';
import '../widgets/subtask_field.dart';

class RoutineFormPage extends ConsumerStatefulWidget {
  const RoutineFormPage({super.key, this.routineId});

  /// Null when creating a routine.
  final int? routineId;

  @override
  ConsumerState<RoutineFormPage> createState() => _RoutineFormPageState();
}

class _RoutineFormPageState extends ConsumerState<RoutineFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _reason = TextEditingController();
  final _minimum = TextEditingController();
  final List<SubtaskField> _subtasks = [];
  Set<int> _weekdays = {1, 2, 3, 4, 5};
  int _priority = 2;
  String? _time;
  String? _endTime;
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
    final apps = await ref.read(routineEditActionsProvider).blacklistedApps();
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
      subtitle: helps
          ? 'Elige las apps que te acompañan en esta rutina.'
          : 'Elige las apps que te sacan de esta rutina.',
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
    final data = await ref.read(routineEditActionsProvider).load(id);
    final routine = data.routine;
    final subtasks = data.subtasks;
    final links = data.links;
    if (!mounted) return;
    setState(() {
      _name.text = routine.name;
      _reason.text = routine.reason ?? '';
      _minimum.text = routine.minimumVersion ?? '';
      _weekdays = parseWeekdays(routine.weekdays);
      _priority = routine.priority;
      _time = routine.time;
      _endTime = routine.endTime;
      _autoStart = routine.autoStart == 1;
      _subtasks.addAll(
        subtasks.map((s) => SubtaskField(id: s.id, name: s.name)),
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

  Future<String?> _askTime(String? current) async {
    final parts = current?.split(':');
    final picked = await showTimePicker(
      context: context,
      initialTime: parts == null
          ? TimeOfDay.now()
          : TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1])),
    );
    if (picked == null || !mounted) return null;
    return '${picked.hour.toString().padLeft(2, '0')}:'
        '${picked.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _pickTime() async {
    final value = await _askTime(_time);
    if (value != null) setState(() => _time = value);
  }

  Future<void> _pickEndTime() async {
    final value = await _askTime(_endTime);
    if (value != null) setState(() => _endTime = value);
  }

  void _showMessage(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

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

    final periodProblem = periodError(_time, _endTime);
    if (periodProblem != null) return _showMessage(periodProblem);

    setState(() => _saving = true);
    await ref.read(routineEditActionsProvider).save(
          RoutineDraft(
            id: widget.routineId,
            name: _name.text.trim(),
            reason: _optional(_reason),
            priority: _priority,
            weekdays: _weekdays,
            time: _time,
            endTime: _endTime,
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
        );
    if (mounted) context.pop();
  }

  Future<void> _delete() async {
    if (!await confirmDeleteRoutine(context) || !mounted) return;
    await ref.read(routineEditActionsProvider).delete(widget.routineId!);
    if (mounted) context.go('/today');
  }

  Widget _labeled(String text, TextStyle? style, Widget child) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.sm,
        children: [Text(text, style: style), child],
      );

  @override
  Widget build(BuildContext context) {
    final editing = widget.routineId != null;
    final scheme = Theme.of(context).colorScheme;
    final title = Theme.of(context).textTheme.titleMedium;
    final label = Theme.of(context).textTheme.titleSmall;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: Padding(
          padding: const EdgeInsets.only(left: AppSpacing.sm),
          child: IconButton.filledTonal(
            style: IconButton.styleFrom(
              backgroundColor: scheme.surfaceContainerHigh,
              foregroundColor: scheme.onSurface,
            ),
            icon: const Icon(Icons.arrow_back),
            tooltip: 'Volver',
            onPressed: () => context.pop(),
          ),
        ),
        title: Text(
          editing ? 'Editar rutina' : 'Crear rutina',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          const Padding(
            padding: EdgeInsets.only(right: AppSpacing.sm),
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
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _saving || _loading ? null : _save,
              icon: const Icon(Icons.check),
              label: const Text('Guardar rutina'),
            ),
          ),
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.pageMargin),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.lg,
                  children: [
                    _labeled(
                      'Nombre de la rutina',
                      label,
                      TextFormField(
                        controller: _name,
                        decoration: const InputDecoration(
                          hintText: 'Ej. Escribir 10 minutos al despertar',
                        ),
                        validator: (value) => (value ?? '').trim().isEmpty
                            ? 'Escribe un nombre'
                            : null,
                      ),
                    ),
                    _labeled(
                      'Motivo personal',
                      label,
                      TextFormField(
                        controller: _reason,
                        minLines: 2,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          hintText: '¿Por qué importa esto para tu vida?',
                        ),
                      ),
                    ),
                    RoutineFormScheduleCard(
                      weekdays: _weekdays,
                      autoStart: _autoStart,
                      time: _time,
                      endTime: _endTime,
                      onWeekdayChanged: (day, selected) => setState(
                        () => selected
                            ? _weekdays.add(day)
                            : _weekdays.remove(day),
                      ),
                      onAutoStartChanged: (value) =>
                          setState(() => _autoStart = value),
                      onPickTime: _pickTime,
                      onPickEndTime: _pickEndTime,
                      onClearEndTime: () => setState(() => _endTime = null),
                    ),
                    _labeled(
                      'Prioridad y reto de recuperación',
                      label,
                      RoutinePrioritySelector(
                        priority: _priority,
                        onChanged: (value) => setState(() => _priority = value),
                      ),
                    ),
                    RoutineFormMinimumCard(
                      controller: _minimum,
                      titleStyle: title,
                    ),
                    RoutineSubtasksEditor(
                      fields: _subtasks,
                      titleStyle: title,
                      onAdd: () =>
                          setState(() => _subtasks.add(SubtaskField())),
                      onRemove: (field) {
                        setState(() => _subtasks.remove(field));
                        WidgetsBinding.instance.addPostFrameCallback(
                          (_) => field.controller.dispose(),
                        );
                      },
                    ),
                    RoutineAppsSection(
                      titleStyle: title,
                      helps: _helps,
                      distracts: _distracts,
                      blacklist: _blacklist,
                      exceptions: _exceptions,
                      askingException: _askingException,
                      onAddHelps: () => _addApp(helps: true),
                      onAddDistracts: () => _addApp(helps: false),
                      onRemoveHelps: (package) =>
                          setState(() => _helps.remove(package)),
                      onRemoveDistracts: (package) =>
                          setState(() => _distracts.remove(package)),
                      onAskException: (package) =>
                          setState(() => _askingException = package),
                      onAllowException: (package) => setState(() {
                        _exceptions.add(package);
                        _askingException = null;
                      }),
                      onRemoveException: (package) =>
                          setState(() => _exceptions.remove(package)),
                      onCancelException: () =>
                          setState(() => _askingException = null),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
