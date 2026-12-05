import 'package:flutter/material.dart';
import '../models/story.dart';
import '../theme.dart';
import 'listen_screen.dart';

const _textSizes = [16.0, 18.0, 21.0];
const _highlightColors = [AppColors.ember, AppColors.clay, AppColors.moss, AppColors.bone];

class ReadScreen extends StatefulWidget {
  final Story story;

  const ReadScreen({super.key, required this.story});

  @override
  State<ReadScreen> createState() => _ReadScreenState();
}

class _ReadScreenState extends State<ReadScreen> {
  int _page = 1;
  int _sizeIndex = 1;

  @override
  Widget build(BuildContext context) {
    final story = widget.story;
    final fontSize = _textSizes[_sizeIndex];
    final paragraph = story.paragraphs[(_page - 1).clamp(0, story.paragraphs.length - 1)];
    final dropCap = paragraph.substring(0, 1);
    final restOfParagraph = paragraph.substring(1);

    return Scaffold(
      backgroundColor: AppColors.dusk,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.sm, AppSpacing.lg, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(Icons.arrow_back, color: AppColors.bone),
                  ),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => setState(() => _sizeIndex = (_sizeIndex + 1) % _textSizes.length),
                        child: Text('Aa', style: AppFont.workSans(size: 15, weight: FontWeight.w600, color: AppColors.bone)),
                      ),
                      const SizedBox(width: AppSpacing.lg),
                      GestureDetector(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => ListenScreen(story: story)),
                        ),
                        child: const Icon(Icons.headphones, size: 20, color: AppColors.bone),
                      ),
                      const SizedBox(width: AppSpacing.lg),
                      const Icon(Icons.more_vert, size: 20, color: AppColors.bone),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(story.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppFont.workSans(size: 16, weight: FontWeight.w600, color: AppColors.bone)),
            const SizedBox(height: 2),
            Text('Urup. $_page kuri ${story.paragraphs.length}', style: AppFont.workSans(size: 12, color: AppColors.boneMuted)),
            const SizedBox(height: AppSpacing.md),
            _HighlightToolbar(),
            const SizedBox(height: AppSpacing.lg),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        dropCap,
                        style: AppFont.workSans(size: fontSize * 3, weight: FontWeight.w700, color: AppColors.bone),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          restOfParagraph,
                          style: AppFont.literata(size: fontSize, color: AppColors.bone, height: 1.75),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.lg),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _pagerButton(
                    icon: Icons.chevron_left,
                    filled: false,
                    onTap: () => setState(() => _page = (_page - 1).clamp(1, story.paragraphs.length)),
                  ),
                  Row(
                    children: List.generate(
                      story.paragraphs.length < 5 ? story.paragraphs.length : 5,
                      (i) => Container(
                        width: 6,
                        height: 6,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _page == i + 1 ? AppColors.bone : AppColors.boneMuted,
                        ),
                      ),
                    ),
                  ),
                  _pagerButton(
                    icon: Icons.chevron_right,
                    filled: true,
                    onTap: () => setState(() => _page = (_page + 1).clamp(1, story.paragraphs.length)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _pagerButton({required IconData icon, required bool filled, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: filled ? AppColors.bone : Colors.transparent,
          border: Border.all(color: filled ? AppColors.bone : AppColors.boneMuted),
        ),
        alignment: Alignment.center,
        child: Icon(icon, size: 18, color: filled ? AppColors.dusk : AppColors.bone),
      ),
    );
  }
}

/// A static highlight/selection toolbar — not wired to real text selection
/// yet, just shown above the body text as the design calls for.
class _HighlightToolbar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      decoration: BoxDecoration(color: AppColors.duskSurface, borderRadius: BorderRadius.circular(AppRadius.pill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final color in _highlightColors)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Container(width: 14, height: 14, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
            ),
          Container(width: 1, height: 16, color: AppColors.boneMuted, margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xs)),
          const Icon(Icons.translate, size: 15, color: AppColors.bone),
          const SizedBox(width: AppSpacing.sm),
          const Icon(Icons.copy_outlined, size: 15, color: AppColors.bone),
          const SizedBox(width: AppSpacing.sm),
          const Icon(Icons.ios_share, size: 15, color: AppColors.bone),
        ],
      ),
    );
  }
}
