import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../../core/theme/app_text_styles.dart';
import '../providers/login_controller.dart';
import '../../../../../shared/widgets/app_text_field.dart';
import '../../../../../shared/widgets/text_link.dart';

/// "PASSWORD" label, "Forgot Password?" link and input (Figma node 280:647).
class PasswordField extends StatelessWidget {
  const PasswordField({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController controller = context.read<LoginController>();
    final String? error = context.select<LoginController, String?>(
      (controller) => controller.passwordError,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('PASSWORD', style: AppTextStyles.fieldLabel),
            TextLink(
              label: 'Forgot Password?',
              style: AppTextStyles.fieldLink,
              // TODO(auth): open the reset-password screen when it exists.
              onTap: () {},
            ),
          ],
        ),
        const SizedBox(height: 8),
        AppTextField(
          hintText: '••••••••',
          errorText: error,
          obscureText: true,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.password],
          onChanged: controller.updatePassword,
          onSubmitted: (_) => controller.signIn(),
        ),
      ],
    );
  }
}
