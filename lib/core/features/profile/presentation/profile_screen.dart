import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../theme/app_colors.dart';
import '../../../models/user.dart';
import '../../../widgets/section_header.dart';
import '../../../storage/local_storage.dart';
import '../providers/gamification_providers.dart';
import 'notification_settings_screen.dart';
import 'privacy_screen.dart';
import 'nutrition_log_screen.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  static AppUser get user => AppUser.demo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = LocalStorage.instance.name;
    final initials = name.isNotEmpty ? name.substring(0, 1).toUpperCase() : '?';

    // Watch providers for real-time updates
    final earnedBadges = ref.watch(earnedBadgesProvider);
    final level = ref.watch(userLevelProvider);
    final levelName = ref.watch(levelNameProvider);
    final xpProgress = ref.watch(xpProgressProvider);
    final totalXP = ref.watch(currentXPProvider);
    final xpNeeded = ref.watch(xpToNextLevelProvider);
    final totalSessions = ref.watch(totalSessionsProvider);
    final currentStreak = ref.watch(currentStreakProvider);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        children: [
          // Profile header with level and XP
          Row(
            children: [
              CircleAvatar(
                radius: 36,
                backgroundColor: AppColors.accent,
                child: Text(initials,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: Theme.of(context).textTheme.titleLarge),
                    Text('${user.sport} · ${user.position}',
                        style: const TextStyle(
                            color: AppColors.slate, fontSize: 13)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                              color: AppColors.accentLight,
                              borderRadius: BorderRadius.circular(12)),
                          child: Text('Level $level',
                              style: const TextStyle(
                                  color: AppColors.accentDark,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('$totalXP / $xpNeeded XP',
                                  style: const TextStyle(
                                      fontSize: 10, color: AppColors.slate)),
                              const SizedBox(height: 4),
                              LinearProgressIndicator(
                                  value: xpProgress,
                                  minHeight: 4,
                                  backgroundColor: AppColors.lightGrey,
                                  color: AppColors.accent),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    shape: const RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(24))),
                    builder: (context) => Padding(
                      padding: EdgeInsets.only(
                          bottom: MediaQuery.of(context).viewInsets.bottom,
                          left: 24,
                          right: 24,
                          top: 24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Edit Profile',
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.navy)),
                          const SizedBox(height: 16),
                          const TextField(
                              decoration: InputDecoration(
                                  labelText: 'Sport Category',
                                  hintText: 'e.g. Track & Field')),
                          const SizedBox(height: 12),
                          const Row(
                            children: [
                              Expanded(
                                  child: TextField(
                                      decoration: InputDecoration(
                                          labelText: 'Age',
                                          hintText: 'e.g. 24'))),
                              SizedBox(width: 12),
                              Expanded(
                                  child: TextField(
                                      decoration: InputDecoration(
                                          labelText: 'Height',
                                          hintText: 'e.g. 5\'10"'))),
                              SizedBox(width: 12),
                              Expanded(
                                  child: TextField(
                                      decoration: InputDecoration(
                                          labelText: 'Weight',
                                          hintText: 'e.g. 165 lbs'))),
                            ],
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Save Changes')),
                          ),
                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.edit_outlined, color: AppColors.navy),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Stats row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _DemoStat(label: 'Age', value: '${user.age}'),
              _DemoStat(label: 'Height', value: user.height),
              _DemoStat(label: 'Weight', value: user.weight),
            ],
          ),
          const SizedBox(height: 20),

          // Training stats
          Row(
            children: [
              Expanded(
                  child: _StatBox(value: '$totalSessions', label: 'Sessions')),
              const SizedBox(width: 10),
              Expanded(
                  child:
                      _StatBox(value: '$currentStreak', label: 'Day Streak')),
              const SizedBox(width: 10),
              Expanded(child: _StatBox(value: levelName, label: 'Rank')),
            ],
          ),
          const SizedBox(height: 20),
          Card(
            color: AppColors.surfaceElevated,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.neonCyan.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.notifications_active_outlined,
                    color: AppColors.neonCyan),
              ),
              title: const Text('Workout Reminder',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              subtitle: Text(
                LocalStorage.instance.workoutRemindersEnabled
                    ? 'Daily at ${LocalStorage.instance.workoutReminderTime.format(context)}'
                    : 'Tap to enable your short daily workout reminder',
                style: const TextStyle(color: AppColors.slate),
              ),
              trailing:
                  const Icon(Icons.chevron_right, color: AppColors.neonCyan),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => const NotificationSettingsScreen())),
            ),
          ),
          const SizedBox(height: 28),

          // Goals section
          const SectionHeader(title: 'Goals'),
          ...user.goals.map(
            (g) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  const Icon(Icons.flag_rounded,
                      size: 20, color: AppColors.accent),
                  const SizedBox(width: 12),
                  Expanded(
                      child: Text(g,
                          style: const TextStyle(
                              color: AppColors.slate, fontSize: 15))),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Badges section - dynamic from provider
          const SectionHeader(title: 'Earned Badges'),
          if (earnedBadges.isEmpty)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Center(
                child: Text(
                  'Keep training to earn badges!',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.slate,
                      ),
                ),
              ),
            )
          else
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: earnedBadges
                  .map(
                    (badge) => Tooltip(
                      message: '${badge.name}\n${badge.description}',
                      child: Container(
                        width: 78,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.midGrey),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.02),
                                blurRadius: 10,
                                offset: const Offset(0, 4)),
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(badge.emoji,
                                style: const TextStyle(fontSize: 26)),
                            const SizedBox(height: 8),
                            Text(badge.name,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontSize: 9,
                                    color: AppColors.slate,
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          const SizedBox(height: 28),

          // Settings
          Card(
            child: Column(
              children: [
                ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  leading: const Icon(Icons.notifications_active_outlined,
                      color: AppColors.accent),
                  title: const Text('Workout Reminders',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(
                    LocalStorage.instance.workoutRemindersEnabled
                        ? 'Daily at ${LocalStorage.instance.workoutReminderTime.format(context)}'
                        : 'Disabled',
                    style: const TextStyle(color: AppColors.slate),
                  ),
                  trailing:
                      const Icon(Icons.chevron_right, color: AppColors.midGrey),
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => const NotificationSettingsScreen())),
                ),
                const Divider(height: 1),
                ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  leading: const Icon(Icons.restaurant_outlined,
                      color: AppColors.accent),
                  title: const Text('Nutrition Log',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  trailing:
                      const Icon(Icons.chevron_right, color: AppColors.midGrey),
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => const NutritionLogScreen())),
                ),
                const Divider(height: 1),
                ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  leading: const Icon(Icons.privacy_tip_outlined,
                      color: AppColors.accent),
                  title: const Text('Privacy & Guidelines',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  trailing:
                      const Icon(Icons.chevron_right, color: AppColors.midGrey),
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => const PrivacyScreen()));
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  leading:
                      const Icon(Icons.logout_rounded, color: AppColors.red),
                  title: const Text('Log Out',
                      style: TextStyle(
                          color: AppColors.red, fontWeight: FontWeight.bold)),
                  onTap: () async {
                    await LocalStorage.instance.clearUserData();
                    if (!context.mounted) return;
                    // Redirect to login/signup screen
                    context.go('/login');
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String value;
  final String label;
  const _StatBox({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.midGrey),
      ),
      child: Column(
        children: [
          Text(value,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.navy)),
          const SizedBox(height: 4),
          Text(label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, color: AppColors.slate)),
        ],
      ),
    );
  }
}

class _DemoStat extends StatelessWidget {
  final String label;
  final String value;
  const _DemoStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.navy)),
        Text(label,
            style: const TextStyle(fontSize: 12, color: AppColors.slate)),
      ],
    );
  }
}
