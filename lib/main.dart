import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'app/startup_gate.dart';
import 'core/theme/app_colors.dart';
import 'features/splash/presentation/splash/providers/startup_controller.dart';

void main() {
  runApp(const FitFlowApp());
}

class FitFlowApp extends StatelessWidget {
  const FitFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FitFlow',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      ),
      home: ChangeNotifierProvider<StartupController>(
        create: (_) => StartupController(),
        child: const StartupGate(),
      ),
    );
  }
}
