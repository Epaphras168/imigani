import 'package:flutter/material.dart';
import '../models/story.dart';
import '../theme.dart';
import '../widgets/app_button.dart';
import 'listen_screen.dart';
import 'read_screen.dart';

class StoryDetailScreen extends StatefulWidget {
  final Story story;

  const StoryDetailScreen({super.key, required this.story});

  @override
  State<StoryDetailScreen> createState() => _StoryDetailScreenState();
}

class _StoryDetailScreenState extends State<StoryDetailScreen> {
  bool _bookmarked = false;

  @override
  Widget build(BuildContext context) {
    final story = widget.story;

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
                    child: const Icon(Icons.arrow_back, color: AppColors.bone),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _bookmarked = !_bookmarked),
                    child: Icon(
                      _bookmarked ? Icons.bookmark : Icons.bookmark_border,
                      color: _bookmarked ? AppColors.clay : AppColors.bone,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                children: [
                  // Text-forward header: a small colored badge beside the title,
                  // not a giant block. The full colored block is saved for the
                  // home shelf and the Listen screen's cover art.
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: story.color,
                          borderRadius: BorderRadius.circular(AppRadius.button),
                        ),
                        child: Icon(story.icon, size: 26, color: AppColors.bone),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(story.title, style: AppFont.fraunces(size: 26, weight: FontWeight.w600)),
                            const SizedBox(height: 4),
                            Text(story.byline, style: AppFont.workSans(size: 14, color: AppColors.boneMuted)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    children: [
                      _stat(Icons.star_border, story.rating.toStringAsFixed(1)),
                      _divider(),
                      _stat(Icons.menu_book_outlined, '${story.paragraphs.length}'),
                      _divider(),
                      _stat(Icons.public, story.language),
                      _divider(),
                      _stat(Icons.schedule, '${story.durationMin} min'),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          title: 'Soma igitabu',
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => ReadScreen(story: story)),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: AppButton(
                          title: 'Umva igitabu',
                          variant: AppButtonVariant.secondary,
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => ListenScreen(story: story)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  _section('Iyo ariyo', story.about),
                  _section('Iyo ikwiye', story.forWhom),
                  const SizedBox(height: AppSpacing.xl),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(IconData icon, String value) {
    return Row(
      children: [
        Icon(icon, size: 15, color: AppColors.boneMuted),
        const SizedBox(width: AppSpacing.xs),
        Text(value, style: AppFont.workSans(size: 13)),
      ],
    );
  }

  Widget _divider() {
    return Container(
      width: 1,
      height: 14,
      color: AppColors.line,
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
    );
  }

  Widget _section(String title, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppFont.fraunces(size: 17, weight: FontWeight.w600)),
          const SizedBox(height: AppSpacing.xs),
          Text(body, style: AppFont.literata(size: 15, height: 1.5)),
        ],
      ),
    );
  }
}
