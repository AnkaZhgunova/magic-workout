

import '../export.dart';

class WorkoutSet {
  final Exercise exercise;
  final double weight;
  final int repetitions;

  WorkoutSet({
    required this.exercise,
    required this.weight,
    required this.repetitions,
  });

  WorkoutSet copyWith({
    Exercise? exercise,
    double? weight,
    int? repetitions,
  }) {
    return WorkoutSet(
      exercise: exercise ?? this.exercise,
      weight: weight ?? this.weight,
      repetitions: repetitions ?? this.repetitions,
    );
  }

  factory WorkoutSet.fromJson(Map<String, dynamic> json) {
    return WorkoutSet(
      exercise: Exercise.values.firstWhere((e) => e.name == json['exercise']),
      weight: (json['weight'] as num).toDouble(),
      repetitions: json['repetitions'],
    );
  }

  Map<String, dynamic> toJson() => {
    'exercise': exercise.name,
    'weight': weight,
    'repetitions': repetitions,
  };
}
