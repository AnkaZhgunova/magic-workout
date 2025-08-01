import 'dart:async';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../export.dart';

class WorkoutRepository {
  static const _workoutsKey = 'workouts';

  Future<List<Workout>> getWorkouts() async {
    final prefs = await SharedPreferences.getInstance();
    final workoutsJson = prefs.getString(_workoutsKey);
    if (workoutsJson == null) return [];

    final List<dynamic> workoutsList = json.decode(workoutsJson);
    return workoutsList.map((w) => Workout.fromJson(w)).toList();
  }

  Future<void> createWorkout(Workout workout) async {
    final workouts = await getWorkouts();
    workouts.add(workout);
    await _saveWorkouts(workouts);
  }

  Future<void> updateWorkout(Workout workout) async {
    final workouts = await getWorkouts();
    final index = workouts.indexWhere((w) => w.workoutId == workout.workoutId);
    if (index != -1) {
      workouts[index] = workout;
      await _saveWorkouts(workouts);
    }
  }

  Future<void> deleteWorkout(String workoutId) async {
    final workouts = await getWorkouts();
    workouts.removeWhere((w) => w.workoutId == workoutId);
    await _saveWorkouts(workouts);
  }

  Future<void> _saveWorkouts(List<Workout> workouts) async {
    final prefs = await SharedPreferences.getInstance();
    final workoutsJson = json.encode(workouts.map((w) => w.toJson()).toList());
    await prefs.setString(_workoutsKey, workoutsJson);
    prefs.setString('workouts', json.encode(workouts));

  }
}
