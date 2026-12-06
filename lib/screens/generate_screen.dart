import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/generate_story.dart';
import '../state/story_store.dart';
import '../theme.dart';
import '../widgets/app_button.dart';
import '../widgets/app_chip.dart';
import '../widgets/app_input.dart';
import 'approve_screen.dart';

class GenerateScreen extends StatefulWidget {
  const GenerateScreen({super.key});

  @override
  State<GenerateScreen> createState() => _GenerateScreenState();
}

class _GenerateScreenState extends State<GenerateScreen> {
  final _childName = TextEditingController();
  final _favoriteThing = TextEditingController();
  Mood _mood = Mood.ishyushye;
  StoryLength _length = StoryLength.gufi;
  bool _loading = false;
  String? _error;

  bool get _canSubmit =>
      _childName.text.trim().isNotEmpty && _favoriteThing.text.trim().isNotEmpty && !_loading;

  Future<void> _submit() async {
    if (!_canSubmit) return;
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final story = await generateStory(
        childName: _childName.text.trim(),
        favoriteThing: _favoriteThing.text.trim(),
        mood: _mood,
        length: _length,
      );
      if (!mounted) return;
      context.read<StoryStore>().setDraft(story);
      setState(() => _loading = false);
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ApproveScreen()));
    } catch (_) {
      // Any failure (no internet, timeout, bad answer) ends up here.
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Ntibyakunze kwandika inkuru. Reba interineti, hanyuma ongera ugerageze.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
              child: Center(
                child: Text('Inkuru nshya', style: AppFont.fraunces(size: 19, weight: FontWeight.w600)),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.xxl),
                children: [
                  _label("Izina ry'umwana"),
                  AppInput(placeholder: 'urugero: Keza', controller: _childName, onChanged: (_) => setState(() {})),
                  _label('Ikintu akunda cyane'),
                  AppInput(
                    placeholder: 'urugero: inyoni zo mu ishyamba',
                    controller: _favoriteThing,
                    onChanged: (_) => setState(() {}),
                  ),
                  _label("Umwuka w'inkuru"),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: Mood.values
                        .map((m) => AppChip(label: m.label, selected: _mood == m, onTap: () => setState(() => _mood = m)))
                        .toList(),
                  ),
                  _label("Uburebure bw'inkuru"),
                  Row(
                    children: StoryLength.values.map((l) {
                      final selected = _length == l;
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(right: l == StoryLength.values.last ? 0 : AppSpacing.sm),
                          child: GestureDetector(
                            onTap: () => setState(() => _length = l),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: selected ? AppColors.ember : AppColors.surface,
                                borderRadius: BorderRadius.circular(AppRadius.button),
                                border: Border.all(color: selected ? AppColors.ember : AppColors.line),
                              ),
                              child: Text(
                                l.label,
                                style: AppFont.workSans(size: 14, color: selected ? AppColors.onAccent : AppColors.ink),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  if (_error != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: Text(_error!, style: AppFont.workSans(size: 13, color: AppColors.danger)),
                    ),
                  AppButton(
                    title: _loading ? 'Inkuru iri kwandikwa...' : 'Andika inkuru',
                    onPressed: _canSubmit ? _submit : null,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md, bottom: AppSpacing.xs),
      child: Text(text, style: AppFont.workSans(size: 13, color: AppColors.inkMuted)),
    );
  }
}
