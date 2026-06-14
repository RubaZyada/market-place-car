import 'package:flutter/material.dart';

abstract final class AppColors {
  // ===============================
  // Primary - Greyscale
  // ===============================

  static const Color primary100 = Color(0xFF000000);
  static const Color primary90 = Color(0xFF191A1C);
  static const Color primary80 = Color(0xFF303234);
  static const Color primary70 = Color(0xFF484A4C);
  static const Color primary60 = Color(0xFF636567);
  static const Color primary50 = Color(0xFF858789);
  static const Color primary40 = Color(0xFFA4A6A8);
  static const Color primary30 = Color(0xFFC2C4C6);
  static const Color primary20 = Color(0xFFDADBDC);
  static const Color primary10 = Color(0xFFE9EAEB);

  // ===============================
  // Info - Blue
  // ===============================

  static const Color info100 = Color(0xFF006AA6);
  static const Color info90 = Color(0xFF2F73A9);
  static const Color info80 = Color(0xFF4C85B4);
  static const Color info70 = Color(0xFF6296BF);
  static const Color info60 = Color(0xFF7AA8CB);
  static const Color info50 = Color(0xFF91BAD6);
  static const Color info40 = Color(0xFFA9CCE0);
  static const Color info30 = Color(0xFFBFDAEA);
  static const Color info20 = Color(0xFFD2E6F2);
  static const Color info10 = Color(0xFFE6F1F7);

  // ===============================
  // Warning - Red
  // ===============================

  static const Color warning100 = Color(0xFFAD001B);
  static const Color warning90 = Color(0xFF9F2431);
  static const Color warning80 = Color(0xFFA33A45);
  static const Color warning70 = Color(0xFFAE4F5A);
  static const Color warning60 = Color(0xFFB86A73);
  static const Color warning50 = Color(0xFFC4868D);
  static const Color warning40 = Color(0xFFCFA2A7);
  static const Color warning30 = Color(0xFFDCC0C3);
  static const Color warning20 = Color(0xFFEAD7D9);
  static const Color warning10 = Color(0xFFF4E8EA);

  // ===============================
  // Success - Green
  // ===============================

  static const Color success100 = Color(0xFF1E5A2C);
  static const Color success90 = Color(0xFF2D633B);
  static const Color success80 = Color(0xFF456F50);
  static const Color success70 = Color(0xFF5C8466);
  static const Color success60 = Color(0xFF749A7E);
  static const Color success50 = Color(0xFF8FB199);
  static const Color success40 = Color(0xFFA8C5B0);
  static const Color success30 = Color(0xFFC1D8C7);
  static const Color success20 = Color(0xFFD7E6DB);
  static const Color success10 = Color(0xFFEAF1EC);

  // ===============================
  // Alert - Orange
  // ===============================

  static const Color alert100 = Color(0xFFE9A12F);
  static const Color alert90 = Color(0xFFE7AA49);
  static const Color alert80 = Color(0xFFEABC69);
  static const Color alert70 = Color(0xFFEBC783);
  static const Color alert60 = Color(0xFFEFD4A0);
  static const Color alert50 = Color(0xFFF3DEB8);
  static const Color alert40 = Color(0xFFF6E8CF);
  static const Color alert30 = Color(0xFFF8EFE0);
  static const Color alert20 = Color(0xFFFBF6EE);
  static const Color alert10 = Color(0xFFFFFCF8);

  // ===============================
  // Black & White
  // ===============================

  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);

  // ===============================
  // Main App Colors
  // ===============================

  static const Color primary = primary100;
  static const Color secondary = alert100;

  static const Color success = success100;
  static const Color warning = warning100;
  static const Color error = warning100;
  static const Color info = info100;
  static const Color alert = alert100;

  // ===============================
  // Light Theme
  // ===============================

  static const Color primaryLight = primary100;
  static const Color onPrimaryLight = white;

  static const Color secondaryLight = alert100;
  static const Color onSecondaryLight = primary100;

  static const Color surfaceLight = white;
  static const Color onSurfaceLight = primary100;

  static const Color backgroundLight = Color.fromARGB(255, 247, 247, 248);

  static const Color errorLight = warning100;
  static const Color onErrorLight = white;

  // ===============================
  // Dark Theme
  // ===============================

  static const Color primaryDark = white;
  static const Color onPrimaryDark = primary100;

  static const Color secondaryDark = alert70;
  static const Color onSecondaryDark = primary100;

  static const Color surfaceDark = Color(0xFF121212);
  static const Color onSurfaceDark = white;

  static const Color backgroundDark = Color(0xFF0F0F0F);

  static const Color errorDark = warning70;
  static const Color onErrorDark = white;
}