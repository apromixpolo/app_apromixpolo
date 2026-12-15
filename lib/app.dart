import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/navigation/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/settings/controller/settings_providers.dart';

class ApromixpoloApp extends ConsumerStatefulWidget {
  const ApromixpoloApp({super.key});

  @override
  ConsumerState<ApromixpoloApp> createState() => _ApromixpoloAppState();
}

class _ApromixpoloAppState extends ConsumerState<ApromixpoloApp> {
  final _router = createRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'apromixpolo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: (ref.watch(isDarkThemeProvider).value ?? true)
          ? ThemeMode.dark
          : ThemeMode.light,
      routerConfig: _router,
    );
  }
}
