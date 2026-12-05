import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/mock_stories.dart';
import '../models/story.dart';
import '../state/story_store.dart';
import '../theme.dart';
import '../widgets/icon_circle.dart';
import '../widgets/progress_bar.dart';
import 'profile_screen.dart';
import 'story_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onCreateStory;

  const HomeScreen({super.key, required this.onCreateStory});

  @override
  Widget build(BuildContext context) {
    // context.watch rebuilds this widget whenever StoryStore calls
    // notifyListeners() — e.g. right after a new story is approved.
    final store = context.watch<StoryStore>();
    final featured = store.stories.take(5).toList();
    final inProgress = store.inProgress;

    return Scaffold(
      backgroundColor: AppColors.dusk,
      body: Stack(
        children: [
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.xxl * 2),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.menu, color: AppColors.bone),
                    Text('Imigani', style: AppFont.fraunces(size: 20, weight: FontWeight.w600)),
                    GestureDetector(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const ProfileScreen()),
                      ),
                      child: const IconCircle(
                        icon: Icons.person_outline,
                        size: 36,
                        iconSize: 16,
                        backgroundColor: AppColors.bone,
                        color: AppColors.ember,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                _SearchBar(),
                const SizedBox(height: AppSpacing.lg),
                _CategoryGrid(),
                const SizedBox(height: AppSpacing.lg),
                Text('Ibizwi cyane', style: AppFont.fraunces(size: 18, weight: FontWeight.w600)),
                const SizedBox(height: AppSpacing.sm),
                SizedBox(
                  height: 110,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: featured.length,
                    separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.md),
                    itemBuilder: (context, i) => _FeaturedCard(story: featured[i]),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Uracyasoma', style: AppFont.fraunces(size: 18, weight: FontWeight.w600)),
                const SizedBox(height: AppSpacing.sm),
                ...inProgress.map((s) => _InProgressRow(story: s)),
              ],
            ),
          ),
          Positioned(
            right: AppSpacing.lg,
            bottom: AppSpacing.xl,
            child: GestureDetector(
              onTap: onCreateStory,
              child: Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(color: AppColors.bone, shape: BoxShape.circle),
                alignment: Alignment.center,
                child: const Icon(Icons.add, color: AppColors.dusk, size: 26),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.duskSurface,
        borderRadius: BorderRadius.circular(AppRadius.input),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, size: 18, color: AppColors.boneMuted),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: TextField(
              style: AppFont.workSans(size: 15),
              decoration: InputDecoration(
                hintText: 'Shakisha inkuru, cyangwa umwanditsi',
                hintStyle: AppFont.workSans(size: 14, color: AppColors.boneMuted),
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: kCategories.map((entry) {
        final width = (MediaQuery.of(context).size.width - AppSpacing.lg * 2 - AppSpacing.sm) / 2;
        return Container(
          width: width,
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            color: AppColors.duskSurface,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: AppColors.line),
          ),
          child: Row(
            children: [
              IconCircle(icon: entry.value, size: 32, iconSize: 15, backgroundColor: AppColors.dusk, color: AppColors.bone),
              const SizedBox(width: AppSpacing.sm),
              Text(entry.key.label, style: AppFont.workSans(size: 14)),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  final Story story;

  const _FeaturedCard({required this.story});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => StoryDetailScreen(story: story)),
      ),
      child: Container(
        width: 140,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(color: story.color, borderRadius: BorderRadius.circular(AppRadius.card)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(story.icon, color: AppColors.bone, size: 22),
            Text(
              story.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppFont.workSans(size: 14, weight: FontWeight.w600, color: AppColors.bone),
            ),
          ],
        ),
      ),
    );
  }
}

class _InProgressRow extends StatelessWidget {
  final Story story;

  const _InProgressRow({required this.story});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => StoryDetailScreen(story: story)),
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.md),
        child: Row(
          children: [
            IconCircle(icon: story.icon, size: 44, iconSize: 18, backgroundColor: story.color),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(story.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppFont.workSans(size: 14)),
                  const SizedBox(height: AppSpacing.xs),
                  AppProgressBar(progress: story.progress ?? 0),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
