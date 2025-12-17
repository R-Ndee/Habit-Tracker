class CalendarDay {
  final DateTime date;
  final double completionRate;
  final bool isCurrentMonth;
  final bool isToday;

  CalendarDay({
    required this.date,
    required this.completionRate,
    required this.isCurrentMonth,
    required this.isToday,
  });

  String get dayLabel => date.day.toString();

  bool get isCompleted => completionRate > 0;

  String get completionLabel {
    if (completionRate == 0) return 'Tidak ada habit diselesaikan';
    if (completionRate == 1) return 'Semua habit diselesaikan';
    return '${(completionRate * 100).round()}% habit diselesaikan';
  }
}
