import 'package:app_apromixpolo/app.dart';
import 'package:app_apromixpolo/data/providers/routine_providers.dart';
import 'package:app_apromixpolo/data/providers/theme_provider.dart';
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
          isDarkThemeProvider.overrideWith((ref) => Stream.value(true)),
        ],
        child: const ApromixpoloApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('No tienes rutinas para hoy.'), findsOneWidget);

    await tester.tap(find.text('Progreso'));
    await tester.pumpAndSettle();
    expect(find.text('Aquí verás tu constancia.'), findsOneWidget);
  });
}
