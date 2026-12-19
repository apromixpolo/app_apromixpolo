import 'dart:convert';
import 'dart:typed_data';

import 'package:app_apromixpolo/core/platform/platform_providers.dart';
import 'package:app_apromixpolo/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

// A 1x1 transparent PNG.
final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA'
  '60e6kgAAAABJRU5ErkJggg==',
);

Widget _app(Uint8List? bytes) => ProviderScope(
      overrides: [
        appIconProvider.overrideWith((ref, packageName) async => bytes),
      ],
      child: const MaterialApp(
        home: Scaffold(
          body: AppIcon(packageName: 'com.example', name: 'kindle'),
        ),
      ),
    );

void main() {
  testWidgets('shows the first letter when there is no icon', (tester) async {
    await tester.pumpWidget(_app(null));
    await tester.pump();
    expect(find.text('K'), findsOneWidget);
    expect(find.byType(Image), findsNothing);
  });

  testWidgets('shows the icon when Android gives it', (tester) async {
    await tester.pumpWidget(_app(_png));
    await tester.pump();
    expect(find.byType(Image), findsOneWidget);
    expect(find.text('K'), findsNothing);
  });
}
