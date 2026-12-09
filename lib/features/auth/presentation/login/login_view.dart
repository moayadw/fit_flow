import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/background_glow.dart';
import 'widgets/login_content.dart';

/// Login screen (Figma node 280:624).
class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: const Scaffold(
        backgroundColor: AppColors.background,
        body: Stack(
          children: [
            Positioned(
              top: 0,
              right: 0,
              child: BackgroundGlow(
                color: AppColors.glowBlue,
                size: 256,
                blurSigma: 50,
              ),
            ),
            Positioned(
              left: 0,
              bottom: 0,
              child: BackgroundGlow(
                color: AppColors.glowGreen,
                size: 384,
                blurSigma: 60,
              ),
            ),
            SafeArea(child: LoginContent()),
          ],
        ),
      ),
    );
  }
}
