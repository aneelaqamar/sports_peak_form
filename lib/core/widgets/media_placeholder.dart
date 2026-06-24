import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Placeholder for thumbnails/video frames so the UI doesn't depend on
/// network image assets. Swap with `cached_network_image` or a real
/// `VideoPlayer` frame once media URLs come from the backend.
class MediaPlaceholder extends StatelessWidget {
  final double height;
  final IconData icon;
  final String? label;
  final BorderRadius? borderRadius;

  const MediaPlaceholder({
    super.key,
    this.height = 180,
    this.icon = Icons.play_circle_fill_rounded,
    this.label,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: borderRadius ?? BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.navy, AppColors.navyLight],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white70, size: 36),
            if (label != null) ...[
              const SizedBox(height: 8),
              Text(label!, style: const TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          ],
        ),
      ),
    );
  }
}
