/// App classification. See docs/reglas-de-negocio.md.
library;

enum AppClass { helps, distracts, other }

/// Classification of an app for the whole day.
///
/// Apps in the blacklist, or marked as distracting in any routine, distract.
/// Otherwise an app that helps in some routine helps. An exception only
/// affects the notice inside its own routine, not this view.
AppClass classifyApp({
  required bool blacklisted,
  required Iterable<String> links,
}) {
  if (blacklisted || links.contains('distracts')) return AppClass.distracts;
  if (links.contains('helps')) return AppClass.helps;
  return AppClass.other;
}

class UsageTotals {
  const UsageTotals({this.helps = 0, this.distracts = 0, this.other = 0});

  final int helps;
  final int distracts;
  final int other;

  int get total => helps + distracts + other;

  UsageTotals add(AppClass appClass, int minutes) => UsageTotals(
        helps: helps + (appClass == AppClass.helps ? minutes : 0),
        distracts: distracts + (appClass == AppClass.distracts ? minutes : 0),
        other: other + (appClass == AppClass.other ? minutes : 0),
      );
}
