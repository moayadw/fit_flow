import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/theme/app_colors.dart';

/// 64px blue rounded badge with the FitFlow logo (Figma node 280:633;
/// Figma's generic icon replaced with the brand mark).
class AuthLogoBadge extends StatelessWidget {
  const AuthLogoBadge({super.key});

  static const double _size = 64;
  static const double _iconSize = 36;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _size,
      height: _size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.primaryDark,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow5,
            offset: Offset(0, 1),
            blurRadius: 2,
          ),
        ],
      ),
      child: SvgPicture.asset(
        AppAssets.fitflowLogo,
        width: _iconSize,
        height: _iconSize,
        semanticsLabel: 'FitFlow logo',
      ),
    );
  }
}
