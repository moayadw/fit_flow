import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

/// Soft blurred circle used as a background decoration (Figma "Background+Blur").
class BackgroundGlow extends StatelessWidget {
  const BackgroundGlow({
    super.key,
    required this.color,
    required this.size,
    required this.blurSigma,
  });

  final Color color;
  final double size;
  final double blurSigma;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: RepaintBoundary(
        child: ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: SizedBox.square(
            dimension: size,
            child: DecoratedBox(
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
          ),
        ),
      ),
    );
  }
}
