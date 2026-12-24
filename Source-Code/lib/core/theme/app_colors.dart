import 'package:material_ui/material_ui.dart';

/// Blue & White civic design palette optimized for clarity, trust, and
/// high-contrast readability across all age groups.
class AppColors {
  AppColors._();

  // Primary Blue & White brand palette
  static const Color primary = Color(0xFF1565C0); // Civic Royal Blue
  static const Color primaryDark = Color(0xFF0D47A1); // Deep Navy Blue
  static const Color primaryLight = Color(0xFF1E88E5); // Friendly Sky Blue
  static const Color primarySoft = Color(0xFFE3F0FC); // Soft Ice Blue tint
  static const Color primaryUltraSoft = Color(0xFFF0F6FE); // Subtle Blue wash

  // Supporting harmonious tones
  static const Color secondary = Color(0xFF0288D1); // Clear Ocean Blue
  static const Color secondarySoft = Color(0xFFE1F3FB);
  static const Color accentIndigo = Color(0xFF3949AB); // Royal Indigo Blue
  static const Color accentSlateBlue = Color(0xFF2C5F8A); // Calm Steel Blue

  // Light neutrals (crisp white cards over soft ice-blue canvas)
  static const Color backgroundLight = Color(0xFFF4F8FD);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFD6E3F3);
  static const Color textPrimaryLight = Color(0xFF0F2440);
  static const Color textSecondaryLight = Color(0xFF465E7B);

  // Dark neutrals (deep navy surfaces with luminous sky blue accents)
  static const Color backgroundDark = Color(0xFF0B1422);
  static const Color surfaceDark = Color(0xFF132033);
  static const Color surfaceElevatedDark = Color(0xFF192A42);
  static const Color borderDark = Color(0xFF22354E);
  static const Color primaryOnDark = Color(0xFF64B5F6);
  static const Color primaryContainerDark = Color(0xFF1A3556);
  static const Color textPrimaryDark = Color(0xFFEEF4FC);
  static const Color textSecondaryDark = Color(0xFFA3B8D0);

  // Semantic status colors (accessible contrast on soft white/blue surfaces)
  static const Color success = Color(0xFF1A7F5A);
  static const Color successSoft = Color(0xFFE3F5EE);
  static const Color warning = Color(0xFFB86200);
  static const Color warningSoft = Color(0xFFFFF3E0);
  static const Color error = Color(0xFFC62828);
  static const Color errorSoft = Color(0xFFFDECEC);

  // Reusable blue gradient
  static const LinearGradient heroGradient = LinearGradient(
    colors: [primaryDark, primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
