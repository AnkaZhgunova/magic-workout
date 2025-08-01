part of 'workout_list_bloc.dart';

abstract class WorkoutListState {}

class WorkoutListInitial extends WorkoutListState {}

class WorkoutListLoading extends WorkoutListState {}

class WorkoutListLoaded extends WorkoutListState {
  final List<Workout> workouts;
  WorkoutListLoaded(this.workouts);
}

class WorkoutListError extends WorkoutListState {
  final String message;
  WorkoutListError(this.message);
}
