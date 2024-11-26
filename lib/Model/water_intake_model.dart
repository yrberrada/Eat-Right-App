class WaterIntakeModel {
  int dailyGoal; // e.g., 2000 ml
  int loggedIntake; // e.g., how much water has been logged

  WaterIntakeModel({required this.dailyGoal, this.loggedIntake = 0});
}
//