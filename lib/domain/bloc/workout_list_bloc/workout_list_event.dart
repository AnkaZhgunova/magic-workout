part of 'workout_list_bloc.dart';

abstract class WorkoutListEvent {}

class LoadWorkouts extends WorkoutListEvent {}

class CreateWorkout extends WorkoutListEvent {
  final Workout workout;
  CreateWorkout(this.workout);
}

class UpdateWorkout extends WorkoutListEvent {
  final Workout workout;
  UpdateWorkout(this.workout);
}

class DeleteWorkout extends WorkoutListEvent {
  final String workoutId;
  DeleteWorkout(this.workoutId);
}

