import 'package:flutter/material.dart';
import '../../../notifications/notification_service.dart';
import '../../../storage/local_storage.dart';
import '../../../theme/app_colors.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  late bool _enabled;
  late TimeOfDay _selectedTime;

  @override
  void initState() {
    super.initState();
    _enabled = LocalStorage.instance.workoutRemindersEnabled;
    _selectedTime = LocalStorage.instance.workoutReminderTime;
  }

  Future<void> _saveSettings() async {
    await LocalStorage.instance.setWorkoutRemindersEnabled(_enabled);
    await LocalStorage.instance.setWorkoutReminderTime(_selectedTime);

    if (_enabled) {
      await NotificationService.instance.scheduleDailyWorkoutReminder(
        hour: _selectedTime.hour,
        minute: _selectedTime.minute,
      );
    } else {
      await NotificationService.instance.cancelWorkoutReminder();
    }

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_enabled
            ? 'Workout reminders set for ${_selectedTime.format(context)}.'
            : 'Workout reminders disabled.'),
      ),
    );
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.neonCyan,
              onPrimary: Colors.black,
              surface: AppColors.surface,
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: const Text('Notification Settings'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Daily workout reminders',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
            const SizedBox(height: 12),
            SwitchListTile(
              value: _enabled,
              onChanged: (value) => setState(() => _enabled = value),
              activeThumbColor: AppColors.neonCyan,
              activeTrackColor: AppColors.neonCyan.withOpacity(0.35),
              title: const Text('Enable reminders',
                  style: TextStyle(color: Colors.white)),
              subtitle: const Text('Receive a quick training prompt each day.',
                  style: TextStyle(color: AppColors.slate)),
            ),
            const SizedBox(height: 18),
            ListTile(
              tileColor: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: const Text('Reminder time',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w600)),
              subtitle: Text(_selectedTime.format(context),
                  style: const TextStyle(color: AppColors.slate)),
              trailing:
                  const Icon(Icons.access_time, color: AppColors.neonCyan),
              onTap: _enabled ? _pickTime : null,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _saveSettings,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.neonCyan,
                foregroundColor: Colors.black,
                minimumSize: const Size.fromHeight(50),
              ),
              child: const Text('Save Reminder Settings'),
            ),
            const SizedBox(height: 18),
            const Text(
              'Tip: Use the reminder to keep your session short and consistent. The app sends a 3–4 minute workout prompt when enabled.',
              style: TextStyle(color: AppColors.slate),
            ),
          ],
        ),
      ),
    );
  }
}
