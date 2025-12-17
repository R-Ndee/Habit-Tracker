import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  
  factory StorageService() {
    return _instance;
  }
  
  StorageService._internal();
  
  static const String _habitsKey = 'habits_data';
  static const String _themeKey = 'theme_mode';
  
  // Simpan habits ke local storage
  Future<void> saveHabits(List<Map<String, dynamic>> habits) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final habitsJson = jsonEncode(habits);
      await prefs.setString(_habitsKey, habitsJson);
      print('✅ Habits saved: ${habits.length} habits');
    } catch (e) {
      print('❌ Error saving habits: $e');
    }
  }
  
  // Load habits dari local storage
  Future<List<Map<String, dynamic>>> loadHabits() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final habitsJson = prefs.getString(_habitsKey);
      
      if (habitsJson != null) {
        final List<dynamic> habitsList = jsonDecode(habitsJson);
        print('✅ Habits loaded: ${habitsList.length} habits');
        return habitsList.cast<Map<String, dynamic>>();
      }
    } catch (e) {
      print('❌ Error loading habits: $e');
    }
    
    print('ℹ️ No saved habits found, returning empty list');
    return [];
  }
  
  // Simpan theme preference
  Future<void> saveThemeMode(String themeMode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_themeKey, themeMode);
      print('✅ Theme saved: $themeMode');
    } catch (e) {
      print('❌ Error saving theme: $e');
    }
  }
  
  // Load theme preference
  Future<String?> loadThemeMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final theme = prefs.getString(_themeKey);
      print('✅ Theme loaded: $theme');
      return theme;
    } catch (e) {
      print('❌ Error loading theme: $e');
      return null;
    }
  }
  
  // Clear all data (untuk debug/reset)
  Future<void> clearAllData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_habitsKey);
      await prefs.remove(_themeKey);
      print('✅ All data cleared');
    } catch (e) {
      print('❌ Error clearing data: $e');
    }
  }
}