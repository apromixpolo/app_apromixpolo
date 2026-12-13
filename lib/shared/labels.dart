const priorityLabels = {1: 'Baja', 2: 'Media', 3: 'Alta'};
const weekdayLabels = {
  1: 'L',
  2: 'M',
  3: 'X',
  4: 'J',
  5: 'V',
  6: 'S',
  7: 'D',
};
const emotions = ['Sereno', 'Con energía', 'Cansado', 'Abrumado'];

/// For example: 'Sábado · 5 de dic'.
String spanishDate(DateTime date) {
  const days = [
    'Lunes',
    'Martes',
    'Miércoles',
    'Jueves',
    'Viernes',
    'Sábado',
    'Domingo',
  ];
  const months = [
    'ene', 'feb', 'mar', 'abr', 'may', 'jun',
    'jul', 'ago', 'sep', 'oct', 'nov', 'dic',
  ];
  return '${days[date.weekday - 1]} · ${date.day} de ${months[date.month - 1]}';
}

/// 'Hoy', 'Ayer' or, for example, 'Lun 30 nov'.
String relativeDate(DateTime date, DateTime now) {
  const days = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];
  const months = [
    'ene', 'feb', 'mar', 'abr', 'may', 'jun',
    'jul', 'ago', 'sep', 'oct', 'nov', 'dic',
  ];
  final today = DateTime(now.year, now.month, now.day);
  final difference = today.difference(DateTime(date.year, date.month, date.day));
  if (difference.inDays == 0) return 'Hoy';
  if (difference.inDays == 1) return 'Ayer';
  return '${days[date.weekday - 1]} ${date.day} ${months[date.month - 1]}';
}

/// For example: '3 h 40 min' or '45 min'.
String formatMinutes(int minutes) =>
    minutes < 60 ? '$minutes min' : '${minutes ~/ 60} h ${minutes % 60} min';
