import 'package:flutter/material.dart';

class WaterIntakeViewModel extends ChangeNotifier {
  int _dailyGoal = 2000; // daily goal in ml
  int _loggedIntake = 0;

  int get dailyGoal => _dailyGoal;
  int get loggedIntake => _loggedIntake;

  void logWater(int amount) {
    _loggedIntake += amount;
    if (_loggedIntake < 0) {
      _loggedIntake = 0; // Prevent negative water intake
    }
    notifyListeners();
  }

  void resetIntake() {
    _loggedIntake = 0;
    notifyListeners();
  }
}
