import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:market_place_car/core/routing/navigation_extensions.dart';
import 'package:market_place_car/features/onboarding/models/on_boarding_model.dart';
import 'package:market_place_car/features/onboarding/widgets/onboarding_skip_button.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/widgets/app_primary_button.dart';
import '../widgets/onBoarding_body.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _controller = PageController();

  int _currentIndex = 0;

  bool get _isLastPage => _currentIndex == onBordingData.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goToNextPage() {
    if (_isLastPage) return;

    _controller.nextPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = (constraints.maxWidth * 0.05).clamp(
              16.0,
              24.0,
            );

            final actionsBottomSpacing = (constraints.maxHeight * 0.025).clamp(
              16.0,
              28.0,
            );

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                spacing: 9,
                children: [
                  Expanded(
                    child: OnboardingBody(
                      controller: _controller,
                      onPageChanged: (index) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                    ),
                  ),

                  if (_isLastPage) ...[
                    AppPrimaryButton(
                      text: 'Join Now As A User',
                      onPressed: context.goToSignUp,
                    ),
                    AppPrimaryButton(
                      text: 'Join Now As A Showrooms',
                      onPressed: context.goToSignUp,
                    ),
                  ] else ...[
                    AppPrimaryButton(text: 'Next', onPressed: _goToNextPage),
                  ],
                  OnboardingSkipButton(onPressed: context.goToSignIn),
                  SizedBox(height: actionsBottomSpacing),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
