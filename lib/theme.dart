import 'package:flutter/material.dart';

// Sanzo Wada, A Dictionary of Colour Combinations.
const blueViolet = Color(0xFF6450A1);
const violetBlack = Color(0xFF1E0E3F); // Dull Violet Black
const lavender = Color(0xFFB5B1D8); // Grayish Lavender - A
const madderViolet = Color(0xFF4E1D4C); // Dusky Madder Violet
const aconite = Color(0xFFA36AA5); // Aconite Violet

ThemeData medhaTheme(Brightness b) {
  final dark = b == Brightness.dark;
  final scheme = ColorScheme.fromSeed(seedColor: blueViolet, brightness: b)
      .copyWith(
          primary: dark ? lavender : blueViolet,
          onPrimary: dark ? violetBlack : Colors.white,
          secondary: aconite,
          tertiary: madderViolet);
  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: dark ? violetBlack : null,
    appBarTheme: const AppBarTheme(
        backgroundColor: violetBlack, foregroundColor: Colors.white),
    cardTheme: CardThemeData(
        color: dark ? madderViolet : lavender.withAlpha(90), elevation: 0),
  );
}
