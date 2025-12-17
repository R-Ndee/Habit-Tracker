import 'package:habit_tracker/data/models/calendar_day.dart';
import 'package:habit_tracker/data/models/habit_model.dart';

class CalendarService {
  static List<CalendarDay> generateCalendarDays(
      DateTime focusedDate, List<HabitModel> habits) {
    final List<CalendarDay> days = [];

    // Get first day of month and last day of month
    final firstDayOfMonth = DateTime(focusedDate.year, focusedDate.month, 1);
    final lastDayOfMonth = DateTime(focusedDate.year, focusedDate.month + 1, 0);

    // Get first day to show (including previous month's trailing days)
    final firstDayToShow =
        firstDayOfMonth.subtract(Duration(days: firstDayOfMonth.weekday - 1));

    // Get last day to show (including next month's leading days)
    final lastDayToShow =
        lastDayOfMonth.add(Duration(days: 7 - lastDayOfMonth.weekday));

    DateTime currentDay = firstDayToShow;

    while (currentDay.isBefore(lastDayToShow) ||
        currentDay.isAtSameMomentAs(lastDayToShow)) {
      final isCurrentMonth = currentDay.month == focusedDate.month;
      final isToday = _isSameDay(currentDay, DateTime.now());
      final completionRate = _calculateDailyCompletionRate(currentDay, habits);

      days.add(CalendarDay(
        date: currentDay,
        completionRate: completionRate,
        isCurrentMonth: isCurrentMonth,
        isToday: isToday,
      ));

      currentDay = currentDay.add(const Duration(days: 1));
    }

    return days;
  }

  static double _calculateDailyCompletionRate(
      DateTime date, List<HabitModel> habits) {
    if (habits.isEmpty) return 0.0;

    final dailyHabits = habits.where((habit) {
      // Only count habits that existed on this date
      final habitStartDate = habit.completedDays.isNotEmpty
          ? habit.completedDays.reduce((a, b) => a.isBefore(b) ? a : b)
          : DateTime.now();
      return date.isAfter(habitStartDate) || _isSameDay(date, habitStartDate);
    }).toList();

    if (dailyHabits.isEmpty) return 0.0;

    final completedCount = dailyHabits.where((habit) {
      return habit.completedDays
          .any((completedDate) => _isSameDay(completedDate, date));
    }).length;

    return completedCount / dailyHabits.length;
  }

  static bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }
}
