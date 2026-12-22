import 'package:app_apromixpolo/app.dart';
import 'package:app_apromixpolo/features/gift_hour/controller/gift_hour_providers.dart';
import 'package:app_apromixpolo/features/gift_hour/entity/gift_hour_state.dart';
import 'package:app_apromixpolo/features/reminders/controller/reminder_providers.dart';
import 'package:app_apromixpolo/features/scroll_guard/controller/scroll_guard_providers.dart';
import 'package:app_apromixpolo/features/onboarding/controller/onboarding_providers.dart';
import 'package:app_apromixpolo/features/progress/controller/progress_providers.dart';
import 'package:app_apromixpolo/features/routines/controller/routine_providers.dart';
import 'package:app_apromixpolo/features/routines/controller/today_overview_providers.dart';
import 'package:app_apromixpolo/features/settings/controller/settings_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('navigates between main sections', (tester) async {
    // A tall phone screen, so the whole Today list is built.
    tester.view.physicalSize = const Size(400, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          todayRoutinesProvider.overrideWith((ref) => Stream.value([])),
          onboardingDoneValueProvider.overrideWithValue(true),
          pendingRecoveryProvider.overrideWithValue(null),
          reminderSyncProvider.overrideWith((ref) async {}),
          scrollGuardSyncProvider.overrideWith((ref) async {}),
          giftHourProvider.overrideWithValue(GiftHourState.none),
          isDarkThemeProvider.overrideWith((ref) => Stream.value(true)),
          // Never emits: the Progress screen stays in its loading state.
          progressProvider.overrideWith((ref) => const Stream.empty()),
        ],
        child: const ApromixpoloApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('No tienes rutinas para hoy.'), findsOneWidget);

    await tester.tap(find.text('Progreso'));
    // The loading spinner animates forever, so pumpAndSettle would time out.
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Constancia y línea de tiempo'), findsOneWidget);
  });
}
