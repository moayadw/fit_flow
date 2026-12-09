import 'package:material_ui/material_ui.dart';

import '../fitness_goal.dart';
import '../weekly_availability.dart';

/// Holds the goal and weekly availability picked during onboarding.
class GoalSelectionController extends ChangeNotifier {
  FitnessGoal _goal = FitnessGoal.getStrong;
  FitnessGoal get goal => _goal;

  WeeklyAvailability _availability = WeeklyAvailability.three;
  WeeklyAvailability get availability => _availability;

  void selectGoal(FitnessGoal goal) {
    if (goal == _goal) return;
    _goal = goal;
    notifyListeners();
  }

  void selectAvailability(WeeklyAvailability availability) {
    if (availability == _availability) return;
    _availability = availability;
    notifyListeners();
  }

  void submit() {
    // TODO(onboarding): save the choice and open the next screen.
  }
}
