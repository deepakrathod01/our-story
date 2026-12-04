import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color background = Color(0xFF0B0C18);
  static const Color surface = Color(0xFF171827);
  static const Color rose = Color(0xFFD69BAA);
  static const Color champagne = Color(0xFFEAD5B5);
  static const Color textPrimary = Color(0xFFF7EFF0);
  static const Color textSecondary = Color(0xFFAAA4B5);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: rose,
        secondary: champagne,
        surface: surface,
      ),
      useMaterial3: true,
    );
  }
}
