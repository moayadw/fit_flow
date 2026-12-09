import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../../core/theme/app_text_styles.dart';
import '../providers/login_controller.dart';
import '../../../../../shared/widgets/app_text_field.dart';

/// "EMAIL ADDRESS" label and input (Figma node 280:642).
class EmailField extends StatelessWidget {
  const EmailField({super.key});

  @override
  Widget build(BuildContext context) {
    final String? error = context.select<LoginController, String?>(
      (controller) => controller.emailError,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('EMAIL ADDRESS', style: AppTextStyles.fieldLabel),
        const SizedBox(height: 8.5),
        AppTextField(
          hintText: 'name@example.com',
          errorText: error,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.email],
          onChanged: context.read<LoginController>().updateEmail,
        ),
      ],
    );
  }
}
