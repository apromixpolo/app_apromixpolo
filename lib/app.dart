import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/navigation/app_router.dart';
import 'core/platform/platform_providers.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/controller/onboarding_providers.dart';
import 'features/reminders/controller/reminder_providers.dart';
import 'features/scroll_guard/controller/scroll_guard_providers.dart';
import 'features/settings/controller/settings_providers.dart';

class ApromixpoloApp extends ConsumerStatefulWidget {
  const ApromixpoloApp({super.key});

  @override
  ConsumerState<ApromixpoloApp> createState() => _ApromixpoloAppState();
}

class _ApromixpoloAppState extends ConsumerState<ApromixpoloApp> {
  /// Null until the welcome state is read from the database.
  final _onboarded = ValueNotifier<bool?>(null);
  late final _router = createRouter(_onboarded);
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // The reminders are planned for the days ahead, so when the app comes
    // back the plan is made again.
    _lifecycle = AppLifecycleListener(
      onResume: () {
        ref.invalidate(reminderSyncProvider);
        ref.invalidate(scrollGuardSyncProvider);
        _openRequestedRoute();
      },
    );
    ref.listenManual(
      onboardingDoneValueProvider,
      (_, done) => _onboarded.value = done,
      fireImmediately: true,
    );
  }

  /// A scroll notice can ask to open Today or Concentración.
  Future<void> _openRequestedRoute() async {
    final route = await ref.read(usageServiceProvider).takeLaunchRoute();
    if (route != null && mounted && _onboarded.value == true) {
      _router.go(route);
    }
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _router.dispose();
    _onboarded.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(reminderSyncProvider);
    ref.watch(scrollGuardSyncProvider);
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
