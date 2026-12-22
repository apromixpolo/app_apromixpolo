import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/platform/platform_providers.dart';
import '../../gift_hour/controller/gift_hour_providers.dart';
import '../../routines/controller/today_overview_providers.dart';
import '../../routines/controller/today_view_controller.dart';
import '../../settings/controller/settings_providers.dart';
import '../../settings/service/settings_service.dart';
import '../entity/scroll_guard_plan.dart';
import '../service/scroll_guard_service.dart';

final scrollGuardServiceProvider = Provider((ref) {
  final android = ref.watch(usageServiceProvider);
  return ScrollGuardService(
    canDrawOverlay: android.hasOverlayPermission,
    stop: android.stopScrollGuard,
    start: (plan) => android.configureScrollGuard(
      packages: plan.packages,
      smallMinutes: plan.smallMinutes,
      fullMinutes: plan.fullMinutes,
      limitMinutes: plan.limitMinutes,
      giftUntil: plan.giftUntil,
      routineName: plan.routineName,
      routineMinimum: plan.routineMinimum,
      routineReason: plan.routineReason,
      streak: plan.streak,
    ),
  );
});

/// The only place where the scroll guard reads from Settings, Routines and
/// the gift hour. The app watches it; invalidate it when the app resumes,
/// because the user grants the overlay permission in Android settings.
final scrollGuardSyncProvider = FutureProvider<void>((ref) async {
  final apps = ref.watch(blacklistedAppsProvider).value;
  final smallOn = ref.watch(smallNoticeOnProvider).value;
  final fullOn = ref.watch(fullscreenNoticeOnProvider).value;
  final limit = ref.watch(dailyLimitMinutesProvider).value;
  if (apps == null || smallOn == null || fullOn == null || limit == null) {
    return;
  }

  final giftActive = ref.watch(giftHourActiveProvider);
  final giftUntil = giftActive
      ? DateTime.now().add(ref.read(giftHourProvider).remaining)
      : null;
  final next = ref.watch(todayNextRoutineProvider);
  final streak = ref.watch(todayOverviewProvider.select((o) => o.streak));

  await ref.read(scrollGuardServiceProvider).apply(
        ScrollGuardPlan(
          packages: [for (final app in apps) app.packageName],
          smallMinutes: smallOn ? SettingsService.smallNoticeMinutes : 0,
          fullMinutes: fullOn ? SettingsService.fullscreenNoticeMinutes : 0,
          limitMinutes: limit,
          giftUntil: giftUntil,
          routineName: next?.routine.name ?? '',
          routineMinimum: next?.routine.minimumVersion ?? '',
          routineReason: next?.routine.reason ?? '',
          streak: streak,
        ),
      );
});
