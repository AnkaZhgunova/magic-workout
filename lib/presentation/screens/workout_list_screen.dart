import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:magic_workout/presentation/screens/workout_screen.dart';
import 'package:magic_workout/styles/colors.dart';

import '../../data/export.dart';
import '../../domain/bloc/export.dart';
import '../../styles/text_styles.dart';
import '../../utils/uuid_generator.dart';

class WorkoutListScreen extends StatelessWidget {
  const WorkoutListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        backgroundColor: AppColors.appBackground,
        title: Text('Workout List', style: AppTextStyle.black20Medium500),
      ),
      body: BlocBuilder<WorkoutListBloc, WorkoutListState>(
        builder: (context, state) {
          if (state is WorkoutListLoading) {
            return Center(child: CupertinoActivityIndicator());
          } else if (state is WorkoutListError) {
            return Center(
              child: Text(state.message, style: AppTextStyle.black20Medium500),
            );
          } else if (state is WorkoutListLoaded) {
            if (state.workouts.isNotEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ListView.separated(
                  reverse: true,
                  itemCount: state.workouts.length,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        context.read<WorkoutListBloc>().add(
                          UpdateWorkout(state.workouts[index]),
                        );
                        context.read<WorkoutEditBloc>().add(
                          InitializeWorkout(state.workouts[index]),
                        );
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return WorkoutScreen(
                                workout: state.workouts[index],
                              );
                            },
                          ),
                        );
                      },
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Builder(
                              builder: (context) => Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10.0,
                                ),
                                child: Container(color: AppColors.mainPurple),
                              ),
                            ),
                          ),
                          Slidable(
                            key: Key(state.workouts[index].workoutId),
                            closeOnScroll: false,
                            endActionPane: ActionPane(
                              extentRatio: 0.2,
                              motion: const ScrollMotion(),
                              children: [
                                CustomSlidableAction(
                                  onPressed: (_) {
                                    context.read<WorkoutListBloc>().add(
                                      DeleteWorkout(
                                        state.workouts[index].workoutId,
                                      ),
                                    );
                                  },
                                  padding: EdgeInsets.zero,
                                  child: Container(
                                    height: MediaQuery.of(context).size.height,
                                    width:
                                        MediaQuery.of(context).size.width / 4,
                                    decoration: BoxDecoration(
                                      color: AppColors.mainPurple,
                                      borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(12),
                                        bottomRight: Radius.circular(12),
                                      ),
                                    ),
                                    child: SvgPicture.asset(
                                      height: 20,
                                      width: 20,
                                      fit: BoxFit.scaleDown,
                                      'assets/icons/delete_icon.svg',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.containerGrey,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: EdgeInsets.all(10),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              'Workout #${index + 1}',
                                              style:
                                                  AppTextStyle.black16Medium500,
                                            ),
                                            SizedBox(width: 10),
                                            Container(
                                              height: 4,
                                              width: 4,
                                              decoration: BoxDecoration(
                                                color: AppColors.textBlack,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                            SizedBox(width: 10),
                                            Text(
                                              DateFormat('EEEE, MMM d').format(
                                                state
                                                    .workouts[index]
                                                    .workoutDate,
                                              ),
                                              style:
                                                  AppTextStyle.black16Medium500,
                                            ),
                                          ],
                                        ),
                                        ListView.builder(
                                          shrinkWrap: true,
                                          itemCount: state
                                              .workouts[index]
                                              .workoutSets
                                              .length,
                                          itemBuilder: (context, workoutIndex) {
                                            final set = state
                                                .workouts[index]
                                                .workoutSets[workoutIndex];
                                            return Row(
                                              children: [
                                                Container(
                                                  height: 4,
                                                  width: 4,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.textGrey,
                                                    shape: BoxShape.circle,
                                                  ),
                                                ),
                                                SizedBox(width: 10),
                                                Text(
                                                  'Set ${workoutIndex + 1}: ${set.exercise.name} - ${set.weight}kg, ${set.repetitions} repetitions',
                                                  style: AppTextStyle
                                                      .grey14Medium500,
                                                ),
                                              ],
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) {
                                            return WorkoutScreen();
                                          },
                                        ),
                                      );
                                    },
                                    child: SvgPicture.asset(
                                      'assets/icons/back_icon.svg',
                                      height: 15,
                                      width: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(height: 16),
                ),
              );
            } else {
              return Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Text(
                    'No workouts recorded yet...',
                    style: AppTextStyle.grey14Medium500,
                  ),
                ),
              );
            }
          } else {
            return Text(
              'Something went wrong...',
              style: AppTextStyle.grey14Medium500,
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.mainPurple,
        elevation: 0,
        foregroundColor: AppColors.containerGrey,
        onPressed: () {
          final emptyWorkout = Workout(
            workoutId: UUIDGenerator.generate(),
            workoutDate: DateTime.now(),
            workoutSets: [],
          );
          context.read<WorkoutEditBloc>().add(InitializeWorkout(emptyWorkout));
          context.read<WorkoutEditBloc>().add(
            AddWorkoutSet(
              WorkoutSet(
                exercise: Exercise.barbellRow,
                weight: 0,
                repetitions: 0,
              ),
            ),
          );
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return WorkoutScreen();
              },
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
