import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/section_card.dart';
import '../../data/providers/usage_providers.dart';
import '../../data/repositories/usage_repository.dart';
import '../../domain/usage_rules.dart';
import '../routines/routine_labels.dart';

enum _Filter { all, helps, distracts }

class UsageScreen extends ConsumerStatefulWidget {
  const UsageScreen({super.key});

  @override
  ConsumerState<UsageScreen> createState() => _UsageScreenState();
}

class _UsageScreenState extends ConsumerState<UsageScreen> {
  late final AppLifecycleListener _lifecycle;
  late DateTime _today;
  late DateTime _date;
  bool _week = false;
  _Filter _filter = _Filter.all;

  @override
  void initState() {
    super.initState();
    _today = _dayOf(DateTime.now());
    _date = _today;
    // The user grants access in Android settings and comes back.
    _lifecycle = AppLifecycleListener(onResume: _refresh);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  DateTime _dayOf(DateTime d) => DateTime(d.year, d.month, d.day);

  void _refresh() {
    ref.invalidate(usageAccessProvider);
    ref.invalidate(usageSyncProvider);
    final now = _dayOf(DateTime.now());
    if (now != _today) setState(() => _today = now);
  }

  void _move(int direction) {
    final step = _week ? 7 : 1;
    final next = DateTime(_date.year, _date.month, _date.day + direction * step);
    if (next.isAfter(_today)) return;
    setState(() => _date = next);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final access = ref.watch(usageAccessProvider).value;
    final data = ref.watch(usageDataProvider(mondayKeyOf(_date)));

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Text(
          'Uso',
          style: theme.textTheme.headlineMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const Text('Tiempo de pantalla hoy'),
        const SizedBox(height: 16),
        Row(
          spacing: 8,
          children: [
            SegmentedButton<bool>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: false, label: Text('Día')),
                ButtonSegment(value: true, label: Text('Semana')),
              ],
              selected: {_week},
              onSelectionChanged: (v) => setState(() => _week = v.first),
            ),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left),
                    tooltip: _week ? 'Semana anterior' : 'Día anterior',
                    onPressed: () => _move(-1),
                  ),
                  Text(_label()),
                  IconButton(
                    icon: const Icon(Icons.chevron_right),
                    tooltip: _week ? 'Semana siguiente' : 'Día siguiente',
                    onPressed: _canGoForward ? () => _move(1) : null,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (access == false) _permissionCard(),
        ...data.when(
          loading: () => [const Center(child: CircularProgressIndicator())],
          error: (error, _) => [Text('Error: $error')],
          data: (data) => _week ? _weekView(data) : _dayView(data),
        ),
        if (access == true) ...[
          const SizedBox(height: 12),
          const SectionCard(
            child: Row(
              spacing: 8,
              children: [
                Icon(Icons.verified_user, size: 18),
                Expanded(
                  child: Text('Acceso a datos de uso · Solo en tu dispositivo'),
                ),
                Text('Activo'),
              ],
            ),
          ),
        ],
      ],
    );
  }

  bool get _canGoForward => DateTime(
        _date.year,
        _date.month,
        _date.day + (_week ? 7 : 1),
      ).isBefore(_today.add(const Duration(days: 1)));

  String _label() {
    if (_week) {
      final monday = DateTime.parse(mondayKeyOf(_date));
      final sunday = DateTime(monday.year, monday.month, monday.day + 6);
      return mondayKeyOf(_today) == mondayKeyOf(_date)
          ? 'Esta semana'
          : '${monday.day}–${sunday.day} ${_month(sunday)}';
    }
    final label = relativeDate(_date, _today);
    return label == 'Hoy' ? 'Hoy · ${_date.day} ${_month(_date)}' : label;
  }

  String _month(DateTime d) => const [
        'ene', 'feb', 'mar', 'abr', 'may', 'jun',
        'jul', 'ago', 'sep', 'oct', 'nov', 'dic',
      ][d.month - 1];

  Widget _permissionCard() => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              const Text(
                'Para mostrar tu tiempo de uso necesito el acceso a datos '
                'de uso de Android. Los datos se quedan en tu teléfono.',
              ),
              FilledButton(
                onPressed: () =>
                    ref.read(usageServiceProvider).openSettings(),
                child: const Text('Dar acceso a uso'),
              ),
            ],
          ),
        ),
      );

  // ---- Day

  List<Widget> _dayView(UsageData data) {
    final totals = data.totals(_date);
    final yesterday = DateTime(_date.year, _date.month, _date.day - 1);
    final before = data.totals(yesterday).total;
    final diff = totals.total - before;
    final all = data.day(_date);
    final shown = all.where((u) => switch (_filter) {
          _Filter.all => true,
          _Filter.helps => u.appClass == AppClass.helps,
          _Filter.distracts => u.appClass == AppClass.distracts,
        });
    final longest = all.isEmpty ? 1 : all.first.minutes;
    int count(AppClass c) => all.where((u) => u.appClass == c).length;

    return [
      SectionCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    _date == _today ? 'Total hoy' : 'Total',
                  ),
                ),
                if (before > 0)
                  Tag(
                    icon: diff <= 0 ? Icons.trending_down : Icons.trending_up,
                    label: '${diff > 0 ? '+' : '−'}${formatMinutes(diff.abs())}'
                        ' vs ayer',
                  ),
              ],
            ),
            Text(
              formatMinutes(totals.total),
              style: Theme.of(context).textTheme.displaySmall,
            ),
            _SplitBar(totals: totals),
            Row(
              spacing: 8,
              children: [
                _Tile(Icons.thumb_up, 'Ayudan', totals.helps),
                _Tile(Icons.block, 'Distraen', totals.distracts),
                _Tile(Icons.apps, 'Otras', totals.other),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(
            child: Text(
              'Por aplicación',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          const Text('Clasificación por rutina'),
        ],
      ),
      const SizedBox(height: 8),
      SegmentedButton<_Filter>(
        showSelectedIcon: false,
        segments: [
          ButtonSegment(value: _Filter.all, label: Text('Todas (${all.length})')),
          ButtonSegment(
            value: _Filter.helps,
            label: Text('Ayudan (${count(AppClass.helps)})'),
          ),
          ButtonSegment(
            value: _Filter.distracts,
            label: Text('Distraen (${count(AppClass.distracts)})'),
          ),
        ],
        selected: {_filter},
        onSelectionChanged: (v) => setState(() => _filter = v.first),
      ),
      const SizedBox(height: 8),
      if (all.isEmpty)
        const Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'No hay uso registrado este día.',
            textAlign: TextAlign.center,
          ),
        ),
      for (final usage in shown)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: _AppTile(
            usage: usage,
            longest: longest,
            onTap: () => _showApp(usage),
          ),
        ),
    ];
  }

  Future<void> _showApp(AppUsage usage) => showModalBottomSheet<void>(
        context: context,
        builder: (context) => Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [
              Text(
                usage.app.name,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text('${formatMinutes(usage.minutes)} este día'),
              if (usage.blacklisted)
                const Text(
                  'Está en tu lista negra. Para quitarla necesitarás '
                  'completar un reto de 15 minutos (próximamente).',
                )
              else ...[
                const Text(
                  'Si la agregas a la lista negra, se contará como '
                  'distracción y te avisaremos cuando la uses mucho.',
                ),
                FilledButton.icon(
                  onPressed: () async {
                    await ref
                        .read(usageRepositoryProvider)
                        .addToBlacklist(usage.app.id);
                    if (context.mounted) Navigator.pop(context);
                  },
                  icon: const Icon(Icons.block),
                  label: const Text('Agregar a la lista negra'),
                ),
              ],
            ],
          ),
        ),
      );

  // ---- Week

  List<Widget> _weekView(UsageData data) {
    final monday = DateTime.parse(mondayKeyOf(_date));
    final days = [
      for (var i = 0; i < 7; i++)
        DateTime(monday.year, monday.month, monday.day + i),
    ];
    final totals = [for (final d in days) data.totals(d)];
    final withData = totals.where((t) => t.total > 0).toList();
    final average = withData.isEmpty
        ? 0
        : withData.fold(0, (s, t) => s + t.total) ~/ withData.length;
    final highest = totals.fold(1, (m, t) => t.total > m ? t.total : m);
    final scheme = Theme.of(context).colorScheme;
    const barHeight = 110.0;

    return [
      SectionCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            Row(
              children: [
                const Expanded(child: Text('Uso diario de la semana')),
                Text('Prom. ${formatMinutes(average)}'),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: 8,
              children: [
                for (final (i, t) in totals.indexed)
                  Expanded(
                    child: Semantics(
                      label: '${weekdayLabels[i + 1]}: '
                          '${formatMinutes(t.total)}',
                      child: Column(
                        spacing: 4,
                        children: [
                          SizedBox(
                            height: barHeight,
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    _segment(t.distracts + t.other, highest,
                                        barHeight, scheme.secondary),
                                    _segment(t.helps, highest, barHeight,
                                        scheme.primary),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Text(weekdayLabels[i + 1]!),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const Wrap(
              spacing: 16,
              children: [
                Text('▮ Ayudan'),
                Text('▮ Distraen y otras'),
              ],
            ),
          ],
        ),
      ),
    ];
  }

  Widget _segment(int minutes, int highest, double height, Color color) =>
      SizedBox(
        width: double.infinity,
        height: height * minutes / highest,
        child: ColoredBox(color: color),
      );
}

class _SplitBar extends StatelessWidget {
  const _SplitBar({required this.totals});

  final UsageTotals totals;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    if (totals.total == 0) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: SizedBox(
          height: 8,
          child: ColoredBox(color: scheme.surfaceContainerHighest),
        ),
      );
    }
    Widget part(int minutes, Color color) => minutes == 0
        ? const SizedBox.shrink()
        : Expanded(
            flex: minutes,
            child: ColoredBox(color: color),
          );
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: SizedBox(
        height: 8,
        child: Row(
          children: [
            part(totals.helps, scheme.primary),
            part(totals.distracts, scheme.secondary),
            part(totals.other, scheme.outlineVariant),
          ],
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile(this.icon, this.label, this.minutes);

  final IconData icon;
  final String label;
  final int minutes;

  @override
  Widget build(BuildContext context) => Expanded(
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 4,
                children: [Icon(icon, size: 14), Text(label)],
              ),
              Text(formatMinutes(minutes)),
            ],
          ),
        ),
      );
}

class _AppTile extends StatelessWidget {
  const _AppTile({
    required this.usage,
    required this.longest,
    required this.onTap,
  });

  final AppUsage usage;
  final int longest;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final routine = usage.routineNames.isEmpty
        ? 'Sin rutina'
        : 'Rutina: ${usage.routineNames.join(', ')}';
    final (icon, label) = switch (usage.appClass) {
      AppClass.helps => (Icons.thumb_up, 'Ayuda'),
      AppClass.distracts => (Icons.block, 'Distrae'),
      AppClass.other => (Icons.apps, 'Otra'),
    };
    return SectionCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(
            spacing: 12,
            children: [
              CircleAvatar(
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                child: Text(usage.app.name.isEmpty ? '?' : usage.app.name[0].toUpperCase()),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(usage.app.name, style: theme.textTheme.titleMedium),
                    Text(
                      usage.blacklisted ? '$routine · Lista negra' : routine,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Text(formatMinutes(usage.minutes)),
            ],
          ),
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: LinearProgressIndicator(value: usage.minutes / longest),
              ),
              Tag(icon: icon, label: label),
            ],
          ),
        ],
      ),
    );
  }
}
