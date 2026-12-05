import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/story.dart';
import '../state/story_store.dart';
import '../theme.dart';
import '../widgets/app_button.dart';
import '../widgets/app_card.dart';
import 'main_tabs_screen.dart';

class ApproveScreen extends StatelessWidget {
  const ApproveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<StoryStore>();
    final draft = store.draft;

    if (draft == null) {
      return Scaffold(
        backgroundColor: AppColors.dusk,
        body: Center(
          child: Text('Nta nkuru iri gusuzumwa.', style: AppFont.workSans(color: AppColors.boneMuted)),
        ),
      );
    }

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
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(Icons.close, color: AppColors.bone),
                  ),
                  Text('Suzuma inkuru', style: AppFont.fraunces(size: 19, weight: FontWeight.w600)),
                  const SizedBox(width: 22),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.duskSurface,
                      borderRadius: BorderRadius.circular(AppRadius.card),
                      border: Border.all(color: AppColors.moss),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          margin: const EdgeInsets.only(top: 2),
                          decoration: const BoxDecoration(color: AppColors.moss, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: const Icon(Icons.check, size: 14, color: AppColors.bone),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            "Twasuzumye iyi nkuru: nta magambo akabije, ikwiye abana b'ibyiciro byose.",
                            style: AppFont.workSans(size: 13, color: AppColors.bone).copyWith(height: 1.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(draft.title, style: AppFont.fraunces(size: 20, weight: FontWeight.w600)),
                        const SizedBox(height: AppSpacing.sm),
                        Text(draft.excerpt, style: AppFont.literata(size: 14, height: 1.4)),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          '${draft.pages} urup.  ·  ${draft.category.label}  ·  ${draft.durationMin} min isomwa',
                          style: AppFont.workSans(size: 12, color: AppColors.boneMuted),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  AppButton(
                    title: 'Bika mu gitabu',
                    onPressed: () {
                      store.approveDraft();
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => const MainTabsScreen()),
                        (route) => false,
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppButton(
                    title: 'Andika ukundi',
                    variant: AppButtonVariant.secondary,
                    onPressed: () {
                      store.setDraft(null);
                      Navigator.of(context).pop();
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppButton(
                    title: 'Hindura ibyo wanditse',
                    variant: AppButtonVariant.text,
                    onPressed: () => Navigator.of(context).pop(),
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
}
