import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../controller/onboarding_controller.dart';
import '../../controller/onboarding_providers.dart';
import '../../service/onboarding_service.dart';
import '../widgets/onboarding_idea_step.dart';
import '../widgets/onboarding_permission_step.dart';
import '../widgets/onboarding_reason_step.dart';

/// First launch: the idea of the app, the personal reason and the usage
/// permission. Leaving it, by finishing or skipping, opens the app.
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  Future<void> _finish() =>
      ref.read(onboardingServiceProvider).finish(_reason.text);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final step = ref.watch(onboardingStepProvider);
    final controller = ref.read(onboardingStepProvider.notifier);
    final last = step == onboardingSteps - 1;
    const labels = [
      'La idea detrás de la app',
      'Tu motivo',
      'Permiso de uso',
    ];
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.pageMargin),
              child: Row(
                spacing: AppSpacing.md,
                children: [
                  if (step > 0)
                    IconButton.filledTonal(
                      style: IconButton.styleFrom(
                        backgroundColor: scheme.surfaceContainerHigh,
                        foregroundColor: scheme.onSurface,
                      ),
                      icon: const Icon(Icons.arrow_back),
                      tooltip: 'Volver',
                      onPressed: controller.back,
                    )
                  else
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: scheme.primaryContainer,
                      child: Icon(
                        Icons.wb_twilight,
                        color: scheme.onPrimaryContainer,
                      ),
                    ),
                  Text('apromixpolo', style: theme.textTheme.headlineMedium),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.pageMargin,
                ),
                children: [
                  Text(
                    'Paso ${step + 1} de $onboardingSteps · ${labels[step]}',
                    style: AppNumbers.small.copyWith(color: scheme.primary),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AnimatedSwitcher(
                    duration: AppMotion.surfaceEnter,
                    child: KeyedSubtree(
                      key: ValueKey(step),
                      child: switch (step) {
                        0 => const OnboardingIdeaStep(),
                        1 => OnboardingReasonStep(controller: _reason),
                        _ => const OnboardingPermissionStep(),
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.pageMargin),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.sm,
                children: [
                  FilledButton.icon(
                    iconAlignment: IconAlignment.end,
                    onPressed: last ? _finish : controller.next,
                    icon: Icon(last ? Icons.check : Icons.arrow_forward),
                    label: Text(
                      switch (step) {
                        0 => 'Contarte mi motivo',
                        1 => 'Continuar',
                        _ => 'Empezar',
                      },
                    ),
                  ),
                  if (!last)
                    TextButton(
                      onPressed: _finish,
                      child: const Text('Configurar después'),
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
