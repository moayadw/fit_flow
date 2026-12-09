import 'package:material_ui/material_ui.dart';

import 'powered_by_google.dart';
import 'splash_loading_indicator.dart';

/// Loader and attribution shown at the bottom of the splash screen.
class SplashFooter extends StatelessWidget {
  const SplashFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SplashLoadingIndicator(),
        SizedBox(height: 32),
        PoweredByGoogle(),
      ],
    );
  }
}
