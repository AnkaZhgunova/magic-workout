import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magic_workout/data/export.dart';
import 'package:magic_workout/domain/bloc/edit_workout_bloc/edit_workout_bloc.dart';

void main() {
  group('WorkoutEditBloc', () {
    late WorkoutEditBloc workoutEditBloc;
    final initialWorkout = Workout(
      workoutId: '1',
      workoutDate: DateTime.now(),
      workoutSets: [],
    );
    final testSet = WorkoutSet(
      exercise: Exercise.benchPress,
      weight: 50,
      repetitions: 10,
    );

    setUp(() {
      workoutEditBloc = WorkoutEditBloc();
    });

    tearDown(() {
      workoutEditBloc.close();
    });

    test('initial state is WorkoutEditInitial', () {
      expect(workoutEditBloc.state, isA<WorkoutEditInitial>());
    });

    blocTest<WorkoutEditBloc, WorkoutEditState>(
      'emits WorkoutEditing when initialized',
      build: () => workoutEditBloc,
      act: (bloc) => bloc.add(InitializeWorkout(initialWorkout)),
      expect: () => [isA<WorkoutEditing>()],
    );

    blocTest<WorkoutEditBloc, WorkoutEditState>(
      'adds workout set correctly',
      build: () {
        workoutEditBloc.add(InitializeWorkout(initialWorkout));
        return workoutEditBloc;
      },
      act: (bloc) => bloc.add(AddWorkoutSet(testSet)),
      expect: () => [
        isA<WorkoutEditing>()
            .having((s) => s.sets.length, 'sets length', 1)
      ],
    );

    blocTest<WorkoutEditBloc, WorkoutEditState>(
      'removes workout set correctly',
      build: () {
        workoutEditBloc.add(InitializeWorkout(initialWorkout));
        workoutEditBloc.add(AddWorkoutSet(testSet));
        return workoutEditBloc;
      },
      act: (bloc) => bloc.add(RemoveWorkoutSet(0)),
      expect: () => [
        isA<WorkoutEditing>()
            .having((s) => s.sets.length, 'sets length', 0)
      ],
    );
  });
}