class HabitModel {
  int id;
  String name;
  String emoji;
  List<DateTime> completedDays;
  
  HabitModel({
    required this.id,
    required this.name,
    required this.emoji,
    this.completedDays = const [],
  });
  
  // Convert to Map untuk disimpan
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'emoji': emoji,
      'completedDays': completedDays.map((e) => e.toIso8601String()).toList(),
    };
  }
  
  // Create dari Map
  factory HabitModel.fromMap(Map<String, dynamic> map) {
    return HabitModel(
      id: map['id'] ?? 0,
      name: map['name'] ?? '',
      emoji: map['emoji'] ?? '⭐',
      completedDays: (map['completedDays'] as List<dynamic>?)
          ?.map((e) => DateTime.parse(e as String))
          .toList() ?? [],
    );
  }
  
  // Helper methods
  bool isCompletedOnDate(DateTime date) {
    return completedDays.any((completedDate) => 
      completedDate.year == date.year &&
      completedDate.month == date.month && 
      completedDate.day == date.day
    );
  }
  
  bool get isCompletedToday => isCompletedOnDate(DateTime.now());
  
  int get currentStreak {
    if (completedDays.isEmpty) return 0;
    
    final sortedDates = completedDays.toList()..sort((a, b) => b.compareTo(a));
    int streak = 0;
    DateTime currentDate = DateTime.now();
    
    for (final date in sortedDates) {
      if (_isConsecutive(date, currentDate)) {
        streak++;
        currentDate = date;
      } else {
        break;
      }
    }
    
    return streak;
  }
  
  bool _isConsecutive(DateTime date1, DateTime date2) {
    final difference = date2.difference(date1).inDays;
    return difference == 1 || (difference == 0 && date1.day != date2.day);
  }
}