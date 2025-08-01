import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:magic_workout/styles/colors.dart';

import '../../data/export.dart';
import '../../domain/bloc/export.dart';
import '../../styles/text_styles.dart';
import '../widgets/export.dart';

class WorkoutScreen extends StatelessWidget {
  final Workout? workout;
  const WorkoutScreen({this.workout, super.key});

  @override
  Widget build(BuildContext context) {
    if (workout != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<WorkoutEditBloc>().add(InitializeWorkout(workout!));
      });
    }
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        backgroundColor: AppColors.appBackground,
        title: Text('Edit workout', style: AppTextStyle.black20Medium500),
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Transform.flip(
            flipX: true,
            child: Center(
              child: SizedBox(
                height: 15,
                width: 15,
                child: SvgPicture.asset('assets/icons/back_icon.svg'),
              ),
            ),
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              final state = context.read<WorkoutEditBloc>().state;
              if (state is WorkoutEditing) {
                final updatedWorkout = state.workout.copyWith(
                  workoutSets: state.sets,
                  workoutDate: DateTime.now(),
                );
                if (workout != null) {
                  context.read<WorkoutListBloc>().add(
                    UpdateWorkout(updatedWorkout),
                  );
                } else {
                  context.read<WorkoutListBloc>().add(
                    CreateWorkout(updatedWorkout),
                  );
                }
              }
              Navigator.pop(context);
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Text('Save', style: AppTextStyle.purple14Medium500),
            ),
          ),
        ],
      ),
      body: BlocBuilder<WorkoutEditBloc, WorkoutEditState>(
        builder: (context, state) {
          if (state is WorkoutEditing) {
            return Column(
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: state.sets.length,
                  itemBuilder: (context, index) {
                    return AddWorkoutContainer(
                      set: state.sets[index],
                      onChanged: (updatedSet) {
                        context.read<WorkoutEditBloc>().add(
                          UpdateWorkoutSet(
                            index: index,
                            workoutSet: updatedSet,
                          ),
                        );
                      },
                      onDeleted: () {
                        context.read<WorkoutEditBloc>().add(
                          RemoveWorkoutSet(index),
                        );
                      },
                    );
                  },
                ),
                GestureDetector(
                  onTap: () {
                    context.read<WorkoutEditBloc>().add(
                      AddWorkoutSet(
                        WorkoutSet(
                          exercise: Exercise.benchPress,
                          weight: 0,
                          repetitions: 0,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 30),
                    decoration: BoxDecoration(
                      color: AppColors.containerGrey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Add Set',
                      style: AppTextStyle.black16Medium500,
                    ),
                  ),
                ),
              ],
            );
          }
          return const Center(child: CupertinoActivityIndicator());
        },
      ),
    );
  }
}
