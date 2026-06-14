import 'package:flutter/material.dart';
import 'package:market_place_car/core/theme/custom_theme_extension.dart';

import '../../../core/routing/navigation_extensions.dart';
import '../../../core/utils/app_assets.dart';
import '../widgets/auth_social_section.dart';
import '../widgets/sign_up_form.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = (constraints.maxWidth * 0.06).clamp(
              16.0,
              24.0,
            );

            final carWidth = (constraints.maxWidth * 0.48).clamp(
              170.0,
              240.0,
            );

            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 50),
                      child: Image.asset(
                        Assets.assetsImagesSignupimg,
                        width: carWidth,
                        fit: BoxFit.contain,
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Text(
                        'Join CarAds Today!',
                        textAlign: TextAlign.center,
                        style: context.titleBold18.copyWith(
                          color: context.colorScheme.primary,
                          height: 1,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: Text(
                        'Create your account and become a part of CarAds community',
                        textAlign: TextAlign.center,
                        style: context.bodyRegular14.copyWith(
                          color: context.colorScheme.primary,
                          height: 1.45,
                        ),
                      ),
                    ),

                    const Padding(
                      padding: EdgeInsets.only(top: 20),
                      child: SignUpForm(),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top:20, bottom: 20),
                      child: AuthSocialSection(
                        footerText: 'Already have an account? ',
                        footerActionText: 'Sign in',
                        onFooterActionTap: context.goToSignIn,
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