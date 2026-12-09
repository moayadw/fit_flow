import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_text_styles.dart';

/// "Select Your Goal" title and subtitle (Figma node 280:544).
class GoalSelectionHeader extends StatelessWidget {
  const GoalSelectionHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 39.7, bottom: 32.75),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 7.3,
        children: [
          Semantics(
            header: true,
            child: Text('Select Your Goal', style: AppTextStyles.pageTitle),
          ),
          Text(
            'Customize your journey for precision performance.',
            style: AppTextStyles.pageSubtitle,
          ),
        ],
      ),
    );
  }
}
