import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/theme/app_text_styles.dart';

/// "POWERED BY [G] Google" attribution row.
class PoweredByGoogle extends StatelessWidget {
  const PoweredByGoogle({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('POWERED BY', style: AppTextStyles.poweredByLabel),
        const SizedBox(width: 8),
        SvgPicture.asset(AppAssets.googleLogo, width: 16, height: 16),
        const SizedBox(width: 4),
        Text('Google', style: AppTextStyles.poweredByBrand),
      ],
    );
  }
}
