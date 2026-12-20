import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../controller/recovery_providers.dart';
import '../../entity/recovery_challenge.dart';
import '../widgets/recovery_assigned_card.dart';
import '../widgets/recovery_intro_card.dart';

/// The challenge that recovers the streak: what was missed, the challenge
/// and a short reflection.
class RecoveryPage extends ConsumerStatefulWidget {
  const RecoveryPage({super.key});

  @override
  ConsumerState<RecoveryPage> createState() => _RecoveryPageState();
}

class _RecoveryPageState extends ConsumerState<RecoveryPage> {
  final _reflection = TextEditingController();
  bool _filled = false;
  bool _saving = false;

  @override
  void dispose() {
    _reflection.dispose();
    super.dispose();
  }

  Future<void> _complete(RecoveryChallenge challenge) async {
    setState(() => _saving = true);
    final recovered = await ref
        .read(recoveryServiceProvider)
        .complete(challenge, _reflection.text);
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          recovered
              ? 'Retomaste tu racha. Gracias por no rendirte.'
              : 'El plazo terminó. Mañana empieza una racha nueva.',
        ),
      ),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final challenge = ref.watch(recoveryChallengeProvider).value;
    final minutes = challenge == null
        ? null
        : ref.read(recoveryServiceProvider).minutesOf(challenge);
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
        title: Text(
          'Reto de recuperación',
          style: theme.textTheme.headlineMedium,
        ),
        actions: [
          if (minutes != null)
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.pageMargin),
              child: Tag(
                icon: Icons.timer_outlined,
                label: '$minutes min',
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
                  'No tienes retos pendientes.',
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
                RecoveryIntroCard(challenge: challenge),
                const SizedBox(height: AppSpacing.xl),
                RecoveryAssignedCard(challenge: challenge),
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
                    hintText: 'Escribe qué aprendiste y qué cambiarás hoy.',
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Esta reflexión queda solo para ti en tu línea de tiempo.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
      bottomNavigationBar: challenge == null
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _saving || _reflection.text.trim().isEmpty
                        ? null
                        : () => _complete(challenge),
                    icon: const Icon(Icons.task_alt),
                    label: const Text('Completar reto y retomar racha'),
                  ),
                ),
              ),
            ),
    );
  }
}
