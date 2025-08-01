import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:magic_workout/styles/colors.dart';
import 'package:magic_workout/styles/text_styles.dart';
import '../../data/export.dart';

class ExerciseDropdown extends StatelessWidget {
  final Exercise value;
  final ValueChanged<Exercise?> onChanged;

  const ExerciseDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.textGrey),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton2<Exercise>(
          value: value,
          onChanged: onChanged,
          items: Exercise.values.map((exercise) {
            return DropdownMenuItem<Exercise>(
              value: exercise,
              child: Text(exercise.name, style: AppTextStyle.black16Medium500),
            );
          }).toList(),
          buttonStyleData: ButtonStyleData(
            height: 48,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
            ),
            elevation: 0,
          ),
          iconStyleData: IconStyleData(
            icon: RotatedBox(
              quarterTurns: 1,
              child: SvgPicture.asset('assets/icons/back_icon.svg'),
            ),
          ),
          dropdownStyleData: DropdownStyleData(
            maxHeight: 250,
            width: 200,
            padding: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.textGrey),
              color: Colors.white,
            ),
            offset: const Offset(0, -8),
            elevation: 0,
          ),
          menuItemStyleData: const MenuItemStyleData(
            height: 42,
            padding: EdgeInsets.symmetric(horizontal: 16),
          ),
        ),
      ),
    );
  }
}
