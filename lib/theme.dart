import 'package:flutter/material.dart';

class C {
  static const navy = Color(0xFF003263);
  static const blue = Color(0xFF146EF5);
  static const cyan = Color(0xFF14F5ED);
  static const ice = Color(0xFFF4F8FF);
  static const ink = navy;
  static const muted = Color(0xFF3E5E82);
  static const line = Color(0xFFD5E3F4);
  static const paper = Colors.white;
  static const bg = ice;

  static const accent = blue;
  static const accentDeep = navy;
  static const wash = ice;
  static const footer = navy;
  static const footerMuted = Color(0xFFB7C9DC);
}

const String kFont = 'IBMPlexSansArabic';

ThemeData buildTheme() {
  const baseStyle = TextStyle(fontFamily: kFont, color: C.navy);

  TextStyle style({
    double size = 16,
    FontWeight weight = FontWeight.w400,
    double height = 1.65,
    Color color = C.navy,
    double spacing = 0,
  }) {
    return baseStyle.copyWith(
      fontSize: size,
      fontWeight: weight,
      height: height,
      color: color,
      letterSpacing: spacing,
    );
  }

  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: C.ice,
    fontFamily: kFont,
    colorScheme: const ColorScheme.light(
      primary: C.blue,
      onPrimary: Colors.white,
      secondary: C.cyan,
      surface: Colors.white,
      onSurface: C.navy,
    ),
    splashFactory: InkRipple.splashFactory,
    dividerColor: C.line,
  );

  return base.copyWith(
    textTheme: TextTheme(
      displaySmall: style(size: 56, height: 1.2),
      headlineMedium: style(size: 40, height: 1.25),
      headlineSmall: style(size: 28, height: 1.35),
      titleLarge: style(size: 22, height: 1.4),
      titleMedium: style(size: 18, weight: FontWeight.w500, height: 1.45),
      bodyLarge: style(size: 17, height: 1.7),
      bodyMedium: style(size: 16, height: 1.65, color: C.muted),
      bodySmall: style(size: 14, height: 1.55, color: C.muted),
      labelLarge: style(size: 15, weight: FontWeight.w500, height: 1.3),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: C.navy,
        textStyle: style(size: 16, height: 1.3),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      labelStyle: style(size: 14, color: C.muted, height: 1.3),
      hintStyle: style(size: 15, color: C.muted, height: 1.4),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.zero,
        borderSide: BorderSide(color: C.line),
      ),
      enabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.zero,
        borderSide: BorderSide(color: C.line),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.zero,
        borderSide: BorderSide(color: C.blue, width: 1.5),
      ),
    ),
  );
}
