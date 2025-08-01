import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:magic_workout/presentation/screens/workout_list_screen.dart';

import 'data/repositories/repository.dart';
import 'domain/bloc/edit_workout_bloc/edit_workout_bloc.dart';
import 'domain/bloc/workout_list_bloc/workout_list_bloc.dart';

void main() {
  runApp(const MagicWorkout());
}

class MagicWorkout extends StatelessWidget {
  const MagicWorkout({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => WorkoutListBloc(WorkoutRepository())..add(LoadWorkouts())),
        BlocProvider(create: (context) => WorkoutEditBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Magic Workout',
        home: const WorkoutListScreen(),
      ),
    );
  }
}
