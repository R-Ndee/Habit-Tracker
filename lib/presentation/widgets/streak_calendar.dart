import 'package:flutter/material.dart';
import 'package:habit_tracker/data/services/calendart_service.dart';
import '../../data/models/calendar_day.dart';
import '../../data/models/habit_model.dart';

class StreakCalendar extends StatefulWidget {
  final List<HabitModel> habits;

  const StreakCalendar({super.key, required this.habits});

  @override
  State<StreakCalendar> createState() => _StreakCalendarState();
}

class _StreakCalendarState extends State<StreakCalendar> {
  DateTime _focusedDate = DateTime.now();

  void _previousMonth() {
    setState(() {
      _focusedDate = DateTime(_focusedDate.year, _focusedDate.month - 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _focusedDate = DateTime(_focusedDate.year, _focusedDate.month + 1);
    });
  }

  void _goToToday() {
    setState(() {
      _focusedDate = DateTime.now();
    });
  }

  @override
  Widget build(BuildContext context) {
    final calendarDays =
        CalendarService.generateCalendarDays(_focusedDate, widget.habits);
    final monthName = _getMonthName(_focusedDate.month);
    final year = _focusedDate.year;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header dengan navigation (lebih compact)
          _buildCalendarHeader(monthName, year),
          const SizedBox(height: 12),

          // Day labels (lebih kecil)
          _buildDayLabels(),
          const SizedBox(height: 4),

          // Calendar grid (lebih kecil)
          _buildCalendarGrid(calendarDays),

          // Legend (lebih kecil)
          _buildLegend(),
        ],
      ),
    );
  }

  Widget _buildCalendarHeader(String monthName, int year) {
    final isCurrentMonth = _focusedDate.month == DateTime.now().month &&
        _focusedDate.year == DateTime.now().year;

    return Row(
      children: [
        Text(
          '$monthName $year',
          style: TextStyle(
            fontSize: 16, // Lebih kecil
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const Spacer(),

        // Previous month button (lebih kecil)
        IconButton(
          icon: const Icon(Icons.chevron_left, size: 20),
          onPressed: _previousMonth,
          tooltip: 'Bulan sebelumnya',
          padding: const EdgeInsets.all(4),
          constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
        ),

        // Today button (lebih kecil)
        if (!isCurrentMonth)
          TextButton(
            onPressed: _goToToday,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              minimumSize: const Size(0, 0),
            ),
            child: Text(
              'Today',
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),

        // Next month button (lebih kecil)
        IconButton(
          icon: const Icon(Icons.chevron_right, size: 20),
          onPressed: _nextMonth,
          tooltip: 'Bulan berikutnya',
          padding: const EdgeInsets.all(4),
          constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
        ),
      ],
    );
  }

  Widget _buildDayLabels() {
    const List<String> dayLabels = [
      'S',
      'S',
      'R',
      'K',
      'J',
      'S',
      'M'
    ]; // Singkat

    return Row(
      children: dayLabels.map((label) {
        return Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10, // Lebih kecil
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCalendarGrid(List<CalendarDay> calendarDays) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 2, // Lebih rapat
        crossAxisSpacing: 2, // Lebih rapat
        childAspectRatio: 1.0, // Kotak persegi
      ),
      itemCount: calendarDays.length,
      itemBuilder: (context, index) {
        final day = calendarDays[index];
        return _buildDayCell(day);
      },
    );
  }

  Widget _buildDayCell(CalendarDay day) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final ColorScheme colors = Theme.of(context).colorScheme;

    // REVISI: Sistem warna berdasarkan persentase completion
    // Semakin tinggi persentase, semakin HIJAU TUA/PADAT
    Color cellColor;

    if (day.completionRate == 0) {
      // 0% - Tidak ada task selesai (ABU-ABU)
      cellColor = isDark ? Colors.grey.shade800 : Colors.grey.shade200;
    } else if (day.completionRate <= 0.2) {
      // 1-20% - HIJAU SANGAT MUDA
      cellColor = isDark
          ? Colors.green.shade900
          : Colors.green.shade200;
    } else if (day.completionRate <= 0.4) {
      // 21-40% - HIJAU MUDA
      cellColor = isDark
          ? Colors.green.shade800
          : Colors.green.shade300;
    } else if (day.completionRate <= 0.6) {
      // 41-60% - HIJAU SEDANG
      cellColor = isDark
          ? Colors.green.shade600
          : Colors.green.shade400;
    } else if (day.completionRate <= 0.8) {
      // 61-80% - HIJAU AGAK TUA
      cellColor = isDark
          ? Colors.green.shade400
          : Colors.green.shade600;
    } else if (day.completionRate < 1.0) {
      // 81-99% - HIJAU TUA
      cellColor = isDark
          ? Colors.green.shade200
          : Colors.green.shade800;
    } else {
      // 100% - HIJAU PALING TUA/PADAT
      cellColor = isDark
          ? Colors.green.shade200
          : Colors.green.shade900;
    }

    // Text color: putih untuk warna gelap, hitam untuk warna terang
    final bool isDarkCell = _isColorDark(cellColor);
    final textColor = isDarkCell ? Colors.white : Colors.black;

    return Tooltip(
      message:
          '${day.date.day}/${day.date.month}/${day.date.year}\n${day.completionLabel}',
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: cellColor,
          borderRadius: BorderRadius.circular(4),
          border: day.isToday
              ? Border.all(
                  color: colors.primary,
                  width: 1.5,
                )
              : null,
        ),
        child: Center(
          child: Text(
            day.dayLabel,
            style: TextStyle(
              fontSize: 10,
              fontWeight: day.isToday ? FontWeight.bold : FontWeight.normal,
              color:
                  day.isCurrentMonth ? textColor : textColor.withOpacity(0.4),
            ),
          ),
        ),
      ),
    );
  }

  // Helper function untuk menentukan apakah warna tergolong dark
  bool _isColorDark(Color color) {
    final brightness =
        (color.red * 299 + color.green * 587 + color.blue * 114) / 1000;
    return brightness < 128;
  }

  Widget _buildLegend() {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildLegendItem(
              '0%', isDark ? Colors.grey.shade800 : Colors.grey.shade200),
          _buildLegendItem(
              '20%', isDark ? Colors.green.shade900 : Colors.green.shade200),
          _buildLegendItem(
              '60%', isDark ? Colors.green.shade500 : Colors.green.shade600),
          _buildLegendItem(
              '100%', isDark ? Colors.green.shade200 : Colors.green.shade900)
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 10, // Lebih kecil
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 9, // Lebih kecil
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  String _getMonthName(int month) {
    const monthNames = [
      'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', // Nama bulan disingkat
      'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'
    ];
    return monthNames[month - 1];
  }
}
