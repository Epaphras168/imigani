import 'package:flutter/material.dart';
import '../theme.dart';

/// A thin, flat progress bar — just two stacked rounded rectangles.
class AppProgressBar extends StatelessWidget {
  final double progress; // 0.0–1.0
  final Color color;
  final Color trackColor;

  const AppProgressBar({
    super.key,
    required this.progress,
    this.color = AppColors.ember,
    this.trackColor = AppColors.line,
  });

  @override
  Widget build(BuildContext context) {
    final clamped = progress.clamp(0.0, 1.0);
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          height: 4,
          width: double.infinity,
          decoration: BoxDecoration(color: trackColor, borderRadius: BorderRadius.circular(AppRadius.pill)),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Container(
              height: 4,
              width: constraints.maxWidth * clamped,
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(AppRadius.pill)),
            ),
          ),
        );
      },
    );
  }
}
