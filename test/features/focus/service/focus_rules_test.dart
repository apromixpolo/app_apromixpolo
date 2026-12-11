import 'package:app_apromixpolo/features/focus/entity/focus_mode.dart';
import 'package:app_apromixpolo/features/focus/service/focus_rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('leaving in the first minute counts as zero', () {
    expect(
      elapsedMinutes(
        const Duration(minutes: 25),
        const Duration(minutes: 24, seconds: 30),
      ),
      0,
    );
    expect(
      elapsedMinutes(const Duration(minutes: 25), const Duration(minutes: 10)),
      15,
    );
  });

  test('the pomodoro cycle goes from 1 to 4 and starts again', () {
    expect([for (var i = 0; i < 5; i++) cycleNumber(i)], [1, 2, 3, 4, 1]);
  });

  test('rests are not recorded', () {
    expect(FocusMode.rest.isRecorded, isFalse);
    expect(FocusMode.focus.isRecorded, isTrue);
  });
}
