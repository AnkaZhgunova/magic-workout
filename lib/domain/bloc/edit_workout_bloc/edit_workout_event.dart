part of 'edit_workout_bloc.dart';

abstract class WorkoutEditEvent {}

class InitializeWorkout extends WorkoutEditEvent {
  final Workout workout;
  InitializeWorkout(this.workout);
}

class AddWorkoutSet extends WorkoutEditEvent {
  final WorkoutSet workoutSet;
  AddWorkoutSet(this.workoutSet);
}

class UpdateWorkoutSet extends WorkoutEditEvent {
  final int index;
  final WorkoutSet workoutSet;
  UpdateWorkoutSet({required this.index, required this.workoutSet});
}

class RemoveWorkoutSet extends WorkoutEditEvent {
  final int index;
  RemoveWorkoutSet(this.index);
}

