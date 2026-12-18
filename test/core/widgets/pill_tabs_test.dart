import 'package:app_apromixpolo/core/widgets/pill_tabs.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('tapping a tab reports its value', (tester) async {
    String? tapped;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PillTabs<String>(
            tabs: const [
              PillTab(value: 'todo', label: 'Por hacer'),
              PillTab(value: 'doing', label: 'En curso'),
            ],
            selected: 'todo',
            onSelected: (value) => tapped = value,
          ),
        ),
      ),
    );

    await tester.tap(find.text('En curso'));
    expect(tapped, 'doing');
  });
}
