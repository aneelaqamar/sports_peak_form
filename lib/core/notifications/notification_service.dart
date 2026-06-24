import 'package:awesome_notifications/awesome_notifications.dart';
import '../theme/app_colors.dart';

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  Future<void> initialize() async {
    await AwesomeNotifications().initialize(
      null,
      [
        NotificationChannel(
          channelKey: 'workout_reminder',
          channelName: 'Workout Reminders',
          channelDescription: 'Daily training reminder notifications',
          defaultColor: AppColors.neonCyan,
          ledColor: AppColors.neonGreen,
          importance: NotificationImportance.High,
          channelShowBadge: true,
          enableLights: true,
          enableVibration: true,
        ),
      ],
    );
  }

  Future<void> scheduleDailyWorkoutReminder({
    required int hour,
    required int minute,
    String title = 'Peak Form Reminder',
    String body = 'Your 3–4 minute training session is ready. Tap to power up.',
  }) async {
    await cancelWorkoutReminder();

    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: 0,
        channelKey: 'workout_reminder',
        title: title,
        body: body,
        notificationLayout: NotificationLayout.Default,
        color: AppColors.neonCyan,
      ),
      schedule: NotificationCalendar(
        hour: hour,
        minute: minute,
        second: 0,
        repeats: true,
      ),
    );
  }

  Future<void> cancelWorkoutReminder() async {
    await AwesomeNotifications().cancel(0);
  }
}
