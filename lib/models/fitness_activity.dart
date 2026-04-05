class FitnessActivity {
  final int? id;
  final DateTime date;
  final int steps;
  final String workoutType;
  final int workoutMinutes;
  final int caloriesBurned;

  FitnessActivity({
    this.id,
    required this.date,
    required this.steps,
    required this.workoutType,
    required this.workoutMinutes,
    required this.caloriesBurned,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'steps': steps,
      'workoutType': workoutType,
      'workoutMinutes': workoutMinutes,
      'caloriesBurned': caloriesBurned,
    };
  }

  factory FitnessActivity.fromMap(Map<String, dynamic> map) {
    return FitnessActivity(
      id: map['id'],
      date: DateTime.parse(map['date']),
      steps: map['steps'],
      workoutType: map['workoutType'],
      workoutMinutes: map['workoutMinutes'],
      caloriesBurned: map['caloriesBurned'],
    );
  }
}
