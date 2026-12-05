import 'package:app_apromixpolo/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('navigates between main sections', (tester) async {
    await tester.pumpWidget(const ApromixpoloApp());
    await tester.pumpAndSettle();
    expect(find.text('Aquí verás tus rutinas de hoy.'), findsOneWidget);

    await tester.tap(find.text('Progreso'));
    await tester.pumpAndSettle();
    expect(find.text('Aquí verás tu constancia.'), findsOneWidget);
  });
}
