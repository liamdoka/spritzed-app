import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final lightThemeData = ThemeData.from(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.pink,
    brightness: .light,
    dynamicSchemeVariant: .tonalSpot,
  ),
);

final darkThemeData = ThemeData.from(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.deepPurple,
    dynamicSchemeVariant: .tonalSpot,
    brightness: .dark,
  ),
);

ThemeData buildTheme(ThemeData baseTheme) {
  final sans = GoogleFonts.latoTextTheme(baseTheme.textTheme);
  final serif = GoogleFonts.elMessiriTextTheme(baseTheme.textTheme);

  return baseTheme.copyWith(
    textTheme: sans.copyWith(
      displayLarge: serif.displayLarge,
      displayMedium: serif.displayMedium,
      displaySmall: serif.displaySmall,
      headlineLarge: serif.headlineLarge,
      headlineMedium: serif.headlineMedium,
      headlineSmall: serif.headlineSmall,

      // TODO: Maybe remove
      labelMedium: serif.labelMedium?.copyWith(fontWeight: .w700),
    ),
  );
}
