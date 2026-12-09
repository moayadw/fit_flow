import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../features/auth/presentation/login/login_view.dart';
import '../features/splash/presentation/splash/providers/startup_controller.dart';
import '../features/splash/presentation/splash/splash_view.dart';

/// Shows the splash screen, then fades to the login screen once
/// [StartupController] is ready.
class StartupGate extends StatelessWidget {
  const StartupGate({super.key});

  static const Duration _fadeDuration = Duration(milliseconds: 400);

  @override
  Widget build(BuildContext context) {
    final bool isReady = context.select<StartupController, bool>(
      (controller) => controller.isReady,
    );

    return AnimatedSwitcher(
      duration: _fadeDuration,
      child: isReady ? const LoginView() : const SplashView(),
    );
  }
}
