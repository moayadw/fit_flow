import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'radio_indicator.dart';

/// Selectable card with an icon tile, title, subtitle and radio
/// (Figma nodes 280:552, 280:564).
class RadioOptionCard extends StatelessWidget {
  const RadioOptionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final Widget icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  static const double _iconTileSize = 48;
  static const double _gap = 16;

  /// Border plus padding stays 18px either way, so content doesn't shift.
  static const double _inset = 18;
  static const BorderRadius _radius = BorderRadius.all(Radius.circular(12));

  @override
  Widget build(BuildContext context) {
    final double borderWidth = selected ? 2 : 1;

    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: Material(
        color: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: _radius,
          side: BorderSide(
            color: selected ? AppColors.primary : AppColors.outlineLight,
            width: borderWidth,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: _radius,
          child: Padding(
            padding: EdgeInsets.all(_inset - borderWidth),
            child: Row(
              children: [
                Container(
                  width: _iconTileSize,
                  height: _iconTileSize,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.iconTile,
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  child: icon,
                ),
                const SizedBox(width: _gap),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: AppTextStyles.optionTitle),
                      Text(subtitle, style: AppTextStyles.optionSubtitle),
                    ],
                  ),
                ),
                const SizedBox(width: _gap),
                RadioIndicator(selected: selected),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
