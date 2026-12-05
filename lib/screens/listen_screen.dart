import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../models/story.dart';
import '../theme.dart';
import '../widgets/app_icon_button.dart';
import '../widgets/story_badge.dart';

const _speeds = ['1x', '1.25x', '1.5x'];
// flutter_tts speech rates: 0.5 is normal speaking speed on a phone.
const _speechRates = [0.5, 0.625, 0.75];
const _barCount = 36;

class ListenScreen extends StatefulWidget {
  final Story story;

  const ListenScreen({super.key, required this.story});

  @override
  State<ListenScreen> createState() => _ListenScreenState();
}

/// Reads the story aloud with the phone's own text-to-speech voice.
class _ListenScreenState extends State<ListenScreen> {
  final FlutterTts _tts = FlutterTts();
  bool _isPlaying = false;
  int _offset = 0; // how many characters of the story have been spoken
  int _startAt = 0; // where in the text the current speech began
  int _speedIndex = 0;
  bool _voiceMissing = false; // true when the phone has no Kinyarwanda voice

  // The whole story as one piece of text, paragraphs separated by a blank line.
  late final String _text = widget.story.paragraphs.join('\n\n');

  int get _totalSeconds => widget.story.durationMin * 60;

  @override
  void initState() {
    super.initState();
    _setupVoice();
  }

  Future<void> _setupVoice() async {
    // Use a Kinyarwanda voice if the phone has one.
    var found = false;
    try {
      for (final language in ['rw-RW', 'rw']) {
        final available = await _tts.isLanguageAvailable(language);
        if (available == true || available == 1) {
          await _tts.setLanguage(language);
          found = true;
          break;
        }
      }
    } catch (_) {
      found = false;
    }

    // Called while speaking: [end] is how far into the spoken text we are.
    _tts.setProgressHandler((text, start, end, word) {
      if (!mounted) return;
      setState(() => _offset = _startAt + end);
    });
    _tts.setCompletionHandler(() {
      if (!mounted) return;
      setState(() {
        _isPlaying = false;
        _offset = _text.length;
      });
    });
    _tts.setErrorHandler((message) {
      if (!mounted) return;
      setState(() => _isPlaying = false);
    });

    if (!mounted) return;
    setState(() => _voiceMissing = !found);
  }

  /// Starts speaking from character [from] to the end of the story.
  Future<void> _speakFrom(int from) async {
    _startAt = from.clamp(0, _text.length);
    _offset = _startAt;
    await _tts.setSpeechRate(_speechRates[_speedIndex]);
    if (!mounted) return;
    setState(() => _isPlaying = true);
    await _tts.speak(_text.substring(_startAt));
  }

  Future<void> _togglePlay() async {
    if (_isPlaying) {
      // Pause = stop now and remember where we were.
      await _tts.stop();
      if (!mounted) return;
      setState(() => _isPlaying = false);
    } else {
      // Pressing play on a finished story starts it again.
      await _speakFrom(_offset >= _text.length ? 0 : _offset);
    }
  }

  /// Jump forward or back by about [seconds] of speech.
  Future<void> _seek(int seconds) async {
    final charsPerSecond = _text.length / _totalSeconds;
    final target = (_offset + seconds * charsPerSecond).round().clamp(0, _text.length);
    if (_isPlaying) {
      await _tts.stop();
      await _speakFrom(target);
    } else {
      setState(() => _offset = target);
    }
  }

  Future<void> _nextSpeed() async {
    setState(() => _speedIndex = (_speedIndex + 1) % _speeds.length);
    // A new speed only applies to new speech, so restart from where we are.
    if (_isPlaying) {
      await _tts.stop();
      await _speakFrom(_offset);
    }
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  String _formatTime(int totalSeconds) {
    final m = totalSeconds ~/ 60;
    final s = totalSeconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final story = widget.story;
    final progress = _text.isEmpty ? 0.0 : (_offset / _text.length).clamp(0.0, 1.0);
    final elapsedSeconds = (progress * _totalSeconds).round();
    final activeBars = (progress * _barCount).round();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.sm, AppSpacing.xs, AppSpacing.lg, 0),
              child: Row(
                children: [
                  AppIconButton(icon: Icons.arrow_back, onTap: () => Navigator.of(context).pop()),
                  const Spacer(),
                  Text('Biravugwa', style: AppFont.workSans(size: 14, weight: FontWeight.w600, color: AppColors.ink)),
                  const Spacer(),
                  const SizedBox(width: 44),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    StoryBadge(color: story.color, icon: story.icon, size: 180, radius: AppRadius.card),
                    const SizedBox(height: AppSpacing.lg),
                    Text(story.title, textAlign: TextAlign.center, maxLines: 2, style: AppFont.fraunces(size: 22, weight: FontWeight.w600)),
                    const SizedBox(height: AppSpacing.xs),
                    Text('Ijwi rya telefone yawe', style: AppFont.workSans(size: 13, color: AppColors.inkMuted)),
                    const SizedBox(height: AppSpacing.xl),
                    SizedBox(
                      height: 36,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: List.generate(_barCount, (i) {
                          final height = 8.0 + ((i * 37) % 28);
                          return Container(
                            width: 3,
                            height: height,
                            margin: const EdgeInsets.symmetric(horizontal: 1.5),
                            decoration: BoxDecoration(
                              color: i < activeBars ? AppColors.onTint(story.color) : AppColors.line,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(_formatTime(elapsedSeconds), style: AppFont.workSans(size: 12, color: AppColors.inkMuted)),
                        Text(_formatTime(_totalSeconds), style: AppFont.workSans(size: 12, color: AppColors.inkMuted)),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppIconButton(icon: Icons.replay_10, onTap: () => _seek(-10)),
                        const SizedBox(width: AppSpacing.md),
                        GestureDetector(
                          onTap: _togglePlay,
                          child: Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(color: AppColors.ember, borderRadius: BorderRadius.circular(AppRadius.card)),
                            alignment: Alignment.center,
                            child: Icon(_isPlaying ? Icons.pause : Icons.play_arrow, size: 30, color: AppColors.onAccent),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        AppIconButton(icon: Icons.forward_10, onTap: () => _seek(10)),
                        const SizedBox(width: AppSpacing.md),
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: _nextSpeed,
                          child: Container(
                            width: 52,
                            height: 36,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              border: Border.all(color: AppColors.line),
                              borderRadius: BorderRadius.circular(AppRadius.button),
                            ),
                            child: Text(_speeds[_speedIndex], style: AppFont.workSans(size: 13, weight: FontWeight.w600, color: AppColors.ink)),
                          ),
                        ),
                      ],
                    ),
                    if (_voiceMissing) ...[
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        "Telefone yawe nta jwi ry'Ikinyarwanda ifite. Hazakoreshwa ijwi risanzwe.",
                        textAlign: TextAlign.center,
                        style: AppFont.workSans(size: 12, color: AppColors.inkMuted),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
