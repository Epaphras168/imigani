import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../services/auth_errors.dart';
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

  bool _loading = false;
  String? _error;

  Future<void> _signup() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _email.text.trim(),
        password: _password.text,
      );
      // Firebase only stores email + password at creation, so the name is
      // saved onto the account as its "display name" right afterwards.
      await cred.user?.updateDisplayName(_name.text.trim());
    } on FirebaseAuthException catch (e) {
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
                Text('Fungura igitabu', style: AppFont.fraunces(size: 30, weight: FontWeight.w600)),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  "Konti yawe, n'iy'umwana wawe",
                  style: AppFont.literata(size: 15, style: FontStyle.italic, color: AppColors.inkMuted),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppInput(placeholder: 'Amazina yawe', icon: Icons.person_outline, controller: _name, onChanged: (_) => setState(() {})),
                const SizedBox(height: AppSpacing.md),
                AppInput(placeholder: 'Imeyili', icon: Icons.mail_outline, controller: _email, keyboardType: TextInputType.emailAddress, onChanged: (_) => setState(() {})),
                const SizedBox(height: AppSpacing.md),
                AppInput(placeholder: 'Ijambobanga', icon: Icons.lock_outline, controller: _password, obscureText: true, onChanged: (_) => setState(() {})),
                const SizedBox(height: AppSpacing.lg),
                if (_error != null) ...[
                  Text(_error!, textAlign: TextAlign.center, style: AppFont.workSans(size: 13, color: AppColors.danger)),
                  const SizedBox(height: AppSpacing.md),
                ],
                AppButton(
                  title: _loading ? '...' : 'Fungura konti',
                  onPressed: _canSubmit && !_loading ? _signup : null,
                ),
                const SizedBox(height: AppSpacing.lg),
                GestureDetector(
                  onTap: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  ),
                  child: Text(
                    'Ufite konti? Injira',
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
