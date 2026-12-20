import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../service/onboarding_service.dart';

/// Which step is open, from 0 to [onboardingSteps] - 1.
class OnboardingStepController extends Notifier<int> {
  @override
  int build() => 0;

  void next() {
    if (state < onboardingSteps - 1) state++;
  }

  void back() {
    if (state > 0) state--;
  }
}

final onboardingStepProvider =
    NotifierProvider<OnboardingStepController, int>(
  OnboardingStepController.new,
);
