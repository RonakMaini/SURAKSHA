import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color background = Color(0xFF08121F);
  static const Color surface = Color(0xFF142438);
  static const Color primary = Color(0xFF35C6B0);
  static const Color textPrimary = Color(0xFFF5F7FA);
  static const Color textSecondary = Color(0xFF9AABBD);

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    colorScheme: const ColorScheme.dark(primary: primary, surface: surface),
    useMaterial3: true,
    fontFamily: 'Roboto',
  );
}
