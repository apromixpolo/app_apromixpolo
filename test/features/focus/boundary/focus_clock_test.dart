import 'package:app_apromixpolo/features/focus/boundary/widgets/focus_clock.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('formats the clock', () {
    expect(formatClock(const Duration(minutes: 5, seconds: 7)), '05:07');
  });
}
