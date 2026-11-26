import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'app_text_field.dart';

class PhoneField extends StatelessWidget {
  final String? label;
  final String? hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final void Function(CountryCode)? onCountryChanged;
  final String initialCountryCode;
  final void Function(String)? onChanged;

  const PhoneField({
    super.key,
    this.label = 'Mobile Number',
    this.hintText = '7676286522',
    this.controller,
    this.validator,
    this.onCountryChanged,
    this.initialCountryCode = 'IN',
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return AppTextField(
      label: label,
      hintText: hintText,
      controller: controller,
      validator: validator,
      keyboardType: TextInputType.phone,
      onChanged: onChanged,
      prefixIcon: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CountryCodePicker(
            onChanged: onCountryChanged,
            initialSelection: initialCountryCode,
            favorite: const ['+91', 'IN'],
            showCountryOnly: false,
            alignLeft: false,
            textStyle: TextStyle(
              fontSize: 14,
              color: colors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
            padding: const EdgeInsets.only(left: 8),
          ),
          Container(
            height: 24,
            width: 1,
            color: colors.outline,
            margin: const EdgeInsets.only(right: 8),
          ),
        ],
      ),
      suffixIcon: Container(
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: colors.successContainer,
          shape: BoxShape.circle,
        ),
        padding: const EdgeInsets.all(4),
        child: Icon(
          Icons.chat_bubble_outline,
          color: colors.success,
          size: 14,
        ),
      ),
    );
  }
}
