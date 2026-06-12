import 'package:flutter/material.dart';
import 'package:market_place_car/core/routing/app_router.dart';
import 'package:market_place_car/core/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
       routerConfig: router,
    );
  }
}
