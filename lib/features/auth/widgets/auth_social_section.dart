import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:market_place_car/core/theme/custom_theme_extension.dart';

import '../../../core/utils/app_assets.dart';

class AuthSocialSection extends StatelessWidget {
  const AuthSocialSection({
    super.key,
    this.title = 'or continue with',
    required this.footerText,
    required this.footerActionText,
    required this.onFooterActionTap,
    this.onGoogleTap,
    this.onFacebookTap,
    this.onAppleTap,
  });

  final String title;
  final String footerText;
  final String footerActionText;
  final VoidCallback onFooterActionTap;

  final VoidCallback? onGoogleTap;
  final VoidCallback? onFacebookTap;
  final VoidCallback? onAppleTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: context.bodyRegular14.copyWith(
            color: context.colorScheme.primary,
            height: 1,
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(top: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _SocialIcon(iconPath: Assets.googleIcon, onTap: onGoogleTap),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: _SocialIcon(
                  iconPath: Assets.facebookIcon,
                  onTap: onFacebookTap,
                ),
              ),
              _SocialIcon(iconPath: Assets.appleIcon, onTap: onAppleTap),
            ],
          ),
        ),



        Padding(
  padding: const EdgeInsets.only(top: 20),
  child: Text.rich(
    TextSpan(
      children: [
        TextSpan(
          text: footerText,
          style: context.bodyRegular14.copyWith(
            color: context.colorScheme.onSurface.withAlpha(150),

            height: 1,
          ),
        ),
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: GestureDetector(
            onTap: onFooterActionTap,
            child: Text(
              footerActionText,
              style: context.buttonRegular16.copyWith(
                color: context.colorScheme.primary,
                height: 1,
              ),
            ),
          ),
        ),
      ],
    ),
    textAlign: TextAlign.center,
  ),
),
      ],
    );
  }
}

class _SocialIcon extends StatelessWidget {
  const _SocialIcon({required this.iconPath, this.onTap});

  final String iconPath;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: CircleAvatar(
        radius: 25,
        backgroundColor: context.colorScheme.surface,
        child: SvgPicture.asset(
          iconPath,
          width: 24,
          height: 24,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
