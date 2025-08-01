import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:magic_workout/styles/colors.dart';
import '../../data/export.dart';
import 'custom_text_field.dart';
import 'exercise_dropdown.dart';

class AddWorkoutContainer extends StatelessWidget {
  final WorkoutSet set;
  final ValueChanged<WorkoutSet> onChanged;
  final VoidCallback onDeleted;

  const AddWorkoutContainer({
    super.key,
    required this.set,
    required this.onChanged,
    required this.onDeleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.containerGrey,
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.all(8.0),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: ExerciseDropdown(
                    value: set.exercise,
                    onChanged: (exercise) {
                      if (exercise != null) {
                        onChanged(set.copyWith(exercise: exercise));
                      }
                    },
                  ),
                ),
                SizedBox(width: 40),
                Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: GestureDetector(
                    onTap: onDeleted,
                    child: SvgPicture.asset(
                      'assets/icons/delete_icon.svg',
                      color: AppColors.mainPurple,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    initialValue: set.weight.toString(),
                    labelText: 'Weight (kg)',
                    onChanged: (value) {
                      final weight = double.tryParse(value) ?? 0;
                      onChanged(set.copyWith(weight: weight));
                    },
                  ),
                ),
                const SizedBox(width: 30),
                Expanded(
                  child: CustomTextField(
                    initialValue: set.repetitions.toString(),
                    labelText: 'Repetitions',
                    onChanged: (value) {
                      final reps = int.tryParse(value) ?? 0;
                      onChanged(set.copyWith(repetitions: reps));
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
