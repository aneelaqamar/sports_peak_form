import 'package:flutter/material.dart';

/// Dark + neon accent palette used across the app to achieve a cinematic,
/// futuristic fitness UI inspired by the design reference.
class AppColors {
  AppColors._();

  // Backgrounds
  static const background = Color(0xFF071021); // near-black navy
  static const surface = Color(0xFF0E1A28);
  static const surfaceElevated = Color(0xFF12222F);

  // Neon accents
  static const neonGreen = Color(0xFF00F5A0);
  static const neonCyan = Color(0xFF00E5FF);
  static const neonPurple = Color(0xFF7C3AED);

  // Muted neutrals for text and subtle UI
  static const muted = Color(0xFF9AA6B2);
  static const subtle = Color(0xFF21313F);

  // Highlights / statuses
  static const success = Color(0xFF2DD4BF);
  static const warning = Color(0xFFFFC107);
  static const danger = Color(0xFFFF6B6B);

  static const gradientNeon = LinearGradient(
    colors: [neonCyan, neonGreen],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const medalGold = Color(0xFFFFC84A);
  static const medalSilver = Color(0xFFD1D5DB);
  static const medalBronze = Color(0xFFB87333);

  // Compatibility aliases for existing code (maps legacy names to the new
  // dark/neon palette) so older widgets keep working without refactors.
  static const navy = surfaceElevated;
  static const accent = neonCyan;
  static const accentLight = Color(0xFF071A20);
  static const accentDark = neonGreen;
  static const slate = muted;
  static const lightGrey = surface;
  static const midGrey = subtle;
  static const navyLight = surface;
  static const green = success;
  static const amber = warning;
  static const red = danger;

  // Risk aliases used by readiness UI
  static const riskLow = success;
  static const riskMedium = warning;
  static const riskHigh = danger;
}
