import 'package:flutter/material.dart';
import '../theme.dart';

/// A tappable icon with a 44x44 touch area. A bare 24px icon is too small to
/// hit reliably with a thumb.
class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color color;
  final double size;

  const AppIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.color = AppColors.bone,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox(width: 44, height: 44, child: Icon(icon, size: size, color: color)),
    );
  }
}
