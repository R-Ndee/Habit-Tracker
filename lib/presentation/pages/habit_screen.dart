import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/habit_controller.dart';
import '../controllers/theme_controller.dart';
import '../widgets/habit_card.dart';
import '../widgets/stats_header.dart';
import 'add_habit_dialog.dart';
import 'edit_habit_dialog.dart';
import '../widgets/streak_calendar.dart';

class HabitScreen extends StatelessWidget {
  const HabitScreen({super.key});

  void _showAddHabitDialog(BuildContext context) {
    final habitController =
        Provider.of<HabitController>(context, listen: false);

    showDialog(
      context: context,
      builder: (context) => AddHabitDialog(
        onAdd: (name, emoji) {
          habitController.addHabit(name, emoji);
        },
      ),
    );
  }

  void _showEditHabitDialog(
      BuildContext context, int id, String currentName, String currentEmoji) {
    final habitController =
        Provider.of<HabitController>(context, listen: false);

    showDialog(
      context: context,
      builder: (context) => EditHabitDialog(
        currentName: currentName,
        currentEmoji: currentEmoji,
        onSave: (name, emoji) {
          habitController.updateHabit(id, name, emoji);
        },
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, int id, String name) {
    final habitController =
        Provider.of<HabitController>(context, listen: false);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Habit'),
        content: Text('Yakin ingin menghapus "$name"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              habitController.removeHabit(id);
              Navigator.pop(context);
            },
            child: const Text(
              'Hapus',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void _showThemeMenu(BuildContext context) {
    final themeController =
        Provider.of<ThemeController>(context, listen: false);

    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Pilih Tema',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            // Light Mode Option
            ListTile(
              leading: const Icon(Icons.light_mode, color: Colors.amber),
              title: const Text('Light Mode'),
              trailing: themeController.isLightMode
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () {
                themeController.setThemeMode(ThemeMode.light);
                Navigator.pop(context);
              },
            ),
            // Dark Mode Option
            ListTile(
              leading: const Icon(Icons.dark_mode, color: Colors.blue),
              title: const Text('Dark Mode'),
              trailing: themeController.isDarkMode
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () {
                themeController.setThemeMode(ThemeMode.dark);
                Navigator.pop(context);
              },
            ),
            // System Default Option
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.grey),
              title: const Text('System Default'),
              trailing: themeController.isSystemMode
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () {
                themeController.setThemeMode(ThemeMode.system);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showResetConfirmation(BuildContext context) {
    final habitController = Provider.of<HabitController>(context, listen: false);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset to Default'),
        content: const Text('Yakin ingin menghapus semua habits dan kembali ke default?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              habitController.resetToDefault();
              Navigator.pop(context);
            },
            child: const Text(
              'Reset',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: const Text('Habit Tracker'),
  actions: [
    // Theme Toggle Button
    Consumer<ThemeController>(
      builder: (context, themeController, child) {
        return IconButton(
          icon: themeController.isDarkMode
              ? const Icon(Icons.light_mode)
              : const Icon(Icons.dark_mode),
          onPressed: () => themeController.toggleTheme(),
          tooltip: 'Toggle Theme',
        );
      },
    ),
    // Theme Menu Button
    PopupMenuButton<ThemeMode>(
      icon: const Icon(Icons.palette),
      tooltip: 'Pilihan Tema',
      onSelected: (ThemeMode mode) {
        final themeController = Provider.of<ThemeController>(context, listen: false);
        themeController.setThemeMode(mode);
      },
      itemBuilder: (BuildContext context) {
        final themeController = Provider.of<ThemeController>(context, listen: false);
        
        return <PopupMenuEntry<ThemeMode>>[
          PopupMenuItem<ThemeMode>(
            value: ThemeMode.light,
            child: Row(
              children: [
                const Icon(Icons.light_mode, color: Colors.amber),
                const SizedBox(width: 8),
                const Text('Light Mode'),
                if (themeController.isLightMode)
                  const Icon(Icons.check, color: Colors.green),
              ],
            ),
          ),
          PopupMenuItem<ThemeMode>(
            value: ThemeMode.dark,
            child: Row(
              children: [
                const Icon(Icons.dark_mode, color: Colors.blue),
                const SizedBox(width: 8),
                const Text('Dark Mode'),
                if (themeController.isDarkMode)
                  const Icon(Icons.check, color: Colors.green),
              ],
            ),
          ),
          PopupMenuItem<ThemeMode>(
            value: ThemeMode.system,
            child: Row(
              children: [
                const Icon(Icons.settings, color: Colors.grey),
                const SizedBox(width: 8),
                const Text('System Default'),
                if (themeController.isSystemMode)
                  const Icon(Icons.check, color: Colors.green),
              ],
            ),
          ),
        ];
      },
    ),
    // ✅ TAMBAHKAN INI - Reset Button
    PopupMenuButton(
      icon: const Icon(Icons.more_vert),
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: 'reset',
          child: Row(
            children: [
              Icon(Icons.refresh, size: 20),
              SizedBox(width: 8),
              Text('Reset to Default'),
            ],
          ),
        ),
      ],
      onSelected: (value) {
        if (value == 'reset') {
          _showResetConfirmation(context);
        }
      },
    ),
  ],
),
      body: Consumer<HabitController>(
        builder: (context, habitController, child) {
          final state = habitController.state;

          return SingleChildScrollView(
            child: Column(
              children: [
                // Stats Header
                StatsHeader(
                  totalHabits: state.totalHabits,
                  completedToday: state.completedToday,
                  completionRate: state.completionRate,
                ),

                // Streak Calendar dengan width constraint
                Container(
                  constraints: const BoxConstraints(maxWidth: 300),
                  child: StreakCalendar(habits: state.habits),
                ),

                // Habits List
                if (state.habits.isNotEmpty) ...[
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Text(
                      'Habits Anda',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.8),
                      ),
                    ),
                  ),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: state.habits.length,
                    itemBuilder: (context, index) {
                      final habit = state.habits[index];
                      return HabitCard(
                        habit: habit,
                        onToggle: () =>
                            habitController.toggleHabitCompletion(habit.id),
                        onDelete: () => _showDeleteConfirmation(
                            context, habit.id, habit.name),
                        onEdit: () => _showEditHabitDialog(
                            context, habit.id, habit.name, habit.emoji),
                      );
                    },
                  ),
                ] else
                  _buildEmptyState(),
                const SizedBox(height: 80),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddHabitDialog(context),
        tooltip: 'Tambah Habit Baru',
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.emoji_objects_outlined,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          const Text(
            'Belum ada habit',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tap tombol + untuk menambah habit pertama',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
