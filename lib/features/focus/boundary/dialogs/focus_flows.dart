import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../controller/focus_timer_controller.dart';
import '../../entity/focus_mode.dart';
import 'focus_exit_dialog.dart';
import 'focus_finished_dialog.dart';
import 'focus_permission_dialog.dart';

/// The user flows that mix a dialog with timer actions. The decisions are
/// made by the controller; this only shows the dialogs and passes the answer.
abstract final class FocusFlows {
  /// Asks for the permissions to pause apps when they are missing, then
  /// starts or resumes the timer.
  static Future<void> start(BuildContext context, WidgetRef ref) async {
    final controller = ref.read(focusTimerProvider.notifier);
    final missing = await controller.missingPermissions();
    if (missing != null && context.mounted) {
      final configure = await FocusPermissionDialog.show(context, missing);
      if (configure == null) return;
      if (configure) {
        await controller.openPermissionSettings(missing);
        return;
      }
    }
    await controller.start();
  }

  /// Pauses while asking, so no time is lost if the user stays.
  static Future<void> confirmExit(BuildContext context, WidgetRef ref) async {
    final controller = ref.read(focusTimerProvider.notifier);
    final wasRunning = ref.read(focusTimerProvider).running;
    controller.pause();
    final leave = await FocusExitDialog.show(context);
    if (leave == true) {
      await controller.exit();
    } else if (wasRunning) {
      await controller.start();
    }
  }

  /// A finished focus session does not complete the routine by itself:
  /// the app asks.
  static Future<void> onFinished(BuildContext context, WidgetRef ref) async {
    final controller = ref.read(focusTimerProvider.notifier);
    final isRest = ref.read(focusTimerProvider).mode == FocusMode.rest;
    final routineName = await controller.routineToConfirm();
    if (!context.mounted) {
      controller.reset();
      return;
    }

    final completed = await FocusFinishedDialog.show(
      context,
      isRest: isRest,
      routineName: routineName,
    );
    if (completed == true && routineName != null) {
      await controller.completeRoutine();
    }
    controller.reset();
  }
}
