import 'package:flutter/material.dart';
import 'package:market_place_car/core/theme/custom_theme_extension.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
  });

  final String imagePath;
  final String title;
  final String subtitle;

  static const double _imageWidthFactor = 0.26;
  static const double _minImageWidth = 80;
  static const double _maxImageWidth = 120;

  static const double _topPadding = 46;
  static const double _titleTopPadding = 34;
  static const double _subtitleTopPadding = 12;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    final imageWidth = (screenWidth * _imageWidthFactor).clamp(
      _minImageWidth,
      _maxImageWidth,
    );

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: _topPadding),
          child: Image.asset(
            imagePath,
            width: imageWidth,
            fit: BoxFit.contain,
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(top: _titleTopPadding),
          child: Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.titleBold18.copyWith(
              color: context.colorScheme.primary,
              height: 1,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(top: _subtitleTopPadding),
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
            style: context.bodyRegular14.copyWith(
              color: context.colorScheme.primary,
              height: 1.45,
            ),
          ),
        ),
      ],
    );
  }
}