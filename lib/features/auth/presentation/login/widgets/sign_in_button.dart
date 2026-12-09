import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../../shared/widgets/primary_button.dart';
import '../providers/login_controller.dart';

/// "Sign In" button of the login form (Figma node 280:640).
class SignInButton extends StatelessWidget {
  const SignInButton({super.key});

  @override
  Widget build(BuildContext context) {
    return PrimaryButton(
      label: 'Sign In',
      onPressed: () => context.read<LoginController>().signIn(),
    );
  }
}
