import 'package:material_ui/material_ui.dart';

/// Tappable text link with no button chrome.
class TextLink extends StatelessWidget {
  const TextLink({
    super.key,
    required this.label,
    required this.style,
    required this.onTap,
  });

  final String label;
  final TextStyle style;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Text(label, style: style),
      ),
    );
  }
}
