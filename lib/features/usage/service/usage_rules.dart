/// App classification. See docs/reglas-de-negocio.md.
library;

import '../../../domain/routine_rules.dart';
import '../entity/app_class.dart';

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

/// Key of the Monday of the week of [date].
String mondayKeyOf(DateTime date) =>
    dateKey(DateTime(date.year, date.month, date.day - (date.weekday - 1)));
