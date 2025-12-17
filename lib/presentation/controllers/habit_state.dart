import '../../data/models/habit_model.dart';

class HabitState {
  final List<HabitModel> habits;
  final bool isLoading;
  final String? error;

  const HabitState({
    required this.habits,
    this.isLoading = false,
    this.error,
  });

  HabitState copyWith({
    List<HabitModel>? habits,
    bool? isLoading,
    String? error,
  }) {
    return HabitState(
      habits: habits ?? this.habits,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  factory HabitState.initial() {
    return HabitState(
      habits: [], // Kosong karena default akan dibuat di controller
    );
  }

  int get totalHabits => habits.length;
  
  int get completedToday {
    final today = DateTime.now();
    return habits.where((habit) => habit.isCompletedOnDate(today)).length;
  }
  
  double get completionRate {
    if (habits.isEmpty) return 0.0;
    return completedToday / totalHabits;
  }
}