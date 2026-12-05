import 'dart:async';
import 'package:flutter/material.dart';
import '../models/story.dart';
import '../theme.dart';
import '../widgets/app_icon_button.dart';
import '../widgets/story_badge.dart';

const _speeds = ['1x', '1.25x', '1.5x'];
const _speedFactors = [1.0, 1.25, 1.5];
const _barCount = 36;

class ListenScreen extends StatefulWidget {
  final Story story;

  const ListenScreen({super.key, required this.story});

  @override
  State<ListenScreen> createState() => _ListenScreenState();
}

class _ListenScreenState extends State<ListenScreen> {
  bool _isPlaying = false;
  double _elapsed = 0; // seconds played so far
  int _speedIndex = 0;
  Timer? _timer;

  int get _totalSeconds => widget.story.durationMin * 60;

  void _togglePlay() {
    // Pressing play on a finished story starts it again.
    if (!_isPlaying && _elapsed >= _totalSeconds) _elapsed = 0;
    setState(() => _isPlaying = !_isPlaying);
    _timer?.cancel();
    if (_isPlaying) {
      // One tick per second; faster speeds move the position further per tick.
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() {
          _elapsed += _speedFactors[_speedIndex];
          if (_elapsed >= _totalSeconds) {
            _elapsed = _totalSeconds.toDouble();
            _timer?.cancel();
            _isPlaying = false;
          }
        });
      });
    }
  }

  /// Jump forward or back, staying between the start and the end.
  void _seek(int seconds) {
    setState(() => _elapsed = (_elapsed + seconds).clamp(0, _totalSeconds).toDouble());
  }

  @override
  void dispose() {
    _timer?.cancel();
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
    final progress = _totalSeconds > 0 ? _elapsed / _totalSeconds : 0.0;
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
                    Text(story.narrator, style: AppFont.workSans(size: 13, color: AppColors.inkMuted)),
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
                        Text(_formatTime(_elapsed.floor()), style: AppFont.workSans(size: 12, color: AppColors.inkMuted)),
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
                          onTap: () {
                            setState(() => _speedIndex = (_speedIndex + 1) % _speeds.length);
                          },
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
