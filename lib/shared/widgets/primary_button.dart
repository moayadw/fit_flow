import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Full-width 56px primary button (Figma nodes 280:656, 280:617).
///
/// Defaults to the login style: rounded, shadowed, dark blue. Set [pill],
/// [color], [textStyle] and [trailing] for other variants.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color = AppColors.primaryDark,
    this.textStyle,
    this.trailing,
    this.pill = false,
  });

  final String label;
  final VoidCallback onPressed;
  final Color color;
  final TextStyle? textStyle;
  final Widget? trailing;

  /// Fully rounded ends and no shadow.
  final bool pill;

  static const double _height = 56;
  static const double _trailingGap = 8;
  static const BorderRadius _radius = BorderRadius.all(Radius.circular(12));
  static const BorderRadius _pillRadius = BorderRadius.all(
    Radius.circular(9999),
  );
  static const List<BoxShadow> _shadow = [
    BoxShadow(
      color: AppColors.shadow10,
      offset: Offset(0, 4),
      blurRadius: 6,
      spreadRadius: -1,
    ),
    BoxShadow(
      color: AppColors.shadow10,
      offset: Offset(0, 2),
      blurRadius: 4,
      spreadRadius: -2,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = pill ? _pillRadius : _radius;
    final Widget? trailingWidget = trailing;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: pill ? null : _shadow,
      ),
      child: Material(
        color: color,
        borderRadius: radius,
        child: InkWell(
          onTap: onPressed,
          borderRadius: radius,
          child: SizedBox(
            width: double.infinity,
            height: _height,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(label, style: textStyle ?? AppTextStyles.buttonPrimary),
                if (trailingWidget != null) ...[
                  const SizedBox(width: _trailingGap),
                  trailingWidget,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
