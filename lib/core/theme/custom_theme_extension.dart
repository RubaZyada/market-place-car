import 'package:flutter/material.dart';
import 'package:market_place_car/core/theme/context_extensions.dart';

extension ThemeBuildContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => theme.colorScheme;
  TextTheme get textTheme => theme.textTheme;

  CustomThemeExtension get customColors {
    final colors = theme.extension<CustomThemeExtension>();

    assert(colors != null, 'CustomThemeExtension is not added to ThemeData.');

    return colors!;
  }

  TextStyle get h1Bold34 => textTheme.displayLarge!;
  TextStyle get h1Regular34 => textTheme.displayMedium!;

  TextStyle get h1Bold28 => textTheme.headlineLarge!;
  TextStyle get h1Regular28 => textTheme.headlineMedium!;

  // H2 styles
  TextStyle get h2Bold26 => textTheme.headlineSmall!;
  TextStyle get h2Bold22 => textTheme.titleLarge!;

  // Title styles
  TextStyle get titleBold18 => textTheme.titleMedium!;
  TextStyle get titleRegular18 => textTheme.titleSmall!;

  // Button styles
  TextStyle get buttonBold16 => textTheme.labelLarge!;
  TextStyle get buttonRegular16 => textTheme.bodyLarge!;

  // Input styles
  TextStyle get inputBold16 => textTheme.labelLarge!;
  TextStyle get inputRegular16 => textTheme.bodyLarge!;

  TextStyle get inputBold14 => textTheme.labelMedium!;
  TextStyle get inputRegular14 => textTheme.bodySmall!;

  // Body styles
  TextStyle get bodyBold14 => textTheme.labelMedium!;
  TextStyle get bodyRegular14 => textTheme.bodyMedium!;

  // Small label
  TextStyle get labelRegular14 => textTheme.labelSmall!;
}
