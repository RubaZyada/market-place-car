import 'package:flutter/material.dart';
import 'package:market_place_car/core/theme/custom_theme_extension.dart';
import '../../../core/routing/navigation_extensions.dart';
import '../../../core/widgets/app_password_field.dart';
import '../../../core/widgets/app_phone_field.dart';
import '../../../core/widgets/app_primary_button.dart';

class SignInForm extends StatelessWidget {
  const SignInForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppPhoneField(
          hintText: 'Phone Number',
          initialSelection: 'AE',
          onCountryChanged: (country) {
            debugPrint(country.dialCode);
          },
        ),

        Padding(
          padding: const EdgeInsets.only(top: 16),
          child: AppPasswordField(
            hintText: 'Password',
            textInputAction: TextInputAction.done,
          ),
        ),

        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(
            onPressed: context.pushToForgotPassword,
            child: Text(
              'Forgot Your Password?',
              style: context.inputRegular14.copyWith(
                color: context.colorScheme.onSurface.withAlpha(130),
                height: 1,
              ),
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: AppPrimaryButton(text: 'Sign In', onPressed: () {}),
        ),
      ],
    );
  }
}
