import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_text_styles.dart';
import 'splash_logo.dart';

/// Logo, app name and tagline, centered on the splash screen.
class SplashBranding extends StatelessWidget {
  const SplashBranding({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SplashLogo(),
        const SizedBox(height: 24),
        Text(
          'FitFlow',
          textAlign: TextAlign.center,
          style: AppTextStyles.splashTitle,
        ),
        const SizedBox(height: 8),
        Text(
          'ELEVATE YOUR MOVEMENT',
          textAlign: TextAlign.center,
          style: AppTextStyles.splashTagline,
        ),
      ],
    );
  }
}
