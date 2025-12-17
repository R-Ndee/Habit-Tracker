import 'package:flutter/material.dart';
import '../../data/models/habit_model.dart';
import '../../data/services/storage_service.dart';
import 'habit_state.dart';

class HabitController extends ChangeNotifier {
  HabitState _state = HabitState.initial();
  final StorageService _storage = StorageService();
  
  HabitState get state => _state;

  // Load habits dari storage
  Future<void> loadHabits() async {
    try {
      final habitsData = await _storage.loadHabits();
      
      if (habitsData.isEmpty) {
        // Jika pertama kali (tidak ada data), buat default habits
        await _createDefaultHabits();
      } else {
        // Load habits dari storage
        final habits = habitsData.map((map) => HabitModel.fromMap(map)).toList();
        _state = _state.copyWith(habits: habits);
        notifyListeners();
        print('✅ Habits loaded from storage: ${habits.length} habits');
      }
    } catch (e) {
      print('❌ Error loading habits into controller: $e');
    }
  }
  
  // Buat default habits untuk pertama kali
  Future<void> _createDefaultHabits() async {
    final defaultHabits = [
      HabitModel(id: 1, name: "Baca Buku 10 Menit", emoji: "📚"),
      HabitModel(id: 2, name: "Olahraga Pagi", emoji: "💪"),
      HabitModel(id: 3, name: "Minum Air 8 Gelas", emoji: "💧"),
    ];
    
    _state = _state.copyWith(habits: defaultHabits);
    await _saveHabits();
    notifyListeners();
    print('✅ Default habits created: ${defaultHabits.length} habits');
  }
  
  // Save habits ke storage
  Future<void> _saveHabits() async {
    try {
      final habitsData = _state.habits.map((habit) => habit.toMap()).toList();
      await _storage.saveHabits(habitsData);
    } catch (e) {
      print('❌ Error saving habits from controller: $e');
    }
  }
  
  Future<void> addHabit(String name, String emoji) async {
    final newId = _state.habits.isEmpty ? 1 : _state.habits.last.id + 1;
    final newHabit = HabitModel(id: newId, name: name, emoji: emoji);
    
    _state = _state.copyWith(
      habits: [..._state.habits, newHabit],
    );
    
    await _saveHabits();
    notifyListeners();
    print('✅ Habit added: $name ($emoji)');
  }
  
  Future<void> removeHabit(int id) async {
    final habitToRemove = _state.habits.firstWhere((h) => h.id == id);
    
    _state = _state.copyWith(
      habits: _state.habits.where((habit) => habit.id != id).toList(),
    );
    
    await _saveHabits();
    notifyListeners();
    print('✅ Habit removed: ${habitToRemove.name}');
  }
  
  Future<void> toggleHabitCompletion(int id) async {
    final updatedHabits = _state.habits.map((habit) {
      if (habit.id == id) {
        final today = DateTime.now();
        final isCompletedToday = habit.isCompletedToday;
        
        final updatedCompletedDays = isCompletedToday
            ? habit.completedDays.where((date) => 
                date.year != today.year ||
                date.month != today.month || 
                date.day != today.day
              ).toList()
            : [...habit.completedDays, today];
        
        return HabitModel(
          id: habit.id,
          name: habit.name,
          emoji: habit.emoji,
          completedDays: updatedCompletedDays,
        );
      }
      return habit;
    }).toList();
    
    _state = _state.copyWith(habits: updatedHabits);
    await _saveHabits();
    notifyListeners();
    
    final habit = updatedHabits.firstWhere((h) => h.id == id);
    print('✅ Habit toggled: ${habit.name} - Completed: ${habit.isCompletedToday}');
  }
  
  Future<void> updateHabit(int id, String name, String emoji) async {
    final updatedHabits = _state.habits.map((habit) {
      if (habit.id == id) {
        return HabitModel(
          id: habit.id,
          name: name,
          emoji: emoji,
          completedDays: habit.completedDays,
        );
      }
      return habit;
    }).toList();
    
    _state = _state.copyWith(habits: updatedHabits);
    await _saveHabits();
    notifyListeners();
    print('✅ Habit updated: $name ($emoji)');
  }
  
  // Debug method untuk reset data ke default
  Future<void> resetToDefault() async {
    await _storage.clearAllData();
    await _createDefaultHabits();
    print('✅ Reset to default habits');
  }
  
  // Clear all data (untuk debug/reset)
  Future<void> clearAllData() async {
    await _storage.clearAllData();
    _state = HabitState.initial();
    notifyListeners();
    print('✅ All data cleared from controller');
  }
}