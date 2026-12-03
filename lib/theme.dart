import 'package:flutter/material.dart';

class C {
  static const bg = Color(0xFFF3F6F9);
  static const paper = Color(0xFFFBFCFD);
  static const ink = Color(0xFF1C2836);
  static const muted = Color(0xFF5C6B7C);
  static const line = Color(0xFFE1E7EF);
  static const accent = Color(0xFF3D66B0);
  static const accentDeep = Color(0xFF2C4E8C);
  static const wash = Color(0xFFE7EEF7);
  static const footer = Color(0xFF1B2734);
  static const footerMuted = Color(0xFFB7C3D1);
}

const String kFont = 'IBMPlexSansArabic';

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: C.bg,
    fontFamily: kFont,
    colorScheme: const ColorScheme.light(
      primary: C.accentDeep,
      onPrimary: Colors.white,
      secondary: C.accent,
      surface: C.paper,
      onSurface: C.ink,
    ),
    splashFactory: InkRipple.splashFactory,
  );

  TextStyle style({
    double size = 16,
    FontWeight weight = FontWeight.w400,
    double height = 1.7,
    Color color = C.ink,
    double spacing = 0,
  }) {
    return TextStyle(
      fontFamily: kFont,
      fontSize: size,
      fontWeight: weight,
      height: height,
      color: color,
      letterSpacing: spacing,
    );
  }

  return base.copyWith(
    textTheme: TextTheme(
      displaySmall: style(size: 44, weight: FontWeight.w600, height: 1.35),
      headlineMedium: style(size: 32, weight: FontWeight.w600, height: 1.4),
      headlineSmall: style(size: 24, weight: FontWeight.w600, height: 1.45),
      titleLarge: style(size: 20, weight: FontWeight.w600, height: 1.5),
      titleMedium: style(size: 17, weight: FontWeight.w600, height: 1.55),
      bodyLarge: style(size: 17, height: 1.85),
      bodyMedium: style(size: 15.5, height: 1.75, color: C.muted),
      bodySmall: style(size: 13.5, height: 1.65, color: C.muted),
      labelLarge: style(size: 15, weight: FontWeight.w600, height: 1.3),
    ),
    dividerColor: C.line,
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: C.bg,
      labelStyle: style(size: 14, color: C.muted, height: 1.3),
      hintStyle: style(size: 15, color: C.muted, height: 1.4),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: C.line),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: C.line),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: C.accent, width: 1.4),
      ),
    ),
  );
}
