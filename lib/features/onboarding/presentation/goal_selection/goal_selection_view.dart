import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_icon_button.dart';
import '../../../../shared/widgets/app_top_bar.dart';
import 'providers/goal_selection_controller.dart';
import 'widgets/goal_selection_bottom_bar.dart';
import 'widgets/goal_selection_content.dart';

/// Onboarding goal and availability picker (Figma node 280:542).
class GoalSelectionView extends StatelessWidget {
  const GoalSelectionView({super.key});

  static const double _helpIconSize = 20;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      // The body and the bottom bar both use the controller; the Scaffold
      // is their nearest common parent, so the provider can't go lower.
      child: ChangeNotifierProvider<GoalSelectionController>(
        create: (_) => GoalSelectionController(),
        child: Scaffold(
          backgroundColor: AppColors.background,
          extendBody: true,
          appBar: AppTopBar(
            title: 'FitFlow',
            actions: [
              AppIconButton(
                icon: SvgPicture.asset(
                  AppAssets.help,
                  width: _helpIconSize,
                  height: _helpIconSize,
                ),
                tooltip: 'Help',
                // TODO(onboarding): open help when it exists.
                onPressed: () {},
              ),
            ],
          ),
          body: const GoalSelectionContent(),
          bottomNavigationBar: const GoalSelectionBottomBar(),
        ),
      ),
    );
  }
}
