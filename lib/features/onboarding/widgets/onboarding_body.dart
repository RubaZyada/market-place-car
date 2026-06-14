import 'package:flutter/material.dart';
import 'package:market_place_car/core/theme/custom_theme_extension.dart';
import 'package:market_place_car/core/widgets/app_primary_button.dart';
import 'package:market_place_car/features/onboarding/models/on_boarding_model.dart';
import 'package:market_place_car/features/onboarding/widgets/custom_smooth_page.dart';

class OnboardingBody extends StatelessWidget {
  const OnboardingBody({
    super.key,
    required this.controller,
    required this.onPageChanged,
  });

  final PageController controller;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller,
      itemCount: onBordingData.length,
      onPageChanged: onPageChanged,
      itemBuilder: (context, index) {
        final item = onBordingData[index];

        return LayoutBuilder(
          builder: (context, constraints) {
            final imageHeight = (constraints.maxHeight * 0.43).clamp(
              220.0,
              330.0,
            );
            final topSpacing = (constraints.maxHeight * 0.10).clamp(16.0, 40.0);
            final imageBottomSpacing = (constraints.maxHeight * 0.035).clamp(
              20.0,
              32.0,
            );
            final titleBottomSpacing = (constraints.maxHeight * 0.03).clamp(
              18.0,
              28.0,
            );

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  SizedBox(height: topSpacing),
                  SizedBox(
                    height: imageHeight,
                    width: double.infinity,
                    child: Image.asset(item.imagePath, fit: BoxFit.contain),
                  ),
                  SizedBox(height: imageBottomSpacing),
                  Text(
                    item.title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.h2Bold22.copyWith(height: 1),
                  ),
                  SizedBox(height: titleBottomSpacing),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Text(
                      item.subTitle,
                      textAlign: TextAlign.center,
                      maxLines: 5,
                      overflow: TextOverflow.clip,
                      style: context.bodyRegular14.copyWith(
                        color: context.colorScheme.primary,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: CustomSmoothPageIndicator(
                      controller: controller,
                      count: onBordingData.length,
                    ),
                  ),
                    
                ],
              ),
            );
          },
        );
      },
    );
  }
}
