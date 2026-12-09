import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../../shared/widgets/app_card.dart';
import '../../../../../shared/widgets/labeled_divider.dart';
import '../providers/login_controller.dart';
import 'continue_as_guest_link.dart';
import 'email_field.dart';
import 'password_field.dart';
import 'sign_in_button.dart';
import 'social_sign_in_buttons.dart';

/// Login form and social sign-in, inside a card (Figma node 280:640).
///
/// Owns [LoginController], so only this card sits under the provider;
/// the header, footer and background stay outside it.
class LoginFormCard extends StatelessWidget {
  const LoginFormCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<LoginController>(
      create: (_) => LoginController(),
      child: const AppCard(
        child: AutofillGroup(
          child: Column(
            children: [
              EmailField(),
              SizedBox(height: 16),
              PasswordField(),
              SizedBox(height: 16),
              SignInButton(),
              SizedBox(height: 16),
              LabeledDivider(label: 'OR CONTINUE WITH'),
              SizedBox(height: 16),
              SocialSignInButtons(),
              SizedBox(height: 16),
              ContinueAsGuestLink(),
            ],
          ),
        ),
      ),
    );
  }
}
