import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/app_button.dart';
import '../widgets/app_input.dart';
import 'login_screen.dart';
import 'main_tabs_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  bool get _canSubmit =>
      _name.text.trim().isNotEmpty && _email.text.trim().isNotEmpty && _password.text.trim().isNotEmpty;

  void _signup() {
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
                Text('Fungura igitabu', style: AppFont.fraunces(size: 30, weight: FontWeight.w600)),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  "Konti yawe, n'iy'umwana wawe",
                  style: AppFont.literata(size: 15, style: FontStyle.italic, color: AppColors.boneMuted),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppInput(placeholder: 'Amazina yawe', icon: Icons.person_outline, controller: _name, onChanged: (_) => setState(() {})),
                const SizedBox(height: AppSpacing.md),
                AppInput(placeholder: 'Imeyili', icon: Icons.mail_outline, controller: _email, keyboardType: TextInputType.emailAddress, onChanged: (_) => setState(() {})),
                const SizedBox(height: AppSpacing.md),
                AppInput(placeholder: 'Ijambobanga', icon: Icons.lock_outline, controller: _password, obscureText: true, onChanged: (_) => setState(() {})),
                const SizedBox(height: AppSpacing.lg),
                AppButton(title: 'Fungura konti', onPressed: _canSubmit ? _signup : null),
                const SizedBox(height: AppSpacing.lg),
                GestureDetector(
                  onTap: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  ),
                  child: Text(
                    'Ufite konti? Injira',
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
