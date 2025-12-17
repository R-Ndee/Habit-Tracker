// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:timezone/timezone.dart' as tz;
// import 'package:timezone/data/latest.dart' as tz;

// class NotificationService {
//   static final NotificationService _instance = NotificationService._internal();
  
//   factory NotificationService() {
//     return _instance;
//   }
  
//   NotificationService._internal();
  
//   late FlutterLocalNotificationsPlugin _notifications;

//   Future<void> initialize() async {
//     _notifications = FlutterLocalNotificationsPlugin();
    
//     // Initialize timezone database
//     tz.initializeTimeZones();
    
//     // Setup notification channels (Android)
//     const AndroidInitializationSettings androidSettings = 
//         AndroidInitializationSettings('@mipmap/ic_launcher');
    
//     const DarwinInitializationSettings iosSettings = 
//         DarwinInitializationSettings(
//       requestAlertPermission: true,
//       requestBadgePermission: true,
//       requestSoundPermission: true,
//     );
    
//     const InitializationSettings settings = InitializationSettings(
//       android: androidSettings,
//       iOS: iosSettings,
//     );
    
//     await _notifications.initialize(settings);
//   }

//   // Daily reminder at 8:00 AM - FIXED
//   Future<void> scheduleDailyReminder() async {
//     await _notifications.zonedSchedule(
//       0,
//       'Habit Tracker Reminder',
//       'Jangan lupa checklist habits hari ini! 🎯',
//       _nextInstanceOfTime(8, 0),
//       const NotificationDetails(
//         android: AndroidNotificationDetails(
//           'daily_reminder',
//           'Daily Reminder',
//           channelDescription: 'Daily habit reminder',
//           importance: Importance.high,
//         ),
//         iOS: DarwinNotificationDetails(
//           categoryIdentifier: 'daily_reminder',
//         ),
//       ),
//       androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
//       // HAPUS uiLocalNotificationDateInterpretation - SUDAH TIDAK DIPAKAI
//       matchDateTimeComponents: DateTimeComponents.time,
//     );
//   }

//   // Progress notification
//   Future<void> showProgressNotification(int completed, int total) async {
//     await _notifications.show(
//       1,
//       'Progress Hari Ini',
//       'Kamu sudah menyelesaikan $completed/$total habits! 🎉',
//       const NotificationDetails(
//         android: AndroidNotificationDetails(
//           'progress',
//           'Progress Update',
//           channelDescription: 'Daily progress notification',
//           importance: Importance.defaultImportance,
//         ),
//         iOS: DarwinNotificationDetails(
//           categoryIdentifier: 'progress',
//         ),
//       ),
//     );
//   }

//   // Streak reminder
//   Future<void> showStreakNotification(int streakDays) async {
//     await _notifications.show(
//       2,
//       'Streak 🔥',
//       'Kamu sedang streak $streakDays hari! Pertahankan!',
//       const NotificationDetails(
//         android: AndroidNotificationDetails(
//           'streak',
//           'Streak Reminder',
//           channelDescription: 'Streak notification',
//           importance: Importance.high,
//         ),
//         iOS: DarwinNotificationDetails(
//           categoryIdentifier: 'streak',
//         ),
//       ),
//     );
//   }

//   // Completion celebration notification
//   Future<void> showCompletionNotification(int totalHabits) async {
//     await _notifications.show(
//       3,
//       'Selamat! 🎉',
//       'Kamu sudah menyelesaikan semua $totalHabits habits hari ini!',
//       const NotificationDetails(
//         android: AndroidNotificationDetails(
//           'completion',
//           'Completion Celebration',
//           channelDescription: 'Completion celebration notification',
//           importance: Importance.high,
//         ),
//         iOS: DarwinNotificationDetails(
//           categoryIdentifier: 'completion',
//         ),
//       ),
//     );
//   }

//   // Helper untuk schedule time
//   tz.TZDateTime _nextInstanceOfTime(int hour, int minute) {
//     final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
//     tz.TZDateTime scheduledDate = tz.TZDateTime(
//       tz.local, 
//       now.year, 
//       now.month, 
//       now.day, 
//       hour, 
//       minute
//     );
    
//     if (scheduledDate.isBefore(now)) {
//       scheduledDate = scheduledDate.add(const Duration(days: 1));
//     }
    
//     return scheduledDate;
//   }

//   // Cancel semua notifications
//   Future<void> cancelAllNotifications() async {
//     await _notifications.cancelAll();
//   }
// }