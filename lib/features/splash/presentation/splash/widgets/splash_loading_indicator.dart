import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';

/// 32px white circular loader shown while the app starts.
class SplashLoadingIndicator extends StatelessWidget {
  const SplashLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.square(
      dimension: 32,
      child: CircularProgressIndicator(
        strokeWidth: 4,
        color: AppColors.white,
        backgroundColor: AppColors.white30,
      ),
    );
  }
}
