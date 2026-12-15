import 'package:app_apromixpolo/features/routines/service/blocking_rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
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
