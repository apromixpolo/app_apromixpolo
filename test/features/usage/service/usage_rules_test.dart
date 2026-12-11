import 'package:app_apromixpolo/features/usage/entity/app_class.dart';
import 'package:app_apromixpolo/features/usage/entity/usage_totals.dart';
import 'package:app_apromixpolo/features/usage/service/usage_rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the blacklist always distracts', () {
    expect(
      classifyApp(blacklisted: true, links: ['helps']),
      AppClass.distracts,
    );
  });

  test('an app that distracts in any routine distracts', () {
    expect(
      classifyApp(blacklisted: false, links: ['helps', 'distracts']),
      AppClass.distracts,
    );
  });

  test('an app linked only as helping helps', () {
    expect(classifyApp(blacklisted: false, links: ['helps']), AppClass.helps);
  });

  test('exceptions and unlinked apps are neutral', () {
    expect(
      classifyApp(blacklisted: false, links: ['exception']),
      AppClass.other,
    );
    expect(classifyApp(blacklisted: false, links: []), AppClass.other);
  });

  test('totals add up by class', () {
    final totals = const UsageTotals()
        .add(AppClass.helps, 30)
        .add(AppClass.distracts, 20)
        .add(AppClass.other, 5);
    expect(totals.total, 55);
    expect(totals.distracts, 20);
  });

  test('the week starts on Monday', () {
    // 2026-12-10 is a Thursday; 2026-12-06 is a Sunday.
    expect(mondayKeyOf(DateTime(2026, 12, 10)), '2026-12-07');
    expect(mondayKeyOf(DateTime(2026, 12, 7)), '2026-12-07');
    expect(mondayKeyOf(DateTime(2026, 12, 6)), '2026-11-30');
  });
}
