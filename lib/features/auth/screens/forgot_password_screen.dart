import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/widgets/app_phone_field.dart';
import '../../../core/widgets/app_primary_button.dart';
import '../../../core/widgets/app_sliver_app_bar.dart';
import '../widgets/auth_header.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            const AppSliverAppBar(),

            SliverToBoxAdapter(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final screenWidth = MediaQuery.sizeOf(context).width;
                  final horizontalPadding = (screenWidth * 0.06).clamp(
                    16.0,
                    24.0,
                  );

                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: Column(
                      children: [
                        const AuthHeader(
                          imagePath: Assets.assetsImagesForgetpas,
                          title: 'Forgot Your Password?',
                          subtitle:
                              "No worries! We'll help you reset your password. Just enter your registered Phone Number, and we'll send you a code to reset your password.",
                        ),

                        Padding(
                          padding: const EdgeInsets.only(top: 42),
                          child: AppPhoneField(
                            hintText: 'Phone Number',
                            initialSelection: 'AE',
                            textInputAction: TextInputAction.done,
                            onCountryChanged: (country) {},
                            onChanged: (phone) {},
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(top: 24, bottom: 24),
                          child: AppPrimaryButton(
                            text: 'Send',
                            onPressed: () {
                              context.push(AppRoutes.verifyPhoneNumber);
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}