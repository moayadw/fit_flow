import 'package:material_ui/material_ui.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

/// 21:9 image card with a "RECOMMENDED" caption (Figma node 280:601).
class RecommendationCard extends StatelessWidget {
  const RecommendationCard({super.key});

  static const double _imageOpacity = 0.6;
  static const double _captionInset = 16;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 21 / 9,
      child: Container(
        padding: const EdgeInsets.all(1),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.outlineLight),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              AppAssets.fitnessConcept,
              fit: BoxFit.cover,
              opacity: const AlwaysStoppedAnimation<double>(_imageOpacity),
              excludeFromSemantics: true,
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [AppColors.white, AppColors.white0, AppColors.white0],
                  stops: [0, 0.5, 1],
                ),
              ),
            ),
            Positioned(
              left: _captionInset,
              right: _captionInset,
              bottom: _captionInset,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('RECOMMENDED', style: AppTextStyles.badgeLabel),
                  Text(
                    'Optimal recovery cycle',
                    style: AppTextStyles.imageCaption,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
