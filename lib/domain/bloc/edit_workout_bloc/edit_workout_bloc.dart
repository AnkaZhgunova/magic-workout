import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/export.dart';

part 'edit_workout_event.dart';
part 'edit_workout_state.dart';

class WorkoutEditBloc extends Bloc<WorkoutEditEvent, WorkoutEditState> {
  WorkoutEditBloc() : super(WorkoutEditInitial()) {
    on<InitializeWorkout>((event, emit) {
      emit(
        WorkoutEditing(
          workout: event.workout,
          sets: List.from(event.workout.workoutSets),
        ),
      );
    });

    on<AddWorkoutSet>((event, emit) {
      if (state is WorkoutEditing) {
        final currentState = state as WorkoutEditing;
        final List<WorkoutSet> updated = List<WorkoutSet>.from(
          currentState.sets,
        )..add(event.workoutSet);
        emit(currentState.copyWith(sets: updated));
      }
    });

    on<UpdateWorkoutSet>((event, emit) {
      if (state is WorkoutEditing) {
        final currentState = state as WorkoutEditing;
        final List<WorkoutSet> updated = List<WorkoutSet>.from(
          currentState.sets,
        );
        updated[event.index] = event.workoutSet;
        emit(currentState.copyWith(sets: updated));
      }
    });

    on<RemoveWorkoutSet>((event, emit) {
      if (state is WorkoutEditing) {
        final currentState = state as WorkoutEditing;
        final List<WorkoutSet> updated = List<WorkoutSet>.from(
          currentState.sets,
        )..removeAt(event.index);
        emit(currentState.copyWith(sets: updated));
      }
    });
  }
}
