import 'package:app_apromixpolo/app.dart';
import 'package:app_apromixpolo/data/providers/routine_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('navigates between main sections', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          todayRoutinesProvider.overrideWith((ref) => Stream.value([])),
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
