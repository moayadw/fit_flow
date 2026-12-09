import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// One segment of a [SegmentedSelector] (Figma nodes 280:593, 280:595).
class SegmentedSelectorItem extends StatelessWidget {
  const SegmentedSelectorItem({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  static const BorderRadius _radius = BorderRadius.all(Radius.circular(8));

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : null,
            borderRadius: _radius,
            boxShadow: selected
                ? const [
                    BoxShadow(
                      color: AppColors.shadow5,
                      offset: Offset(0, 1),
                      blurRadius: 1,
                    ),
                  ]
                : null,
          ),
          child: Text(
            label,
            style: selected
                ? AppTextStyles.segmentLabelSelected
                : AppTextStyles.segmentLabel,
          ),
        ),
      ),
    );
  }
}
