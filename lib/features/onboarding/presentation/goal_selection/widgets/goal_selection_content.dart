import 'package:material_ui/material_ui.dart';

import 'availability_section.dart';
import 'goal_option_list.dart';
import 'goal_selection_header.dart';

/// Scrollable page body, max 448px wide (Figma node 280:543).
class GoalSelectionContent extends StatelessWidget {
  const GoalSelectionContent({super.key});

  static const double _maxWidth = 448;
  static const double _horizontalPadding = 20;

  @override
  Widget build(BuildContext context) {
    // With extendBody, the bottom padding includes the fixed bottom bar.
    final double bottomInset = MediaQuery.paddingOf(context).bottom;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        _horizontalPadding,
        0,
        _horizontalPadding,
        bottomInset + _horizontalPadding,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _maxWidth),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GoalSelectionHeader(),
              GoalOptionList(),
              AvailabilitySection(),
            ],
          ),
        ),
      ),
    );
  }
}
