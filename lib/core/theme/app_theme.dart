import 'dart:ui' show FontFeature;

import 'package:material_ui/material_ui.dart';

/// Theme built from the design system: black and forest green, Afacad Flux
/// titles, Instrument Sans body and Source Code Pro numbers.
abstract final class AppTheme {
  static final light = _build(_light);
  static final dark = _build(_dark);

  static ThemeData _build(ColorScheme scheme) => ThemeData(
        colorScheme: scheme,
        scaffoldBackgroundColor: scheme.surface,
        fontFamily: 'InstrumentSans',
        textTheme: _textTheme(scheme),
        appBarTheme: AppBarTheme(
          backgroundColor: scheme.surface,
          scrolledUnderElevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          margin: EdgeInsets.zero,
          elevation: 0,
          color: scheme.surfaceContainerLow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppShapes.md),
            side: BorderSide(
              color: scheme.outlineVariant.withValues(alpha: 0.4),
            ),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: scheme.surfaceContainerHigh,
          elevation: 0,
          indicatorColor: scheme.primaryContainer,
          labelTextStyle: WidgetStatePropertyAll(
            TextStyle(
              fontFamily: 'InstrumentSans',
              fontSize: 12,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.3,
              color: scheme.onSurface,
            ),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(AppSpacing.touchTarget),
            shape: const StadiumBorder(),
            textStyle: const TextStyle(
              fontFamily: 'InstrumentSans',
              fontSize: 14,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.1,
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(0, AppSpacing.touchTarget),
            shape: const StadiumBorder(),
            side: BorderSide(color: scheme.outlineVariant),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            minimumSize: const Size(0, AppSpacing.touchTarget),
          ),
        ),
        chipTheme: ChipThemeData(
          shape: const StadiumBorder(),
          side: BorderSide(color: scheme.outlineVariant),
          backgroundColor: scheme.surfaceContainer,
          selectedColor: scheme.primaryContainer,
          labelStyle: TextStyle(
            fontFamily: 'InstrumentSans',
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: scheme.onSurface,
          ),
        ),
        dividerTheme: DividerThemeData(
          color: scheme.outlineVariant.withValues(alpha: 0.4),
          space: 1,
          thickness: 1,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: scheme.surfaceContainer,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          border: _inputBorder(scheme.outlineVariant),
          enabledBorder: _inputBorder(scheme.outlineVariant),
          focusedBorder: _inputBorder(scheme.primary),
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStatePropertyAll(scheme.onPrimary),
          trackColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? scheme.primary
                : scheme.surfaceContainerHighest,
          ),
          trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
        ),
      );

  static OutlineInputBorder _inputBorder(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppShapes.field),
        borderSide: BorderSide(color: color),
      );

  /// Type scale of the design system. Titles use Afacad Flux, the rest
  /// Instrument Sans.
  static TextTheme _textTheme(ColorScheme scheme) {
    TextStyle style(
      String family,
      double size,
      FontWeight weight,
      double height,
      double spacing,
    ) =>
        TextStyle(
          fontFamily: family,
          fontSize: size,
          fontWeight: weight,
          height: height / size,
          letterSpacing: spacing,
          color: scheme.onSurface,
        );

    const title = 'AfacadFlux';
    const body = 'InstrumentSans';
    return TextTheme(
      displayLarge: style(title, 40, FontWeight.w700, 48, -0.5),
      displayMedium: style(title, 30, FontWeight.w700, 36, -0.25),
      headlineLarge: style(title, 28, FontWeight.w600, 34, -0.2),
      headlineMedium: style(title, 22, FontWeight.w600, 28, 0),
      headlineSmall: style(title, 22, FontWeight.w600, 28, 0),
      titleLarge: style(title, 22, FontWeight.w600, 28, 0),
      titleMedium: style(body, 16, FontWeight.w600, 22, 0),
      titleSmall: style(body, 14, FontWeight.w600, 20, 0.1),
      bodyLarge: style(body, 16, FontWeight.w400, 24, 0),
      bodyMedium: style(body, 14, FontWeight.w400, 20, 0.1),
      bodySmall: style(body, 12, FontWeight.w400, 16, 0.3),
      labelLarge: style(body, 14, FontWeight.w600, 20, 0.1),
      labelMedium: style(body, 12, FontWeight.w500, 16, 0.3),
      labelSmall: style(body, 12, FontWeight.w500, 16, 0.3),
    );
  }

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

/// Spacing scale (dp) of the design system.
abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const section = 32.0;
  static const pageMargin = 16.0;
  static const touchTarget = 48.0;
}

/// Corner radii (dp) of the design system.
abstract final class AppShapes {
  static const sm = 8.0;
  static const field = 12.0;
  static const md = 16.0;
  static const lg = 20.0;
  static const xl = 24.0;
}

/// Durations and curves of the design system.
abstract final class AppMotion {
  static const stateChange = Duration(milliseconds: 120);
  static const surfaceEnter = Duration(milliseconds: 240);
  static const surfaceExit = Duration(milliseconds: 160);
  static const enterCurve = Cubic(0.2, 0, 0, 1);
  static const exitCurve = Cubic(0.3, 0, 1, 1);
}

/// Source Code Pro styles for timers, streaks and usage numbers.
abstract final class AppNumbers {
  static const metric = TextStyle(
    fontFamily: 'SourceCodePro',
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 26 / 20,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const small = TextStyle(
    fontFamily: 'SourceCodePro',
    fontSize: 13,
    fontWeight: FontWeight.w500,
    height: 18 / 13,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}
