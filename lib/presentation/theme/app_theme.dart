import 'package:material_ui/material_ui.dart';

import '../../domain/models/enums.dart';

class AppTheme {
  const AppTheme._();

  static const Color seedColor = Color(0xFF1565C0);

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.light,
    );
    return _base(scheme);
  }

  static ThemeData dark() {
    final scheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.dark,
    );
    return _base(scheme);
  }

  static ThemeData _base(ColorScheme scheme) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
      ),
    );
  }

  static Color healthColor(HeadroomHealth health, Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return switch (health) {
      HeadroomHealth.safe =>
        isDark ? const Color(0xFF66BB6A) : const Color(0xFF2E7D32),
      HeadroomHealth.warning =>
        isDark ? const Color(0xFFFFB74D) : const Color(0xFFEF6C00),
      HeadroomHealth.belowMinimum ||
      HeadroomHealth.unreachable =>
        isDark ? const Color(0xFFEF5350) : const Color(0xFFC62828),
      HeadroomHealth.noClasses =>
        isDark ? const Color(0xFF90A4AE) : const Color(0xFF607D8B),
    };
  }
}
