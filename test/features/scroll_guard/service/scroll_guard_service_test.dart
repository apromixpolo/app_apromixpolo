import 'package:app_apromixpolo/features/scroll_guard/entity/scroll_guard_plan.dart';
import 'package:app_apromixpolo/features/scroll_guard/service/scroll_guard_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late List<ScrollGuardPlan> started;
  var stops = 0;
  var canDraw = true;

  ScrollGuardService service() => ScrollGuardService(
        start: (plan) async => started.add(plan),
        stop: () async => stops++,
        canDrawOverlay: () async => canDraw,
      );

  ScrollGuardPlan plan({
    List<String> packages = const ['com.instagram'],
    int small = 15,
    int full = 30,
  }) =>
      ScrollGuardPlan(
        packages: packages,
        smallMinutes: small,
        fullMinutes: full,
        limitMinutes: 45,
        giftUntil: null,
      );

  setUp(() {
    started = [];
    stops = 0;
    canDraw = true;
  });

  test('it starts with apps in the blacklist and a notice on', () async {
    await service().apply(plan());
    expect(started, hasLength(1));
    expect(stops, 0);
  });

  test('it stops without apps', () async {
    await service().apply(plan(packages: const []));
    expect(started, isEmpty);
    expect(stops, 1);
  });

  test('it stops with both notices off', () async {
    await service().apply(plan(small: 0, full: 0));
    expect(started, isEmpty);
    expect(stops, 1);
  });

  test('one notice on is enough', () async {
    await service().apply(plan(small: 0));
    expect(started, hasLength(1));
  });

  test('it stops when Android does not allow drawing over other apps',
      () async {
    canDraw = false;
    await service().apply(plan());
    expect(started, isEmpty);
    expect(stops, 1);
  });
}
