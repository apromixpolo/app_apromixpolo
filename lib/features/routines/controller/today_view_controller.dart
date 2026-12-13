import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../entity/board_column.dart';
import '../entity/today_routine.dart';
import '../service/routine_rules.dart';
import 'routine_providers.dart';

/// Which column of the Today board is open.
class TodayViewController extends Notifier<BoardColumn> {
  @override
  BoardColumn build() => BoardColumn.todo;

  void select(BoardColumn column) => state = column;

  /// The date may have changed while the app was in the background.
  void refresh() => ref.invalidate(todayRoutinesProvider);
}

final todayColumnProvider =
    NotifierProvider<TodayViewController, BoardColumn>(
  TodayViewController.new,
);

/// Routines of the open column.
final todayVisibleRoutinesProvider = Provider<List<TodayRoutine>>((ref) {
  final column = ref.watch(todayColumnProvider);
  return [
    for (final item in ref.watch(todayRoutinesProvider).value ?? const [])
      if (item.column == column) item,
  ];
});

/// How many routines each column has.
final todayColumnCountsProvider = Provider<Map<BoardColumn, int>>((ref) {
  final items = ref.watch(todayRoutinesProvider).value ?? const [];
  return {
    for (final column in BoardColumn.values)
      column: items.where((i) => i.column == column).length,
  };
});

/// The next pending routine by time, or the first overdue one.
final todayNextRoutineProvider = Provider<TodayRoutine?>((ref) {
  final items = ref.watch(todayRoutinesProvider).value ?? const [];
  final now = DateTime.now();
  final time = '${now.hour.toString().padLeft(2, '0')}:'
      '${now.minute.toString().padLeft(2, '0')}';
  return nextRoutine(items, time);
});
