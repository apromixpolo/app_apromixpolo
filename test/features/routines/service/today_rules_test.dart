import 'package:app_apromixpolo/features/routines/service/today_rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('percentOf rounds and never goes past 100', () {
    expect(percentOf(38, 45), 84);
    expect(percentOf(45, 60), 75);
    expect(percentOf(90, 60), 100);
    expect(percentOf(10, 0), 0);
  });
}
