import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/pages/habit_screen.dart';
import 'presentation/controllers/theme_controller.dart';
import 'presentation/controllers/habit_controller.dart';
import 'core/constants/app_themes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeController()),
        ChangeNotifierProvider(
          create: (_) => HabitController()..loadHabits(),
        ),
      ],
      child: Consumer<ThemeController>(
        builder: (context, themeController, child) {
          return MaterialApp(
            title: 'Habit Tracker',
            theme: AppThemes.lightTheme,
            darkTheme: AppThemes.darkTheme,
            themeMode: themeController.effectiveThemeMode,
            home: const HabitScreen(),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}