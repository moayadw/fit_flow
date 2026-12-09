import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../../shared/widgets/radio_option_card.dart';
import '../fitness_goal.dart';
import '../providers/goal_selection_controller.dart';

/// The three goal cards; one is always selected (Figma node 280:551).
class GoalOptionList extends StatelessWidget {
  const GoalOptionList({super.key});

  @override
  Widget build(BuildContext context) {
    final FitnessGoal selected = context
        .select<GoalSelectionController, FitnessGoal>(
          (controller) => controller.goal,
        );
    final GoalSelectionController controller = context
        .read<GoalSelectionController>();

    return Column(
      spacing: 12,
      children: [
        for (final FitnessGoal goal in FitnessGoal.values)
          RadioOptionCard(
            icon: SvgPicture.asset(goal.iconAsset, excludeFromSemantics: true),
            title: goal.title,
            subtitle: goal.description,
            selected: goal == selected,
            onTap: () => controller.selectGoal(goal),
          ),
      ],
    );
  }
}
