import 'package:app_apromixpolo/domain/routine_rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the minimum version stays completed without subtasks', () {
    expect(
      statusFromSubtasks(RoutineStatus.minimum, completed: 0, total: 2),
      RoutineStatus.minimum,
    );
  });

  test('weekdays are stored sorted', () {
    expect(formatWeekdays({5, 1, 3}), '1,3,5');
    expect(parseWeekdays('1,3,5'), {1, 3, 5});
  });
}
