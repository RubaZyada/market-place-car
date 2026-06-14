import 'package:flutter/material.dart';
import 'package:market_place_car/core/theme/custom_theme_extension.dart';

import '../../../core/routing/navigation_extensions.dart';
import '../../../core/utils/app_assets.dart';
import '../widgets/auth_social_section.dart';
import '../widgets/sign_in_form.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: context.colorScheme.surface,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = (constraints.maxWidth * 0.06).clamp(
              16.0,
              24.0,
            );

            final carWidth = (constraints.maxWidth * 0.58).clamp(
              170.0,
              240.0,
            );

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 100),
                      child: Image.asset(
                        Assets.assetsImagesSignupimg,
                        width: carWidth,
                        fit: BoxFit.contain,
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 18),
                      child: Text(
                        'Welcome Back to CarAds!',
                        textAlign: TextAlign.center,
                        style: context.titleBold18.copyWith(
                          color: context.colorScheme.primary,
                          height: 1,
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        'Sign in to your account and get back on track with CarAds',
                        textAlign: TextAlign.center,
                        style: context.bodyRegular14.copyWith(
                          color: context.colorScheme.primary,
                          height: 1.3,
                        ),
                      ),
                    ),

                    const Padding(
                      padding: EdgeInsets.only(top: 28),
                      child: SignInForm(),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 24, bottom: 24),
                      child: AuthSocialSection(
                        footerText: "Don't have an account? ",
                        footerActionText: 'Sign up',
                        onFooterActionTap: context.goToSignUp,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}