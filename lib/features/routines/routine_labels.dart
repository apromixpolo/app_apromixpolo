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
