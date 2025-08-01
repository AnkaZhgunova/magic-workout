import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:magic_workout/data/export.dart';
import 'package:magic_workout/domain/bloc/export.dart';
import 'package:magic_workout/presentation/screens/workout_list_screen.dart';
import 'package:mocktail/mocktail.dart';

class MockWorkoutListBloc extends Mock implements WorkoutListBloc {}

void main() {
  late MockWorkoutListBloc mockWorkoutListBloc;

  setUp(() {
    mockWorkoutListBloc = MockWorkoutListBloc();
  });

  group('WorkoutListScreen', () {
    testWidgets('shows loading indicator when state is loading', (
      tester,
    ) async {
      when(() => mockWorkoutListBloc.state).thenReturn(WorkoutListLoading());

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<WorkoutListBloc>.value(
            value: mockWorkoutListBloc,
            child: WorkoutListScreen(),
          ),
        ),
      );

      expect(find.byType(CupertinoActivityIndicator), findsOneWidget);
    });

    testWidgets('shows empty message when no workouts', (tester) async {
      when(() => mockWorkoutListBloc.state).thenReturn(WorkoutListLoaded([]));

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<WorkoutListBloc>.value(
            value: mockWorkoutListBloc,
            child: WorkoutListScreen(),
          ),
        ),
      );

      expect(find.text('No workouts recorded yet...'), findsOneWidget);
    });

    testWidgets('shows workout items when workouts exist', (tester) async {
      final workout = Workout(
        workoutId: '1',
        workoutDate: DateTime.now(),
        workoutSets: [
          WorkoutSet(
            exercise: Exercise.benchPress,
            weight: 50,
            repetitions: 10,
          ),
        ],
      );

      when(
        () => mockWorkoutListBloc.state,
      ).thenReturn(WorkoutListLoaded([workout]));

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<WorkoutListBloc>.value(
            value: mockWorkoutListBloc,
            child: WorkoutListScreen(),
          ),
        ),
      );

      expect(find.text('Workout #1'), findsOneWidget);
      expect(find.text('Bench Press - 50kg, 10 repetitions'), findsOneWidget);
    });
  });
}
