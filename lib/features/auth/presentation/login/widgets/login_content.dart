import 'package:material_ui/material_ui.dart';

import 'login_footer.dart';
import 'login_form_card.dart';
import 'login_header.dart';

/// Scrollable, vertically centered login column, max 448px wide
/// (Figma node 280:629).
class LoginContent extends StatelessWidget {
  const LoginContent({super.key});

  static const double _maxWidth = 448;
  static const EdgeInsets _padding = EdgeInsets.symmetric(
    horizontal: 20,
    vertical: 24,
  );

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: _padding,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.maxHeight - _padding.vertical,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: _maxWidth),
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  LoginHeader(),
                  SizedBox(height: 40),
                  LoginFormCard(),
                  SizedBox(height: 32),
                  LoginFooter(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
