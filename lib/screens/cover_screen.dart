import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/app_button.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

class CoverScreen extends StatelessWidget {
  const CoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 180, width: 180, child: _ArcMark()),
                      const SizedBox(height: AppSpacing.lg),
                      Text('Imigani', style: AppFont.fraunces(size: 40, weight: FontWeight.w700)),
                      const SizedBox(height: AppSpacing.sm),
                      SizedBox(
                        width: 260,
                        child: Text(
                          'Inkuru za mama, zivugwa buri joro — none zishya, zikoze ku bwenge',
                          textAlign: TextAlign.center,
                          style: AppFont.literata(size: 16, style: FontStyle.italic, color: AppColors.inkMuted, height: 1.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xl),
                child: Column(
                  children: [
                    AppButton(
                      title: 'Tangira',
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const SignupScreen()),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    GestureDetector(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                      ),
                      child: Text(
                        'Mfite konti? Injira',
                        style: AppFont.workSans(size: 14, color: AppColors.inkMuted).copyWith(
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A single, quiet decorative moment: three nested arcs in the spirit of
/// imigongo, Rwanda's traditional curved geometric art, sitting behind the
/// book icon. This is the one bold flourish on an otherwise disciplined app.
class _ArcMark extends StatelessWidget {
  const _ArcMark();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _ArcMarkPainter(),
      child: Center(
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: AppColors.ember,
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
          alignment: Alignment.center,
          child: const Icon(Icons.menu_book_outlined, size: 28, color: AppColors.background),
        ),
      ),
    );
  }
}

class _ArcMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final arcs = [
      (radius: size.width * 0.5, color: AppColors.line, sweep: 1.7),
      (radius: size.width * 0.37, color: AppColors.surface, sweep: 2.4),
      (radius: size.width * 0.27, color: AppColors.ember.withValues(alpha: 0.35), sweep: 3.2),
    ];

    for (final arc in arcs) {
      final paint = Paint()
        ..color = arc.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: arc.radius),
        -1.9,
        arc.sweep,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
