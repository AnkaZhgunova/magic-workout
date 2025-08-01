import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/export.dart';

part 'workout_list_event.dart';
part 'workout_list_state.dart';

class WorkoutListBloc extends Bloc<WorkoutListEvent, WorkoutListState> {
  final WorkoutRepository workoutRepository;

  WorkoutListBloc(this.workoutRepository) : super(WorkoutListInitial()) {
    on<LoadWorkouts>((event, emit) async {
      emit(WorkoutListLoading());
      try {
        final List<Workout> workouts = await workoutRepository.getWorkouts();
        emit(WorkoutListLoaded(workouts));
      } catch (e) {
        emit(WorkoutListError(e.toString()));
      }
    });

    on<CreateWorkout>((event, emit) async {
      try {
        await workoutRepository.createWorkout(event.workout);
        final List<Workout> workouts = await workoutRepository.getWorkouts();
        emit(WorkoutListLoaded(workouts));
      } catch (e) {
        emit(WorkoutListError(e.toString()));
      }
    });

    on<UpdateWorkout>((event, emit) async {
      try {
        await workoutRepository.updateWorkout(event.workout);
        final List<Workout> workouts = await workoutRepository.getWorkouts();
        emit(WorkoutListLoaded(workouts));
      } catch (e) {
        emit(WorkoutListError(e.toString()));
      }
    });

    on<DeleteWorkout>((event, emit) async {
      try {
        await workoutRepository.deleteWorkout(event.workoutId);
        final List<Workout> workouts = await workoutRepository.getWorkouts();
        emit(WorkoutListLoaded(workouts));
      } catch (e) {
        emit(WorkoutListError(e.toString()));
      }
    });
  }
}
