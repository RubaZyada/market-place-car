import 'package:flutter/material.dart';
class CustomThemeExtension extends ThemeExtension<CustomThemeExtension> {
  final Color success;
  final Color warning;
  final Color info;
  final Color alert;
  final Color containerBorder;

  const CustomThemeExtension({
    required this.success,
    required this.warning,
    required this.info,
    required this.alert,
    required this.containerBorder,
  });

  @override
  CustomThemeExtension copyWith({
    Color? success,
    Color? warning,
    Color? info,
    Color? alert,
    Color? containerBorder,
  }) {
    return CustomThemeExtension(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      alert: alert ?? this.alert,
      containerBorder: containerBorder ?? this.containerBorder,
    );
  }

  @override
  CustomThemeExtension lerp(
    ThemeExtension<CustomThemeExtension>? other,
    double t,
  ) {
    if (other is! CustomThemeExtension) return this;

    return CustomThemeExtension(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      info: Color.lerp(info, other.info, t)!,
      alert: Color.lerp(alert, other.alert, t)!,
      containerBorder: Color.lerp(containerBorder, other.containerBorder, t)!,
    );
  }
}