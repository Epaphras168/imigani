import 'package:flutter/material.dart';
import '../theme.dart';

/// A flat filled text field. It has no outline until it is focused, then an
/// ember outline appears. No shadow, no fill animation.
class AppInput extends StatefulWidget {
  final String placeholder;
  final IconData? icon;
  final bool obscureText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;

  const AppInput({
    super.key,
    required this.placeholder,
    this.icon,
    this.obscureText = false,
    this.controller,
    this.onChanged,
    this.keyboardType,
  });

  @override
  State<AppInput> createState() => _AppInputState();
}

class _AppInputState extends State<AppInput> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (focused) => setState(() => _focused = focused),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.duskSurface,
          borderRadius: BorderRadius.circular(AppRadius.input),
          border: Border.all(color: _focused ? AppColors.ember : Colors.transparent),
        ),
        child: Row(
          children: [
            if (widget.icon != null) ...[
              Icon(widget.icon, size: 18, color: AppColors.boneMuted),
              const SizedBox(width: AppSpacing.sm),
            ],
            Expanded(
              child: TextField(
                controller: widget.controller,
                onChanged: widget.onChanged,
                obscureText: widget.obscureText,
                keyboardType: widget.keyboardType,
                style: AppFont.workSans(size: 15),
                decoration: InputDecoration(
                  hintText: widget.placeholder,
                  hintStyle: AppFont.workSans(size: 15, color: AppColors.boneMuted),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
