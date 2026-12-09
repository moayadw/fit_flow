import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import 'widgets/splash_branding.dart';
import 'widgets/splash_footer.dart';

/// FitFlow splash screen (Figma node 200:124).
class SplashView extends StatelessWidget {
  const SplashView({super.key});

  static const double _footerBottomOffset = 64;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: const Scaffold(
        backgroundColor: AppColors.primary,
        body: SafeArea(
          child: Stack(
            children: [
              Center(child: SplashBranding()),
              Positioned(
                left: 0,
                right: 0,
                bottom: _footerBottomOffset,
                child: SplashFooter(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
