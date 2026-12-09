import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_text_styles.dart';
import 'auth_logo_badge.dart';

/// Logo, title and welcome text (Figma node 280:631).
class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const AuthLogoBadge(),
        const SizedBox(height: 24),
        Text(
          'FitFlow Pure',
          textAlign: TextAlign.center,
          style: AppTextStyles.authTitle,
        ),
        const SizedBox(height: 8),
        Text(
          "Welcome back. Let's keep moving.",
          textAlign: TextAlign.center,
          style: AppTextStyles.authSubtitle,
        ),
      ],
    );
  }
}
