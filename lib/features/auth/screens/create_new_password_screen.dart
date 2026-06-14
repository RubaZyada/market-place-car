import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/widgets/app_password_field.dart';
import '../../../core/widgets/app_primary_button.dart';
import '../../../core/widgets/app_sliver_app_bar.dart';
import '../widgets/auth_header.dart';

class CreateNewPasswordScreen extends StatelessWidget {
  const CreateNewPasswordScreen({super.key});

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
                          imagePath: Assets.assetsImagesNewpass,
                          title: 'Create New Password',
                          subtitle:
                              'Your new password must be different from previously used password.',
                        ),

                        const Padding(
                          padding: EdgeInsets.only(top: 25),
                          child: AppPasswordField(
                            hintText: 'New Password',
                            textInputAction: TextInputAction.next,
                          ),
                        ),

                        const Padding(
                          padding: EdgeInsets.only(top: 16),
                          child: AppPasswordField(
                            hintText: 'Confirm Password',
                            textInputAction: TextInputAction.done,
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(top: 32, bottom: 24),
                          child: AppPrimaryButton(
                            text: 'Confirm',
                            onPressed: () {
                              context.push(AppRoutes.verification);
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