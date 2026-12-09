import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../shared/widgets/segmented_selector.dart';
import '../providers/goal_selection_controller.dart';
import '../weekly_availability.dart';
import 'recommendation_card.dart';

/// "Weekly Availability" heading, day picker and recommendation
/// (Figma node 280:588).
class AvailabilitySection extends StatelessWidget {
  const AvailabilitySection({super.key});

  @override
  Widget build(BuildContext context) {
    final WeeklyAvailability selected = context
        .select<GoalSelectionController, WeeklyAvailability>(
          (controller) => controller.availability,
        );

    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              'Weekly Availability',
              style: AppTextStyles.sectionTitle,
            ),
          ),
          const SizedBox(height: 16),
          SegmentedSelector<WeeklyAvailability>(
            values: WeeklyAvailability.values,
            selected: selected,
            labelOf: (availability) => availability.label,
            onChanged: context
                .read<GoalSelectionController>()
                .selectAvailability,
          ),
          const SizedBox(height: 30),
          const RecommendationCard(),
        ],
      ),
    );
  }
}
