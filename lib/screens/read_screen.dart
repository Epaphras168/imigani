import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/story.dart';
import '../theme.dart';
import '../widgets/app_icon_button.dart';
import 'listen_screen.dart';

const _textSizes = [16.0, 18.0, 21.0];
const _highlightColors = [AppColors.ember, AppColors.danger, AppColors.moss, Color(0xFFE0A526)];

class ReadScreen extends StatefulWidget {
  final Story story;

  const ReadScreen({super.key, required this.story});

  @override
  State<ReadScreen> createState() => _ReadScreenState();
}

class _ReadScreenState extends State<ReadScreen> {
  int _page = 1;
  int _sizeIndex = 1;
  Color? _highlight; // null = no highlight

  /// Puts the current page's text on the clipboard and says whether it worked.
  Future<void> _copyPage(String text) async {
    String message;
    try {
      await Clipboard.setData(ClipboardData(text: text));
      message = 'Byandukuwe.';
    } catch (_) {
      message = 'Ntibyakunze kwandukura.';
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: AppFont.workSans(size: 14)),
        backgroundColor: AppColors.surface,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final story = widget.story;
    final fontSize = _textSizes[_sizeIndex];
    final paragraph = story.paragraphs[(_page - 1).clamp(0, story.paragraphs.length - 1)];
    final dropCap = paragraph.substring(0, 1);
    final restOfParagraph = paragraph.substring(1);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.sm, AppSpacing.xs, AppSpacing.sm, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppIconButton(icon: Icons.arrow_back, onTap: () => Navigator.of(context).pop()),
                  Row(
                    children: [
                      // Aa: cycles the text size small -> medium -> large.
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => setState(() => _sizeIndex = (_sizeIndex + 1) % _textSizes.length),
                        child: SizedBox(
                          width: 44,
                          height: 44,
                          child: Center(
                            child: Text('Aa', style: AppFont.workSans(size: 16, weight: FontWeight.w600, color: AppColors.ink)),
                          ),
                        ),
                      ),
                      AppIconButton(
                        icon: Icons.headphones,
                        size: 22,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => ListenScreen(story: story)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(story.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppFont.workSans(size: 16, weight: FontWeight.w600, color: AppColors.ink)),
            const SizedBox(height: 2),
            Text('Urup. $_page kuri ${story.paragraphs.length}', style: AppFont.workSans(size: 12, color: AppColors.inkMuted)),
            const SizedBox(height: AppSpacing.md),
            _HighlightToolbar(
              selected: _highlight,
              // Tapping the chosen colour again turns the highlight off.
              onPick: (c) => setState(() => _highlight = _highlight == c ? null : c),
              onCopy: () => _copyPage(paragraph),
            ),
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
                        style: AppFont.workSans(size: fontSize * 3, weight: FontWeight.w700, color: AppColors.ink),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          restOfParagraph,
                          style: AppFont.literata(size: fontSize, color: AppColors.ink, height: 1.75).copyWith(
                            backgroundColor: _highlight?.withValues(alpha: 0.28),
                          ),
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
                    enabled: _page > 1,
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
                          color: _page == i + 1 ? AppColors.ink : AppColors.inkMuted,
                        ),
                      ),
                    ),
                  ),
                  _pagerButton(
                    icon: Icons.chevron_right,
                    filled: true,
                    enabled: _page < story.paragraphs.length,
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

  /// Previous / next page button. Dimmed when there is no page that way.
  Widget _pagerButton({required IconData icon, required bool filled, required bool enabled, required VoidCallback onTap}) {
    return Opacity(
      opacity: enabled ? 1 : 0.35,
      child: GestureDetector(
        onTap: enabled ? onTap : null,
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.button),
            color: filled ? AppColors.ember : AppColors.surface,
            border: filled ? null : Border.all(color: AppColors.line),
          ),
          alignment: Alignment.center,
          child: Icon(icon, size: 22, color: filled ? AppColors.onAccent : AppColors.ink),
        ),
      ),
    );
  }
}

/// Pick a highlight colour for the page, or copy the page text.
class _HighlightToolbar extends StatelessWidget {
  final Color? selected;
  final ValueChanged<Color> onPick;
  final VoidCallback onCopy;

  const _HighlightToolbar({required this.selected, required this.onPick, required this.onCopy});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(AppRadius.button)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final color in _highlightColors)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onPick(color),
              child: SizedBox(
                width: 40,
                height: 44,
                child: Center(
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      // A ring around the colour that is currently on.
                      border: Border.all(color: selected == color ? AppColors.ink : Colors.transparent, width: 2),
                    ),
                  ),
                ),
              ),
            ),
          Container(width: 1, height: 18, color: AppColors.line, margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xs)),
          AppIconButton(icon: Icons.copy_outlined, size: 18, onTap: onCopy),
        ],
      ),
    );
  }
}
