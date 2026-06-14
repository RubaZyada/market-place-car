import 'package:flutter/material.dart';
import 'package:market_place_car/core/theme/custom_theme_extension.dart';



class OnboardingSkipButton extends StatelessWidget {
  const OnboardingSkipButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(
          'Skip',
          textAlign: TextAlign.center,
          style: context.buttonRegular16.copyWith(
            height: 1,
            color: context.colorScheme.primary,
          ),
        ),
      ),
    );
  }
}