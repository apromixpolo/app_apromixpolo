import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../controller/settings_providers.dart';
import '../../service/settings_service.dart';
import 'settings_section.dart';

/// Switches for the two scroll warnings.
class SettingsNoticesSection extends ConsumerWidget {
  const SettingsNoticesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final small = ref.watch(smallNoticeOnProvider).value ?? true;
    final fullscreen = ref.watch(fullscreenNoticeOnProvider).value ?? true;
    final service = ref.read(settingsServiceProvider);
    return SettingsSection(
      title: 'Avisos de scroll',
      children: [
        SettingsRow(
          title: 'Aviso discreto (mensaje pequeño)',
          subtitle: 'Recordatorio suave a los '
              '${SettingsService.smallNoticeMinutes} min seguidos',
          trailing: Switch(value: small, onChanged: service.setSmallNoticeOn),
        ),
        SettingsRow(
          title: 'Pausa en pantalla completa',
          subtitle: 'Pausa consciente al llegar a '
              '${SettingsService.fullscreenNoticeMinutes} min seguidos',
          trailing: Switch(
            value: fullscreen,
            onChanged: service.setFullscreenNoticeOn,
          ),
        ),
      ],
    );
  }
}
