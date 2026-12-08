import 'package:app_apromixpolo/domain/usage_rules.dart';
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

  test('blocks the blacklist except exceptions, plus extra distractions', () {
    expect(
      blockedPackages(
        blacklist: ['instagram', 'youtube', 'tiktok'],
        links: {
          'youtube': 'exception',
          'reddit': 'distracts',
          'kindle': 'helps',
        },
      ),
      {'instagram', 'tiktok', 'reddit'},
    );
  });
}
