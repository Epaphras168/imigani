import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/story_store.dart';
import '../theme.dart';
import '../widgets/app_card.dart';
import 'cover_screen.dart';

class _SettingRow {
  final IconData icon;
  final String label;
  final String value;

  const _SettingRow(this.icon, this.label, [this.value = '']);
}

const _settings = [
  _SettingRow(Icons.public, 'Ururimi', 'Ikinyarwanda'),
  _SettingRow(Icons.mic_none, "Ijwi ry'inkuru", 'Nyogokuru'),
  _SettingRow(Icons.credit_card, 'Kwishyura'),
  _SettingRow(Icons.shield_outlined, 'Ubwigenge'),
];

/// "Aline Uwase" -> "AU", "Aline" -> "A". Falls back to "?" for no name.
String _initials(String name) {
  final parts = name.trim().split(' ').where((p) => p.isNotEmpty).toList();
  if (parts.isEmpty) return '?';
  if (parts.length == 1) return parts[0][0].toUpperCase();
  return (parts[0][0] + parts[1][0]).toUpperCase();
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final storyCount = context.watch<StoryStore>().myStories.length;
    final canPop = Navigator.of(context).canPop();
    final user = FirebaseAuth.instance.currentUser;
    final name = (user?.displayName ?? '').isEmpty ? 'Mama' : user!.displayName!;

    return Scaffold(
      backgroundColor: AppColors.dusk,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 22,
                    child: canPop
                        ? GestureDetector(
                            onTap: () => Navigator.of(context).pop(),
                            child: const Icon(Icons.arrow_back, color: AppColors.bone),
                          )
                        : null,
                  ),
                  Text('Konti yanjye', style: AppFont.fraunces(size: 19, weight: FontWeight.w600)),
                  const SizedBox(width: 22),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                children: [
                  AppCard(
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: const BoxDecoration(color: AppColors.bone, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: Text(_initials(name), style: AppFont.workSans(size: 16, weight: FontWeight.w700, color: AppColors.ember)),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(name, style: AppFont.fraunces(size: 18, weight: FontWeight.w600)),
                            const SizedBox(height: 2),
                            Text('Inkuru $storyCount wanditse', style: AppFont.workSans(size: 13, color: AppColors.boneMuted)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text('Imigenzo', style: AppFont.workSans(size: 13, color: AppColors.boneMuted)),
                  const SizedBox(height: AppSpacing.xs),
                  for (int i = 0; i < _settings.length; i++) _settingRow(_settings[i], isLast: i == _settings.length - 1),
                  const SizedBox(height: AppSpacing.xl),
                  GestureDetector(
                    onTap: () async {
                      await FirebaseAuth.instance.signOut();
                      if (!context.mounted) return;
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => const CoverScreen()),
                        (route) => false,
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                      child: Row(
                        children: [
                          const Icon(Icons.logout, size: 18, color: AppColors.clay),
                          const SizedBox(width: AppSpacing.sm),
                          Text('Gusohoka', style: AppFont.workSans(size: 15, weight: FontWeight.w600, color: AppColors.clay)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _settingRow(_SettingRow row, {required bool isLast}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      decoration: BoxDecoration(
        border: isLast ? null : const Border(bottom: BorderSide(color: AppColors.line, width: 1)),
      ),
      child: Row(
        children: [
          Icon(row.icon, size: 18, color: AppColors.boneMuted),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: Text(row.label, style: AppFont.workSans(size: 15))),
          if (row.value.isNotEmpty) ...[
            Text(row.value, style: AppFont.workSans(size: 14, color: AppColors.boneMuted)),
            const SizedBox(width: AppSpacing.xs),
          ],
          const Icon(Icons.chevron_right, size: 18, color: AppColors.boneMuted),
        ],
      ),
    );
  }
}
