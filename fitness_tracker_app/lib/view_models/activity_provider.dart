import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:uuid/uuid.dart';
import '../models/activity_model.dart';
import '../models/workout_model.dart';
import '../data/activity_repository.dart';

class ActivityProvider with ChangeNotifier {
  final ActivityRepository _repository = ActivityRepository();
  final _uuid = const Uuid();

  ActivityModel? _todayActivity;
  List<ActivityModel> _weeklyActivities = [];
  List<WorkoutModel> _workouts = [];
  bool _isLoading = false;

  // Pedometer related
  late Stream<StepCount> _stepCountStream;
  int _lastKnownTotalSteps = 0;

  ActivityModel? get todayActivity => _todayActivity;
  List<ActivityModel> get weeklyActivities => _weeklyActivities;
  List<WorkoutModel> get workouts => _workouts;
  bool get isLoading => _isLoading;

  ActivityProvider() {
    init();
  }

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    await fetchTodayActivity();
    await fetchWeeklyActivities();
    await fetchWorkouts();
    await _setupPedometer();

    _isLoading = false;
    notifyListeners();
  }

  String get _currentDate => DateFormat('yyyy-MM-dd').format(DateTime.now());

  Future<void> _setupPedometer() async {
    if (await Permission.activityRecognition.request().isGranted) {
      _stepCountStream = Pedometer.stepCountStream;
      _stepCountStream.listen(_onData).onError(_onError);
    }
  }

  void _onData(StepCount event) async {
    // Pedometer provides total steps since last boot. 
    // We update our daily count based on the increment.
    if (_lastKnownTotalSteps == 0) {
      _lastKnownTotalSteps = event.steps;
      return;
    }

    int increment = event.steps - _lastKnownTotalSteps;
    if (increment > 0 && _todayActivity != null) {
      _lastKnownTotalSteps = event.steps;
      _todayActivity = _todayActivity!.copyWith(steps: _todayActivity!.steps + increment);
      await _repository.saveActivity(_todayActivity!);
      notifyListeners();
    }
  }

  void _onError(Object error) => debugPrint("Pedometer Error: $error");

  Future<void> fetchTodayActivity() async {
    String date = _currentDate;
    _todayActivity = await _repository.getActivityByDate(date);
    if (_todayActivity == null) {
      _todayActivity = ActivityModel(
        id: _uuid.v4(),
        date: date,
        steps: 0,
        calories: 0,
        water: 0,
      );
      await _repository.saveActivity(_todayActivity!);
    }
    notifyListeners();
  }

  Future<void> updateWater(double water) async {
    if (_todayActivity != null) {
      _todayActivity = _todayActivity!.copyWith(water: _todayActivity!.water + water);
      await _repository.saveActivity(_todayActivity!);
      notifyListeners();
    }
  }

  Future<void> addWorkout(String type, double duration, double calories) async {
    final workout = WorkoutModel(
      id: _uuid.v4(),
      type: type,
      duration: duration,
      caloriesBurned: calories,
      timestamp: DateTime.now().toIso8601String(),
    );
    await _repository.saveWorkout(workout);
    
    if (_todayActivity != null) {
      _todayActivity = _todayActivity!.copyWith(calories: _todayActivity!.calories + calories);
      await _repository.saveActivity(_todayActivity!);
    }
    
    await fetchWorkouts();
    await fetchWeeklyActivities();
    notifyListeners();
  }

  Future<void> fetchWeeklyActivities() async {
    _weeklyActivities = await _repository.getWeeklyActivities();
    notifyListeners();
  }

  Future<void> fetchWorkouts() async {
    _workouts = await _repository.getAllWorkouts();
    notifyListeners();
  }

  // Fallback for manual testing or if sensor not available
  Future<void> updateStepsManual(int steps) async {
    if (_todayActivity != null) {
      _todayActivity = _todayActivity!.copyWith(steps: _todayActivity!.steps + steps);
      await _repository.saveActivity(_todayActivity!);
      notifyListeners();
    }
  }
}
