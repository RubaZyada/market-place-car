import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/custom_theme_extension.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/widgets/app_primary_button.dart';
import '../../../core/widgets/app_sliver_app_bar.dart';
import '../widgets/auth_header.dart';
import '../widgets/otp_code_field.dart';

class VerifyPhoneNumberScreen extends StatelessWidget {
  const VerifyPhoneNumberScreen({super.key});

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
                          imagePath: Assets.assetsImagesOtpimg,
                          title: 'Verify Your Phone Number',
                          subtitle:
                              'Please enter the OTP code sent to +972\n59*****19',
                        ),

                        Padding(
                          padding: const EdgeInsets.only(top: 15),
                          child: OtpCodeField(
                            onChanged: (value) {},
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: AppPrimaryButton(
                            text: 'Verify',
                            onPressed: () {
                              context.push(AppRoutes.createNewPassword);
                            },
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(top: 30, bottom: 24),
                          child: Text(
                            'Resend code in 56 s',
                            textAlign: TextAlign.center,
                            style: context.bodyRegular14.copyWith(
                              color: context.colorScheme.primary,
                              height: 1,
                            ),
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