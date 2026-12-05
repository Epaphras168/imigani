import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../services/auth_errors.dart';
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

  bool _loading = false;
  String? _error;

  Future<void> _login() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _email.text.trim(),
        password: _password.text,
      );
    } on FirebaseAuthException catch (e) {
      // Stay on this screen and show why it failed.
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = authErrorMessage(e);
      });
      return;
    }
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainTabsScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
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
                  style: AppFont.literata(size: 15, style: FontStyle.italic, color: AppColors.inkMuted),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppInput(placeholder: 'Imeyili', icon: Icons.mail_outline, controller: _email, keyboardType: TextInputType.emailAddress, onChanged: (_) => setState(() {})),
                const SizedBox(height: AppSpacing.md),
                AppInput(placeholder: 'Ijambobanga', icon: Icons.lock_outline, controller: _password, obscureText: true, onChanged: (_) => setState(() {})),
                const SizedBox(height: AppSpacing.lg),
                if (_error != null) ...[
                  Text(_error!, textAlign: TextAlign.center, style: AppFont.workSans(size: 13, color: AppColors.danger)),
                  const SizedBox(height: AppSpacing.md),
                ],
                AppButton(
                  title: _loading ? '...' : 'Injira',
                  onPressed: _canSubmit && !_loading ? _login : null,
                ),
                const SizedBox(height: AppSpacing.lg),
                GestureDetector(
                  onTap: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const SignupScreen()),
                  ),
                  child: Text(
                    'Nta konti ufite? Fungura konti',
                    style: AppFont.workSans(size: 14, color: AppColors.inkMuted).copyWith(decoration: TextDecoration.underline),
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
