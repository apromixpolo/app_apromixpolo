import 'package:material_ui/material_ui.dart';

/// Colors taken from the approved design system (black and forest green).
abstract final class AppTheme {
  static final light = _build(_light);
  static final dark = _build(_dark);

  static ThemeData _build(ColorScheme scheme) => ThemeData(
        colorScheme: scheme,
        scaffoldBackgroundColor: scheme.surface,
        // Falls back to the system font until the font files are added.
        fontFamily: 'AfacadFlux',
        appBarTheme: AppBarTheme(
          backgroundColor: scheme.surface,
          scrolledUnderElevation: 0,
        ),
        cardTheme: CardThemeData(
          margin: EdgeInsets.zero,
          elevation: 0,
          color: scheme.surfaceContainerLow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: scheme.outlineVariant),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: scheme.surfaceContainer,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: scheme.outlineVariant),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: scheme.outlineVariant),
          ),
        ),
      );

  static const _light = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF04471C),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFB1F2B6),
    onPrimaryContainer: Color(0xFF002109),
    secondary: Color(0xFF5C613F),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFE1E6BB),
    onSecondaryContainer: Color(0xFF191E04),
    tertiary: Color(0xFF645D5D),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFEBE0E0),
    onTertiaryContainer: Color(0xFF201A1A),
    error: Color(0xFFBA1A1A),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFFDAD6),
    onErrorContainer: Color(0xFF93000A),
    surface: Color(0xFFF7F8F5),
    surfaceDim: Color(0xFFD8DFD4),
    surfaceBright: Color(0xFFF7F8F5),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFF1F3EE),
    surfaceContainer: Color(0xFFE9EDE6),
    surfaceContainerHigh: Color(0xFFE1E6DD),
    surfaceContainerHighest: Color(0xFFD8DFD4),
    onSurface: Color(0xFF141C16),
    onSurfaceVariant: Color(0xFF414940),
    outline: Color(0xFF716969),
    outlineVariant: Color(0xFFC0C9BD),
    inverseSurface: Color(0xFF0D2818),
    onInverseSurface: Color(0xFFE6EDE6),
    inversePrimary: Color(0xFF96D59C),
  );

  static const _dark = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF7A997C),
    onPrimary: Color(0xFF041407),
    primaryContainer: Color(0xFF1A2E20),
    onPrimaryContainer: Color(0xFFB4CCB6),
    secondary: Color(0xFF9EA384),
    onSecondary: Color(0xFF181A0A),
    secondaryContainer: Color(0xFF2C301E),
    onSecondaryContainer: Color(0xFFCFD4B6),
    tertiary: Color(0xFFA89F9F),
    onTertiary: Color(0xFF1A1616),
    tertiaryContainer: Color(0xFF2B2626),
    onTertiaryContainer: Color(0xFFDFD7D7),
    error: Color(0xFFF2B8B5),
    onError: Color(0xFF601410),
    errorContainer: Color(0xFF8C1D18),
    onErrorContainer: Color(0xFFF9DEDC),
    surface: Color(0xFF020202),
    surfaceDim: Color(0xFF020202),
    surfaceBright: Color(0xFF212722),
    surfaceContainerLowest: Color(0xFF020202),
    surfaceContainerLow: Color(0xFF090B09),
    surfaceContainer: Color(0xFF0E110F),
    surfaceContainerHigh: Color(0xFF141815),
    surfaceContainerHighest: Color(0xFF1A1F1B),
    onSurface: Color(0xFFE2E6E2),
    onSurfaceVariant: Color(0xFF9BA39B),
    outline: Color(0xFF788078),
    outlineVariant: Color(0xFF272D28),
    inverseSurface: Color(0xFFE2E6E2),
    onInverseSurface: Color(0xFF141C16),
    inversePrimary: Color(0xFF04471C),
  );
}
