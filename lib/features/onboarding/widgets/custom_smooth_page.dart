import 'package:flutter/material.dart';
import 'package:market_place_car/core/theme/app_colors.dart';
import 'package:market_place_car/core/theme/custom_theme_extension.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';


class CustomSmoothPageIndicator extends StatelessWidget {
  const CustomSmoothPageIndicator({
    super.key,
    required this.controller,
    required this.count,
  });

  final PageController controller;
  final int count;

  @override
  Widget build(BuildContext context) {
    return SmoothPageIndicator(
      controller: controller,
      count: count,
      effect: ExpandingDotsEffect(
        dotHeight: 10,
        dotWidth: 10,
        spacing: 8,
        expansionFactor: 4,
        activeDotColor: context.colorScheme.primary,
        dotColor: AppColors.primary30,
      ),
    );
  }
}