import 'package:flutter/material.dart';
import '../theme.dart';

enum AppButtonVariant { primary, dark, secondary, text }

/// A flat button. No elevation, ever — that's why this doesn't just use
/// [ElevatedButton] directly (its default has a shadow).
class AppButton extends StatelessWidget {
  final String title;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool fullWidth;

  const AppButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.fullWidth = true,
  });

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null;

    Color background;
    Color textColor;
    BoxBorder? border;

    switch (variant) {
      case AppButtonVariant.primary:
        background = AppColors.ember;
        textColor = AppColors.onAccent;
        break;
      case AppButtonVariant.dark:
        background = AppColors.surface;
        textColor = AppColors.ember;
        break;
      case AppButtonVariant.secondary:
        background = Colors.transparent;
        textColor = AppColors.ink;
        border = Border.all(color: AppColors.lineStrong);
        break;
      case AppButtonVariant.text:
        background = Colors.transparent;
        textColor = AppColors.inkMuted;
        break;
    }

    final child = Container(
      width: fullWidth ? double.infinity : null,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md, horizontal: AppSpacing.lg),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.button),
        border: border,
      ),
      alignment: Alignment.center,
      child: Text(
        title,
        style: AppFont.workSans(
          size: 16,
          weight: FontWeight.w600,
          color: textColor,
        ).copyWith(
          decoration: variant == AppButtonVariant.text ? TextDecoration.underline : TextDecoration.none,
        ),
      ),
    );

    return Opacity(
      opacity: disabled ? 0.5 : 1,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(AppRadius.button),
          child: child,
        ),
      ),
    );
  }
}
