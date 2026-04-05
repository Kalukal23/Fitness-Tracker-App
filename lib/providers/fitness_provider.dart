import 'package:flutter/material.dart';
import '../models/fitness_activity.dart';
import '../database/database_helper.dart';

class FitnessProvider with ChangeNotifier {
  List<FitnessActivity> _activities = [];
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  List<FitnessActivity> get activities => _activities;

  Future<void> loadActivities() async {
    _activities = await _dbHelper.getAllActivities();
    notifyListeners();
  }

  Future<void> addActivity(FitnessActivity activity) async {
    await _dbHelper.insertActivity(activity);
    await loadActivities();
  }

  Future<void> deleteActivity(int id) async {
    await _dbHelper.deleteActivity(id);
    await loadActivities();
  }

  List<FitnessActivity> getTodayActivities() {
    final today = DateTime.now();
    return _activities.where((activity) {
      return activity.date.year == today.year &&
          activity.date.month == today.month &&
          activity.date.day == today.day;
    }).toList();
  }

  List<FitnessActivity> getWeekActivities() {
    final now = DateTime.now();
    final weekAgo = now.subtract(const Duration(days: 7));
    return _activities.where((activity) {
      return activity.date.isAfter(weekAgo);
    }).toList();
  }

  int getTotalSteps(List<FitnessActivity> activities) {
    return activities.fold(0, (sum, activity) => sum + activity.steps);
  }

  int getTotalCalories(List<FitnessActivity> activities) {
    return activities.fold(0, (sum, activity) => sum + activity.caloriesBurned);
  }

  int getTotalWorkoutMinutes(List<FitnessActivity> activities) {
    return activities.fold(0, (sum, activity) => sum + activity.workoutMinutes);
  }
}
