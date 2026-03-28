import '../models/activity_model.dart';
import '../models/workout_model.dart';
import 'database_helper.dart';

class ActivityRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  Future<void> saveActivity(ActivityModel activity) async {
    await _dbHelper.insertActivity(activity.toMap());
  }

  Future<ActivityModel?> getActivityByDate(String date) async {
    final res = await _dbHelper.queryActivityByDate(date);
    if (res != null) {
      return ActivityModel.fromMap(res);
    }
    return null;
  }

  Future<void> saveWorkout(WorkoutModel workout) async {
    await _dbHelper.insertWorkout(workout.toMap());
  }

  Future<List<ActivityModel>> getWeeklyActivities() async {
    final res = await _dbHelper.queryWeeklyActivities();
    return res.map((m) => ActivityModel.fromMap(m)).toList();
  }

  Future<List<WorkoutModel>> getAllWorkouts() async {
    final res = await _dbHelper.queryAllWorkouts();
    return res.map((m) => WorkoutModel.fromMap(m)).toList();
  }
}
