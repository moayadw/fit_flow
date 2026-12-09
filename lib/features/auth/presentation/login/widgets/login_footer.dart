import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../shared/widgets/text_link.dart';

/// "Create Account" prompt and legal links (Figma node 280:675).
class LoginFooter extends StatelessWidget {
  const LoginFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.end,
          spacing: 4,
          children: [
            Text('New to FitFlow?', style: AppTextStyles.footerPrompt),
            TextLink(
              label: 'Create Account',
              style: AppTextStyles.footerAction,
              // TODO(auth): open the sign-up screen when it exists.
              onTap: () {},
            ),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextLink(
              label: 'Terms of Service',
              style: AppTextStyles.legalLink,
              // TODO: open the Terms of Service.
              onTap: () {},
            ),
            const SizedBox(width: 16),
            ExcludeSemantics(
              child: Text('•', style: AppTextStyles.legalSeparator),
            ),
            const SizedBox(width: 16),
            TextLink(
              label: 'Privacy Policy',
              style: AppTextStyles.legalLink,
              // TODO: open the Privacy Policy.
              onTap: () {},
            ),
          ],
        ),
      ],
    );
  }
}
