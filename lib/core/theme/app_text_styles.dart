import 'package:flutter/material.dart';

abstract final class AppTextStyles {
  static const String fontFamily = 'Avenir Arabic';

  static TextTheme buildTextTheme(ColorScheme colorScheme) {
    return TextTheme(
      // H1 Bold 34 / 40
      displayLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 34,
        height: 40 / 34,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
      ),

      // H1 Regular 34 / 40
      displayMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 34,
        height: 40 / 34,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurface,
      ),

      // H1 Bold 28 / 32
      headlineLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 28,
        height: 32 / 28,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
      ),

      // H1 Regular 28 / 32
      headlineMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 28,
        height: 32 / 28,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurface,
      ),

      // H2 Bold 26 / 30
      headlineSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 26,
        height: 30 / 26,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
      ),

      // H2 Bold 22 / 28
      titleLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 22,
        height: 28 / 22,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
      ),

      // Title Bold 18 / 24
      titleMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 18,
        height: 24 / 18,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
      ),

      // Title Regular 18 / 24
      titleSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 18,
        height: 24 / 18,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurface,
      ),

      // Button / Input Regular 16 / 24
      bodyLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 16,
        height: 24 / 16,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurface,
      ),

      // Body Regular 14 / 20
      bodyMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurface,
      ),

      // Input Regular 14 / 20
      bodySmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurface,
      ),

      // Button Bold / Input Bold 16 / 24
      labelLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 16,
        height: 24 / 16,
        fontWeight: FontWeight.w700,
        color: colorScheme.onPrimary,
      ),

      // Body Bold / Input Bold 14 / 20
      labelMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
      ),

      // Small Label 14 / 20
      labelSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurface,
      ),
    );
  }
}