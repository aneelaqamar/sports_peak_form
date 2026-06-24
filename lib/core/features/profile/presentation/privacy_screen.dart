import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy & Guidelines'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Icon(Icons.privacy_tip_outlined, size: 64, color: AppColors.accent),
          const SizedBox(height: 24),
          Text('Community Guidelines', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          const Text(
            'Peak Form is a community dedicated to athletes of all levels. '
            'We expect all members to treat each other with respect, offer constructive '
            'encouragement, and maintain a safe environment for sharing progress.',
            style: TextStyle(color: AppColors.slate, height: 1.5, fontSize: 15),
          ),
          const SizedBox(height: 32),
          Text('Data & Privacy', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          const Text(
            'Your biometric data, training logs, and media uploads are securely stored. '
            'You retain full control over what you share publicly in the Gallery versus '
            'what is kept private for your personal training history.\n\n'
            'We never sell your personal data to third parties. Wearable integrations '
            '(like Garmin or Apple Health) only sync data explicitly approved by you.',
            style: TextStyle(color: AppColors.slate, height: 1.5, fontSize: 15),
          ),
          const SizedBox(height: 32),
          Text('Content Moderation', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          const Text(
            'To ensure the safety of our community, all video uploads to the Gallery '
            'are automatically scanned for inappropriate content. Flagged content will '
            'be reviewed by our moderation team.',
            style: TextStyle(color: AppColors.slate, height: 1.5, fontSize: 15),
          ),
          const SizedBox(height: 48),
          Center(
            child: Text(
              'Last updated: June 2026\nVersion 1.0.0',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.slate.withOpacity(0.6), fontSize: 13),
            ),
          )
        ],
      ),
    );
  }
}
