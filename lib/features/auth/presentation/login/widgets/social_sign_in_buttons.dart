import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../shared/widgets/secondary_button.dart';

/// Google and Apple sign-in buttons side by side (Figma node 280:664),
/// using the official Google "G" and Apple logo.
class SocialSignInButtons extends StatelessWidget {
  const SocialSignInButtons({super.key});

  static const double _iconSize = 20;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SecondaryButton(
            label: 'Google',
            icon: SvgPicture.asset(
              AppAssets.googleG,
              width: _iconSize,
              height: _iconSize,
              excludeFromSemantics: true,
            ),
            // TODO(auth): start Google sign-in.
            onPressed: () {},
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: SecondaryButton(
            label: 'Apple',
            icon: const Icon(
              Icons.apple,
              size: _iconSize,
              color: AppColors.textPrimary,
            ),
            // TODO(auth): start Apple sign-in.
            onPressed: () {},
          ),
        ),
      ],
    );
  }
}
