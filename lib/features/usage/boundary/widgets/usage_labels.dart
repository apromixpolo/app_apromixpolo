import '../../../routines/routine_labels.dart';
import '../../service/usage_rules.dart';

String _month(DateTime d) => const [
      'ene', 'feb', 'mar', 'abr', 'may', 'jun',
      'jul', 'ago', 'sep', 'oct', 'nov', 'dic',
    ][d.month - 1];

/// Text between the arrows: "Hoy · 11 dic", "Esta semana", "8–14 dic"...
String usagePeriodLabel({
  required DateTime date,
  required DateTime today,
  required bool week,
}) {
  if (week) {
    final monday = DateTime.parse(mondayKeyOf(date));
    final sunday = DateTime(monday.year, monday.month, monday.day + 6);
    return mondayKeyOf(today) == mondayKeyOf(date)
        ? 'Esta semana'
        : '${monday.day}–${sunday.day} ${_month(sunday)}';
  }
  final label = relativeDate(date, today);
  return label == 'Hoy' ? 'Hoy · ${date.day} ${_month(date)}' : label;
}
