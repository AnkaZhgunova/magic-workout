part of 'edit_workout_bloc.dart';

abstract class WorkoutEditState {}

class WorkoutEditInitial extends WorkoutEditState {}

class WorkoutEditing extends WorkoutEditState {
  final Workout workout;
  final List<WorkoutSet> sets;

  WorkoutEditing({required this.workout, required this.sets});

  WorkoutEditing copyWith({Workout? workout, List<WorkoutSet>? sets}) {
    return WorkoutEditing(
      workout: workout ?? this.workout,
      sets: sets ?? this.sets,
    );
  }
}
