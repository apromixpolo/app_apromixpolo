import 'package:material_ui/material_ui.dart';

import 'core/navigation/app_router.dart';
import 'core/theme/app_theme.dart';

class ApromixpoloApp extends StatefulWidget {
  const ApromixpoloApp({super.key});

  @override
  State<ApromixpoloApp> createState() => _ApromixpoloAppState();
}

class _ApromixpoloAppState extends State<ApromixpoloApp> {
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
      // Follows the phone until the theme can be chosen in Settings.
      themeMode: ThemeMode.system,
      routerConfig: _router,
    );
  }
}
