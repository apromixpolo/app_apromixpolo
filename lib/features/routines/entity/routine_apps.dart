/// An app linked to a routine, for display.
class LinkedApp {
  const LinkedApp(this.packageName, this.name);

  final String packageName;
  final String name;
}

/// Apps that help and apps that distract in a routine. The distracting ones
/// include the blacklist, except the exceptions of the routine.
class RoutineApps {
  const RoutineApps({this.helps = const [], this.distracts = const []});

  final List<LinkedApp> helps;
  final List<LinkedApp> distracts;
}
