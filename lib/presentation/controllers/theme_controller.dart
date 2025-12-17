import 'package:flutter/material.dart';
import '../../data/services/storage_service.dart';

class ThemeController extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  final StorageService _storage = StorageService();
  
  ThemeController() {
    _loadThemeMode();
  }

  ThemeMode get themeMode => _themeMode;

  Future<void> _loadThemeMode() async {
    try {
      final savedTheme = await _storage.loadThemeMode();
      if (savedTheme != null) {
        _themeMode = ThemeMode.values.firstWhere(
          (e) => e.toString() == savedTheme,
          orElse: () => ThemeMode.light, // Default ke light jika tidak ditemukan
        );
        notifyListeners();
        print('✅ Theme loaded from storage: $_themeMode');
      } else {
        print('ℹ️ No saved theme found, using default: $_themeMode');
      }
    } catch (e) {
      print('❌ Error loading theme: $e');
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _storage.saveThemeMode(mode.toString());
    notifyListeners();
    print('✅ Theme saved to storage: $mode');
  }

  void toggleTheme() {
    final newMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    setThemeMode(newMode);
    print('✅ Theme toggled to: $newMode');
  }

  // ✅ UPDATE: System Default sekarang return Light Mode
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  bool get isLightMode => _themeMode == ThemeMode.light;
  bool get isSystemMode => _themeMode == ThemeMode.system;

  // ✅ METHOD BARU: Untuk mendapatkan theme yang aktif (termasuk system default)
  ThemeMode get effectiveThemeMode {
    if (_themeMode == ThemeMode.system) {
      return ThemeMode.light; // System default = Light mode
    }
    return _themeMode;
  }
}