import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/mock_stories.dart';
import '../models/story.dart';
import '../state/story_store.dart';
import '../theme.dart';
import '../widgets/icon_circle.dart';
import '../widgets/progress_bar.dart';
import '../widgets/story_badge.dart';
import 'story_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onCreateStory;
  final VoidCallback onOpenProfile;

  const HomeScreen({super.key, required this.onCreateStory, required this.onOpenProfile});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';
  StoryCategory? _category; // null means "all categories"

  /// Stories that match the search text and the chosen category.
  List<Story> _matching(List<Story> all) {
    final q = _query.trim().toLowerCase();
    return all.where((s) {
      final categoryOk = _category == null || s.category == _category;
      final textOk = q.isEmpty || s.title.toLowerCase().contains(q) || s.byline.toLowerCase().contains(q);
      return categoryOk && textOk;
    }).toList();
  }

  /// Adds the page's left/right margin to one section.
  Widget _pad(Widget child) => Padding(padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg), child: child);

  @override
  Widget build(BuildContext context) {
    // context.watch rebuilds this widget whenever StoryStore calls
    // notifyListeners() — e.g. right after a new story is approved.
    final store = context.watch<StoryStore>();
    final filtering = _query.trim().isNotEmpty || _category != null;
    final shelf = _matching(store.stories);
    final featured = filtering ? shelf : shelf.take(5).toList();
    final inProgress = store.inProgress;

    return Scaffold(
      backgroundColor: AppColors.dusk,
      body: Stack(
        children: [
          SafeArea(
            child: ListView(
              // No side padding on the page itself: each section pads itself,
              // so the story shelf can scroll all the way to the screen edge.
              padding: const EdgeInsets.fromLTRB(0, AppSpacing.md, 0, AppSpacing.xxl * 2),
              children: [
                _pad(
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Imigani', style: AppFont.fraunces(size: 24, weight: FontWeight.w600)),
                      GestureDetector(
                        onTap: widget.onOpenProfile,
                        child: const IconCircle(
                          icon: Icons.person_outline,
                          size: 36,
                          iconSize: 18,
                          backgroundColor: AppColors.duskSurface,
                          color: AppColors.bone,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                _pad(_SearchBar(onChanged: (text) => setState(() => _query = text))),
                const SizedBox(height: AppSpacing.lg),
                _pad(
                  _CategoryRow(
                    selected: _category,
                    // Tapping the chosen category again clears the filter.
                    onSelect: (c) => setState(() => _category = _category == c ? null : c),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                _pad(
                  Text(
                    filtering ? 'Ibyabonetse' : 'Ibizwi cyane',
                    style: AppFont.fraunces(size: 18, weight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                if (featured.isEmpty)
                  _pad(
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                      child: Text('Nta nkuru ibonetse.', style: AppFont.workSans(size: 14, color: AppColors.boneMuted)),
                    ),
                  )
                else
                  SizedBox(
                    height: 120,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                      scrollDirection: Axis.horizontal,
                      itemCount: featured.length,
                      separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.md),
                      itemBuilder: (context, i) => _FeaturedCard(story: featured[i]),
                    ),
                  ),
                if (inProgress.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.lg),
                  _pad(Text('Uracyasoma', style: AppFont.fraunces(size: 18, weight: FontWeight.w600))),
                  const SizedBox(height: AppSpacing.sm),
                  ...inProgress.map((s) => _pad(_InProgressRow(story: s))),
                ],
              ],
            ),
          ),
          Positioned(
            right: AppSpacing.lg,
            bottom: AppSpacing.xl,
            child: GestureDetector(
              onTap: widget.onCreateStory,
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(color: AppColors.ember, borderRadius: BorderRadius.circular(AppRadius.card)),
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
  final ValueChanged<String> onChanged;

  const _SearchBar({required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.duskSurface,
        borderRadius: BorderRadius.circular(AppRadius.input),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, size: 18, color: AppColors.boneMuted),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: TextField(
              onChanged: onChanged,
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

/// Icon + label per category. Tapping one filters the shelf; the chosen one
/// is lit in ember, the rest are quiet.
class _CategoryRow extends StatelessWidget {
  final StoryCategory? selected;
  final ValueChanged<StoryCategory> onSelect;

  const _CategoryRow({required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: kCategories.map((entry) {
        final isSelected = selected == entry.key;
        final color = isSelected ? AppColors.ember : AppColors.boneMuted;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => onSelect(entry.key),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Column(
              children: [
                Icon(entry.value, size: 24, color: color),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  entry.key.label,
                  style: AppFont.workSans(size: 13, weight: isSelected ? FontWeight.w600 : FontWeight.w500, color: color),
                ),
              ],
            ),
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
        decoration: BoxDecoration(color: AppColors.tint(story.color), borderRadius: BorderRadius.circular(AppRadius.card)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(story.icon, color: AppColors.onTint(story.color), size: 22),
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
            StoryBadge(color: story.color, icon: story.icon),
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
