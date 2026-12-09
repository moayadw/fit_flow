import 'dart:ui' show ImageFilter;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../shared/widgets/primary_button.dart';
import '../providers/goal_selection_controller.dart';

/// Frosted bottom area with Continue and a hint (Figma node 280:615).
class GoalSelectionBottomBar extends StatelessWidget {
  const GoalSelectionBottomBar({super.key});

  static const double _blurSigma = 6;
  static const double _maxWidth = 448;
  static const double _arrowSize = 16;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: _blurSigma, sigmaY: _blurSigma),
        child: DecoratedBox(
          decoration: const BoxDecoration(
            color: AppColors.white80,
            border: Border(top: BorderSide(color: AppColors.outlineLight)),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Center(
                heightFactor: 1,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: _maxWidth),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 16,
                    children: [
                      PrimaryButton(
                        label: 'Continue',
                        pill: true,
                        color: AppColors.primary,
                        textStyle: AppTextStyles.buttonPill,
                        trailing: SvgPicture.asset(
                          AppAssets.arrowForward,
                          width: _arrowSize,
                          height: _arrowSize,
                          excludeFromSemantics: true,
                        ),
                        onPressed: context
                            .read<GoalSelectionController>()
                            .submit,
                      ),
                      Text(
                        'YOU CAN CHANGE THIS LATER IN PROFILE',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.overline,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
