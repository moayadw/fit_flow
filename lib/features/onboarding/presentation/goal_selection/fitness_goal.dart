import '../../../../core/constants/app_assets.dart';

/// Training goals offered during onboarding.
enum FitnessGoal {
  buildMuscle(
    title: 'Build Muscle',
    description: 'Focus on hypertrophy and strength.',
    iconAsset: AppAssets.goalBuildMuscle,
  ),
  getStrong(
    title: 'Get Strong',
    description: 'Prioritize heavy lifting and power.',
    iconAsset: AppAssets.goalGetStrong,
  ),
  generalFitness(
    title: 'General Fitness',
    description: 'Balanced health and mobility.',
    iconAsset: AppAssets.goalGeneralFitness,
  );

  const FitnessGoal({
    required this.title,
    required this.description,
    required this.iconAsset,
  });

  final String title;
  final String description;
  final String iconAsset;
}
