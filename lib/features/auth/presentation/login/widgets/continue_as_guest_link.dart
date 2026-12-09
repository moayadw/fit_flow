import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../shared/widgets/text_link.dart';
import '../../../../onboarding/presentation/goal_selection/goal_selection_view.dart';

/// "Continue as Guest" link; skips sign-in and opens onboarding.
/// Not in the Figma login design.
class ContinueAsGuestLink extends StatelessWidget {
  const ContinueAsGuestLink({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextLink(
        label: 'Continue as Guest',
        style: AppTextStyles.fieldLink,
        onTap: () => Navigator.of(context).pushReplacement(
          MaterialPageRoute<void>(builder: (_) => const GoalSelectionView()),
        ),
      ),
    );
  }
}
