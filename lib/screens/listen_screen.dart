import 'dart:async';
import 'package:flutter/material.dart';
import '../models/story.dart';
import '../theme.dart';

const _speeds = ['1x', '1.25x', '1.5x'];
const _barCount = 36;

class ListenScreen extends StatefulWidget {
  final Story story;

  const ListenScreen({super.key, required this.story});

  @override
  State<ListenScreen> createState() => _ListenScreenState();
}

class _ListenScreenState extends State<ListenScreen> {
  bool _isPlaying = false;
  int _elapsedSeconds = 0;
  int _speedIndex = 0;
  Timer? _timer;

  int get _totalSeconds => widget.story.durationMin * 60;

  void _togglePlay() {
    setState(() => _isPlaying = !_isPlaying);
    if (_isPlaying) {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() {
          if (_elapsedSeconds < _totalSeconds) {
            _elapsedSeconds++;
          } else {
            _timer?.cancel();
            _isPlaying = false;
          }
        });
      });
    } else {
      _timer?.cancel();
    }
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
    final progress = _totalSeconds > 0 ? _elapsedSeconds / _totalSeconds : 0.0;
    final activeBars = (progress * _barCount).round();

    return Scaffold(
      backgroundColor: AppColors.dusk,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(Icons.arrow_back, color: AppColors.bone),
                  ),
                  Text('Biravugwa', style: AppFont.workSans(size: 14, weight: FontWeight.w600, color: AppColors.bone)),
                  const Icon(Icons.more_vert, size: 20, color: AppColors.bone),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 180,
                      height: 180,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: story.color, borderRadius: BorderRadius.circular(AppRadius.card)),
                      child: Icon(story.icon, size: 48, color: AppColors.bone),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(story.title, textAlign: TextAlign.center, maxLines: 2, style: AppFont.fraunces(size: 22, weight: FontWeight.w600)),
                    const SizedBox(height: AppSpacing.xs),
                    Text(story.narrator, style: AppFont.workSans(size: 13, color: AppColors.boneMuted)),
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
                              color: i < activeBars ? story.color : AppColors.duskSurface,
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
                        Text(_formatTime(_elapsedSeconds), style: AppFont.workSans(size: 12, color: AppColors.boneMuted)),
                        Text(_formatTime(_totalSeconds), style: AppFont.workSans(size: 12, color: AppColors.boneMuted)),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.shuffle, size: 18, color: AppColors.boneMuted),
                        const SizedBox(width: AppSpacing.lg),
                        const Icon(Icons.skip_previous, size: 22, color: AppColors.bone),
                        const SizedBox(width: AppSpacing.lg),
                        GestureDetector(
                          onTap: _togglePlay,
                          child: Container(
                            width: 56,
                            height: 56,
                            decoration: const BoxDecoration(color: AppColors.bone, shape: BoxShape.circle),
                            alignment: Alignment.center,
                            child: Icon(_isPlaying ? Icons.pause : Icons.play_arrow, size: 22, color: AppColors.dusk),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.lg),
                        const Icon(Icons.skip_next, size: 22, color: AppColors.bone),
                        const SizedBox(width: AppSpacing.lg),
                        GestureDetector(
                          onTap: () => setState(() => _speedIndex = (_speedIndex + 1) % _speeds.length),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(AppRadius.pill),
                              border: Border.all(color: AppColors.boneMuted),
                            ),
                            child: Text(_speeds[_speedIndex], style: AppFont.workSans(size: 12, color: AppColors.bone)),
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
