import 'package:flutter/material.dart';
import '../theme.dart';

/// A story's icon on a calm tinted square. The story's colour only tints the
/// background and the icon, so it never becomes a loud solid block.
class StoryBadge extends StatelessWidget {
  final Color color;
  final IconData icon;
  final double size;
  final double radius;

  const StoryBadge({
    super.key,
    required this.color,
    required this.icon,
    this.size = 44,
    this.radius = AppRadius.button,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: AppColors.tint(color), borderRadius: BorderRadius.circular(radius)),
      child: Icon(icon, size: size * 0.46, color: AppColors.onTint(color)),
    );
  }
}
