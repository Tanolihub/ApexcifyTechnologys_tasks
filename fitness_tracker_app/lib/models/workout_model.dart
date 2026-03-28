class WorkoutModel {
  final String id;
  final String type;
  final double duration; // in minutes
  final double caloriesBurned;
  final String timestamp; // ISO 8601

  WorkoutModel({
    required this.id,
    required this.type,
    required this.duration,
    required this.caloriesBurned,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'duration': duration,
      'calories_burned': caloriesBurned,
      'timestamp': timestamp,
    };
  }

  factory WorkoutModel.fromMap(Map<String, dynamic> map) {
    return WorkoutModel(
      id: map['id'],
      type: map['type'],
      duration: map['duration'],
      caloriesBurned: map['calories_burned'],
      timestamp: map['timestamp'],
    );
  }
}
