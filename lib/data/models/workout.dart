import '../export.dart';

class Workout {
  final String workoutId;
  final DateTime workoutDate;
  final List<WorkoutSet> workoutSets;

  const Workout({
    required this.workoutId,
    required this.workoutDate,
    required this.workoutSets,
  });

  Workout copyWith({
    String? workoutId,
    DateTime? workoutDate,
    List<WorkoutSet>? workoutSets,
  }) {
    return Workout(
      workoutId: workoutId ?? this.workoutId,
      workoutDate: workoutDate ?? this.workoutDate,
      workoutSets: workoutSets ?? this.workoutSets,
    );
  }

  factory Workout.fromJson(Map<String, dynamic> json) {
    return Workout(
      workoutId: json['workoutId'],
      workoutDate: DateTime.parse(json['workoutDate']),
      workoutSets: (json['workoutSets'] as List)
          .map((e) => WorkoutSet.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'workoutId': workoutId,
    'workoutDate': workoutDate.toIso8601String(),
    'workoutSets': workoutSets.map((set) => set.toJson()).toList(),
  };
}
