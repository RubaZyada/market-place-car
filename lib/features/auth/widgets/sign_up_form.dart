import 'package:flutter/material.dart';

import '../../../core/widgets/app_password_field.dart';
import '../../../core/widgets/app_phone_field.dart';
import '../../../core/widgets/app_primary_button.dart';
import '../../../core/widgets/app_text_field.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const AppTextField(
          hintText: 'Full Name',
          textInputAction: TextInputAction.next,
        ),

        const Padding(
          padding: EdgeInsets.only(top: 16),
          child: AppTextField(
            hintText: 'Email Address',
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(top: 16),
          child: AppPhoneField(
            hintText: 'Phone Number',
            initialSelection: 'AE',
            textInputAction: TextInputAction.next,
            onCountryChanged: (country) {},
            onChanged: (phone) {},
          ),
        ),

        const Padding(
          padding: EdgeInsets.only(top: 16),
          child: AppPasswordField(
            hintText: 'Password',
            textInputAction: TextInputAction.done,
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(top: 20),
          child: AppPrimaryButton(
            text: 'Sign Up',
            onPressed: () {},
          ),
        ),
      ],
    );
  }
}