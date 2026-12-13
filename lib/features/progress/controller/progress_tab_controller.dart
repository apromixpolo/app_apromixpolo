import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Which tab is open: false is Rendimiento, true is Línea de tiempo.
class ProgressTabController extends Notifier<bool> {
  @override
  bool build() => false;

  void showTimeline(bool value) => state = value;
}

final progressShowTimelineProvider =
    NotifierProvider<ProgressTabController, bool>(ProgressTabController.new);
