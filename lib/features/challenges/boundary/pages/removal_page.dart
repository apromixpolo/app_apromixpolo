import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../controller/removal_providers.dart';
import '../../entity/removal_challenge.dart';

/// The 15 minute challenge to take an app out of the blacklist. It can be
/// cancelled with no consequences.
class RemovalPage extends ConsumerStatefulWidget {
  const RemovalPage({super.key, required this.appId});

  final int appId;

  @override
  ConsumerState<RemovalPage> createState() => _RemovalPageState();
}

class _RemovalPageState extends ConsumerState<RemovalPage> {
  final _reflection = TextEditingController();
  bool _filled = false;
  bool _saving = false;

  @override
  void dispose() {
    _reflection.dispose();
    super.dispose();
  }

  Future<void> _complete(RemovalChallenge challenge) async {
    setState(() => _saving = true);
    await ref
        .read(removalServiceProvider)
        .complete(challenge, _reflection.text);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${challenge.appName} salió de la lista negra.')),
    );
    context.pop();
  }

  Future<void> _cancel(RemovalChallenge challenge) async {
    await ref.read(removalServiceProvider).cancel(challenge);
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final service = ref.read(removalServiceProvider);
    final challenge = ref.watch(removalChallengeProvider(widget.appId)).value;
    if (challenge != null && !_filled) {
      _filled = true;
      _reflection.text = challenge.reflection ?? '';
    }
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
        title: Text('Quitar de la lista', style: theme.textTheme.headlineMedium),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.pageMargin),
            child: Tag(
              icon: Icons.timer_outlined,
              label: '${service.minutes} min',
              mono: true,
            ),
          ),
        ],
      ),
      body: challenge == null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Text(
                  'Esta app ya no está en la lista negra.',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageMargin,
                AppSpacing.sm,
                AppSpacing.pageMargin,
                AppSpacing.xl,
              ),
              children: [
                SectionCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: AppSpacing.md,
                    children: [
                      Text(
                        'Quitar ${challenge.appName}',
                        style: theme.textTheme.headlineMedium,
                      ),
                      Text(
                        'Para sacar una app de la lista negra completas un '
                        'reto de ${service.minutes} minutos. Puedes cancelar '
                        'cuando quieras, sin consecuencias, y tu racha no '
                        'cambia.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                Text('Reto asignado', style: theme.textTheme.titleLarge),
                const SizedBox(height: AppSpacing.md),
                SectionCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.md,
                    children: [
                      Icon(Icons.history_edu, color: scheme.primary),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              challenge.title,
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              challenge.instruction,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  'Tu reflexión de aprendizaje',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _reflection,
                  minLines: 4,
                  maxLines: 8,
                  textCapitalization: TextCapitalization.sentences,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(
                    hintText: 'Escribe qué aprendiste y por qué quieres '
                        'quitarla.',
                  ),
                ),
              ],
            ),
      bottomNavigationBar: challenge == null
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.sm,
                  children: [
                    FilledButton.icon(
                      onPressed: _saving || _reflection.text.trim().isEmpty
                          ? null
                          : () => _complete(challenge),
                      icon: const Icon(Icons.task_alt),
                      label: const Text('Completar reto y quitar'),
                    ),
                    TextButton(
                      onPressed: _saving ? null : () => _cancel(challenge),
                      child: const Text('Cancelar'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
