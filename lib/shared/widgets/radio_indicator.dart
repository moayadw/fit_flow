import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';

/// 20px radio circle: outlined when off, blue with a white dot when on
/// (Figma nodes 280:562, 280:574).
class RadioIndicator extends StatelessWidget {
  const RadioIndicator({super.key, required this.selected});

  final bool selected;

  static const double _size = 20;
  static const double _dotSize = 8;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _size,
      height: _size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? AppColors.primary : null,
        border: selected ? null : Border.all(color: AppColors.outline),
      ),
      child: selected
          ? const SizedBox.square(
              dimension: _dotSize,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                ),
              ),
            )
          : null,
    );
  }
}
