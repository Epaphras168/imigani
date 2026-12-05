import 'package:flutter/material.dart';

/// A flat filled circle with a centered icon. No shadow.
class IconCircle extends StatelessWidget {
  final IconData icon;
  final double size;
  final double? iconSize;
  final Color color;
  final Color backgroundColor;

  const IconCircle({
    super.key,
    required this.icon,
    this.size = 40,
    this.iconSize,
    this.color = Colors.white,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Icon(icon, size: iconSize ?? size * 0.5, color: color),
    );
  }
}
