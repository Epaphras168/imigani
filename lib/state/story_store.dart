import 'package:flutter/foundation.dart';
import '../data/mock_stories.dart';
import '../models/story.dart';

/// Holds every story the app knows about, plus whatever story is currently
/// being generated (the "draft"). This is local, in-memory state only —
/// when a backend exists, this class is the only place that needs to change
/// (e.g. load `stories` from an API, POST on `approveDraft`).
///
/// `ChangeNotifier` + `provider` is the standard, simple way Flutter apps
/// share state across screens: call `notifyListeners()` whenever something
/// changes, and any widget wrapped in a `Consumer<StoryStore>` rebuilds.
class StoryStore extends ChangeNotifier {
  final List<Story> _stories = List.of(mockStories);
  Story? _draft;

  List<Story> get stories => List.unmodifiable(_stories);

  List<Story> get inProgress =>
      _stories.where((s) => s.progress != null && s.progress! < 1).toList();

  Story? get draft => _draft;

  Story? getStory(String id) {
    for (final story in _stories) {
      if (story.id == id) return story;
    }
    if (_draft?.id == id) return _draft;
    return null;
  }

  void setDraft(Story? story) {
    _draft = story;
    notifyListeners();
  }

  void approveDraft() {
    if (_draft == null) return;
    _stories.insert(0, _draft!);
    _draft = null;
    notifyListeners();
  }
}
