import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/app_button.dart';
import '../widgets/app_input.dart';
import 'main_tabs_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  // Same idea as GenerateScreen: the button stays disabled until both
  // fields have something in them.
  bool get _canSubmit => _email.text.trim().isNotEmpty && _password.text.trim().isNotEmpty;

  void _login() {
    // No backend yet — any input just continues to the app.
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainTabsScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dusk,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Injira', style: AppFont.fraunces(size: 30, weight: FontWeight.w600)),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Komeza ku nkuru wasigayeho',
                  style: AppFont.literata(size: 15, style: FontStyle.italic, color: AppColors.boneMuted),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppInput(placeholder: 'Imeyili', icon: Icons.mail_outline, controller: _email, keyboardType: TextInputType.emailAddress, onChanged: (_) => setState(() {})),
                const SizedBox(height: AppSpacing.md),
                AppInput(placeholder: 'Ijambobanga', icon: Icons.lock_outline, controller: _password, obscureText: true, onChanged: (_) => setState(() {})),
                const SizedBox(height: AppSpacing.lg),
                AppButton(title: 'Injira', onPressed: _canSubmit ? _login : null),
                const SizedBox(height: AppSpacing.lg),
                GestureDetector(
                  onTap: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const SignupScreen()),
                  ),
                  child: Text(
                    'Nta konti ufite? Fungura konti',
                    style: AppFont.workSans(size: 14, color: AppColors.boneMuted).copyWith(decoration: TextDecoration.underline),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
