import 'package:material_ui/material_ui.dart';

/// Raw colours from the brief. Widgets never use these directly;
/// they read [ThemeData.colorScheme] so light and dark mode stay in sync.
abstract final class AppPalette {
  // Brief palette.
  static const Color brand = Color(0xFF0891B2);
  static const Color brandSoft = Color(0xFFE6F6FA);
  static const Color ink = Color(0xFF0F2530);
  static const Color danger = Color(0xFFE5484D);

  // Neutrals derived from the brief's ink colour.
  static const Color white = Color(0xFFFFFFFF);
  static const Color mist = Color(0xFFF4F8FA);
  static const Color line = Color(0xFFD9E3E8);
  static const Color lineSoft = Color(0xFFE8EEF1);
  static const Color placeholder = Color(0xFFDDE4EA);
  static const Color slate = Color(0xFF5B6E77);

  // Dark mode variants.
  static const Color brandOnDark = Color(0xFF38C3E0);
  static const Color brandSoftDark = Color(0xFF0E3A47);
  static const Color night = Color(0xFF0A1A21);
  static const Color nightRaised = Color(0xFF12262F);
  static const Color nightLine = Color(0xFF24404B);
  static const Color nightText = Color(0xFFE4F0F3);
  static const Color nightMuted = Color(0xFF93AAB3);
  static const Color dangerOnDark = Color(0xFFFF6B6F);

  // Warm accent for the snackbar "Retry" action, as in the wireframe.
  static const Color retryAccent = Color(0xFFF5A524);
}
