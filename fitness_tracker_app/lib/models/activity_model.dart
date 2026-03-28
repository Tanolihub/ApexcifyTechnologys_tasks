class ActivityModel {
  final String id;
  final String date; // YYYY-MM-DD
  final int steps;
  final double calories;
  final double water;

  ActivityModel({
    required this.id,
    required this.date,
    required this.steps,
    required this.calories,
    required this.water,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'steps': steps,
      'calories': calories,
      'water': water,
    };
  }

  factory ActivityModel.fromMap(Map<String, dynamic> map) {
    return ActivityModel(
      id: map['id'],
      date: map['date'],
      steps: map['steps'],
      calories: map['calories'],
      water: map['water'],
    );
  }

  ActivityModel copyWith({
    String? id,
    String? date,
    int? steps,
    double? calories,
    double? water,
  }) {
    return ActivityModel(
      id: id ?? this.id,
      date: date ?? this.date,
      steps: steps ?? this.steps,
      calories: calories ?? this.calories,
      water: water ?? this.water,
    );
  }
}
