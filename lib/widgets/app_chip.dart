import 'package:flutter/material.dart';
import '../theme.dart';

/// A selectable pill. Selected = solid dark fill; unselected = outline only.
class AppChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const AppChip({super.key, required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm, horizontal: AppSpacing.md),
          decoration: BoxDecoration(
            color: selected ? AppColors.ember : Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(color: selected ? AppColors.ember : AppColors.line),
          ),
          child: Text(
            label,
            style: AppFont.workSans(size: 14, color: selected ? AppColors.dusk : AppColors.bone),
          ),
        ),
      ),
    );
  }
}
