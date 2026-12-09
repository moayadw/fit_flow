import 'dart:ui' show ImageFilter;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/theme/app_colors.dart';

/// FitFlow logo with a drop shadow that follows the logo's shape
/// (Figma: drop-shadow 0 4px 3px rgba(0,0,0,0.1)).
class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  static const double _boxSize = 128;
  static const double _logoSize = 120;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: _boxSize,
      child: Center(
        child: Stack(
          children: [
            Transform.translate(
              offset: const Offset(0, 4),
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 1.5, sigmaY: 1.5),
                child: SvgPicture.asset(
                  AppAssets.fitflowLogo,
                  width: _logoSize,
                  height: _logoSize,
                  colorFilter: const ColorFilter.mode(
                    AppColors.logoShadow,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            SvgPicture.asset(
              AppAssets.fitflowLogo,
              width: _logoSize,
              height: _logoSize,
            ),
          ],
        ),
      ),
    );
  }
}
