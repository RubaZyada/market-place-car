import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:market_place_car/core/theme/custom_theme_extension.dart';


import 'app_text_field.dart';

class AppPhoneField extends StatelessWidget {
  const AppPhoneField({
    super.key,
    this.controller,
    required this.hintText,
    this.label,
    this.validator,
    this.onChanged,
    this.onCountryChanged,
    this.initialSelection = 'AE',
    this.favoriteCountries = const ['AE', 'PS', 'SA', 'JO'],
    this.textInputAction,
  });

  final TextEditingController? controller;
  final String? label;
  final String hintText;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<CountryCode>? onCountryChanged;
  final String initialSelection;
  final List<String> favoriteCountries;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: controller,
      label: label,
      hintText: hintText,
      keyboardType: TextInputType.phone,
      textInputAction: textInputAction ?? TextInputAction.next,
      validator: validator,
      onChanged: onChanged,

      // مهم جدًا: نخلي مساحة prefix مناسبة وما نخلي Flutter يضغطها
      prefixIconConstraints: const BoxConstraints(
        minWidth: 104,
        minHeight: 48,
      ),

      prefixIcon: Padding(
        padding: const EdgeInsetsDirectional.only(start: 12, end: 8),
        child: CountryCodePicker(
          initialSelection: initialSelection,
          favorite: favoriteCountries,
          onChanged: onCountryChanged,

          showCountryOnly: false,
          showOnlyCountryWhenClosed: false,
          showFlag: true,
          showFlagDialog: true,
          showDropDownButton: false,
          padding: EdgeInsets.zero,

          textStyle: context.bodyRegular14.copyWith(
            color: context.colorScheme.primary,
            height: 1,
          ),

          dialogTextStyle: context.bodyRegular14.copyWith(
            color: context.colorScheme.primary,
          ),

          searchStyle: context.bodyRegular14.copyWith(
            color: context.colorScheme.primary,
          ),

          dialogBackgroundColor: context.colorScheme.surface,
          barrierColor: context.colorScheme.primary.withAlpha(80),

          // هنا الحل: نبني شكل الدولة يدويًا بدل الشكل الافتراضي للباكيج
          builder: (country) {
            if (country == null) return const SizedBox.shrink();

            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 28,
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 8,
                  ),
                  decoration: BoxDecoration(
                    color: context.colorScheme.onSurface.withAlpha(18),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _countryFlagEmoji(country.code ?? initialSelection),
                        style: context.bodyRegular14,
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 16,
                        color: context.colorScheme.onSurface.withAlpha(140),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  country.dialCode ?? '',
                  style: context.bodyRegular14.copyWith(
                    color: context.colorScheme.primary,
                    height: 1,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  String _countryFlagEmoji(String countryCode) {
    final upperCode = countryCode.toUpperCase();

    if (upperCode.length != 2) return '';

    final firstLetter = upperCode.codeUnitAt(0) - 0x41 + 0x1F1E6;
    final secondLetter = upperCode.codeUnitAt(1) - 0x41 + 0x1F1E6;

    return String.fromCharCode(firstLetter) + String.fromCharCode(secondLetter);
  }
}