import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/pill_tabs.dart';
import '../../controller/settings_providers.dart';
import 'settings_section.dart';

/// Dark or light theme.
class SettingsThemeSection extends ConsumerWidget {
  const SettingsThemeSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dark = ref.watch(isDarkThemeProvider).value ?? true;
    return SettingsSection(
      title: 'Apariencia',
      children: [
        SettingsRow(
          title: 'Tema de pantalla',
          subtitle: dark ? 'Modo oscuro principal activo' : 'Modo claro activo',
        ),
        PillTabs<bool>(
          tabs: const [
            PillTab(value: true, label: 'Oscuro', icon: Icons.dark_mode),
            PillTab(value: false, label: 'Claro', icon: Icons.light_mode),
          ],
          selected: dark,
          onSelected: ref.read(setDarkThemeProvider),
        ),
      ],
    );
  }
}
