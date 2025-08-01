import 'package:flutter/material.dart';
import 'package:magic_workout/styles/colors.dart';
import 'package:magic_workout/styles/text_styles.dart';

class CustomTextField extends StatelessWidget {
  final String? initialValue;
  final String? labelText;
  final void Function(String)? onChanged;
  const CustomTextField({
    this.labelText,
    this.initialValue,
    this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialValue,
      keyboardType: TextInputType.number,
      style: AppTextStyle.black16Medium500,
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: AppTextStyle.grey14Medium500,
        filled: true,
        fillColor: AppColors.appBackground,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.textGrey),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.textGrey),
        ),
        contentPadding: const EdgeInsets.all(10),
      ),
      onChanged: onChanged,
    );
  }
}
