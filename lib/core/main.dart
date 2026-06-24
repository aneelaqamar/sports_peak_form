import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'notifications/notification_service.dart';
import 'theme/app_theme.dart';
import 'storage/local_storage.dart';
import 'routing/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorage.instance.init();
  await NotificationService.instance.initialize();
  if (LocalStorage.instance.workoutRemindersEnabled) {
    final time = LocalStorage.instance.workoutReminderTime;
    await NotificationService.instance.scheduleDailyWorkoutReminder(
      hour: time.hour,
      minute: time.minute,
    );
  }
  runApp(const ProviderScope(child: PeakFormApp()));
}

class PeakFormApp extends StatelessWidget {
  const PeakFormApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Peak Form',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      routerConfig: appRouter,
    );
  }
}
