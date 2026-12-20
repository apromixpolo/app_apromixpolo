import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../controller/onboarding_providers.dart';

/// Step 3: asks for the usage access permission.
class OnboardingPermissionStep extends ConsumerStatefulWidget {
  const OnboardingPermissionStep({super.key});

  @override
  ConsumerState<OnboardingPermissionStep> createState() =>
      _OnboardingPermissionStepState();
}

class _OnboardingPermissionStepState
    extends ConsumerState<OnboardingPermissionStep> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // The user grants access in Android settings and comes back.
    _lifecycle = AppLifecycleListener(
      onResume: () => ref.invalidate(onboardingUsageAccessProvider),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final granted = ref.watch(onboardingUsageAccessProvider).value ?? false;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        Text('Un permiso', style: theme.textTheme.displayMedium),
        Text(
          'Para mostrarte cuánto tiempo pasas en cada app necesito el '
          'acceso a datos de uso de Android.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              Row(
                spacing: AppSpacing.md,
                children: [
                  Icon(Icons.verified_user, color: scheme.primary),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Acceso a datos de uso',
                          style: theme.textTheme.titleMedium,
                        ),
                        Text(
                          'Solo lectura local en tu Android',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (granted)
                    Text(
                      'Activo',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: scheme.primary,
                      ),
                    ),
                ],
              ),
              if (!granted)
                FilledButton.tonal(
                  onPressed:
                      ref.read(onboardingServiceProvider).openUsageAccess,
                  child: const Text('Dar acceso a uso'),
                ),
            ],
          ),
        ),
        Text(
          'Tus datos nunca salen de tu teléfono. Puedes dar el permiso '
          'después desde Ajustes.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
