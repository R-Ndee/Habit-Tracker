import 'package:flutter/material.dart';

class StatsHeader extends StatelessWidget {
  final int totalHabits;
  final int completedToday;
  final double completionRate;

  const StatsHeader({
    super.key,
    required this.totalHabits,
    required this.completedToday,
    required this.completionRate,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(12), // Padding lebih kecil
      decoration: BoxDecoration(
        color: isDark ? Colors.grey.shade800 : Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? Colors.grey.shade600 : Colors.blue.shade100,
          width: 1,
        ),
      ),
      margin: const EdgeInsets.all(12), // Margin lebih kecil
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
            'Total',
            totalHabits.toString(),
            Icons.list,
            isDark,
          ),
          _buildStatItem(
            'Hari Ini',
            '$completedToday/$totalHabits',
            Icons.today,
            isDark,
          ),
          _buildStatItem(
            'Progress',
            '${(completionRate * 100).toStringAsFixed(0)}%',
            _getProgressIcon(completionRate),
            isDark,
            progress: completionRate,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    String label,
    String value,
    IconData icon,
    bool isDark, {
    double? progress,
  }) {
    final Color primaryColor =
        isDark ? Colors.blue.shade300 : Colors.blue.shade700;
    final Color textColor = isDark ? Colors.white : Colors.grey.shade800;
    final Color secondaryTextColor =
        isDark ? Colors.grey.shade300 : Colors.grey.shade600;

    Color valueColor = primaryColor;

    if (progress != null) {
      if (progress == 0) {
        valueColor = isDark ? Colors.grey.shade400 : Colors.grey.shade600;
      } else if (progress < 0.5) {
        valueColor = isDark ? Colors.orange.shade300 : Colors.orange.shade600;
      } else if (progress < 1.0) {
        valueColor = isDark ? Colors.blue.shade300 : Colors.blue.shade600;
      } else {
        valueColor = isDark ? Colors.green.shade300 : Colors.green.shade600;
      }
    }

    return Column(
      children: [
        // Icon dengan background circle (lebih kecil)
        Container(
          width: 36, // Lebih kecil (dari 50)
          height: 36, // Lebih kecil (dari 50)
          decoration: BoxDecoration(
            color: isDark ? Colors.grey.shade700 : Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: isDark ? Colors.black54 : Colors.grey.shade300,
                blurRadius: 2, // Shadow lebih kecil
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Icon(
            icon,
            size: 18, // Icon lebih kecil (dari 24)
            color: primaryColor,
          ),
        ),
        const SizedBox(height: 6), // Spacing lebih kecil

        // Value dengan emphasis (lebih kecil)
        Text(
          value,
          style: TextStyle(
            fontSize: 16, // Lebih kecil (dari 20)
            fontWeight: FontWeight.bold,
            color: valueColor,
          ),
        ),

        // Label (lebih kecil)
        Text(
          label,
          style: TextStyle(
            fontSize: 10, // Lebih kecil (dari 12)
            color: secondaryTextColor,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  IconData _getProgressIcon(double progress) {
    if (progress == 0) {
      return Icons.trending_flat;
    } else if (progress < 0.3) {
      return Icons.trending_down;
    } else if (progress < 0.7) {
      return Icons.trending_up;
    } else {
      return Icons.trending_up_rounded;
    }
  }
}
