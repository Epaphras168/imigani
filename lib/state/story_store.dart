import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../data/mock_stories.dart';
import '../models/story.dart';

/// Holds every story the app shows, plus the story currently being generated
/// (the "draft").
///
/// Two sources:
///  - `mockStories`: the built-in library, same for everyone, lives in code.
///  - `_mine`: stories this mother approved, saved in Firestore at
///    users/{uid}/stories so they follow her account to any phone.
///
/// `ChangeNotifier` + `provider`: call `notifyListeners()` whenever something
/// changes and any widget watching this store rebuilds.
class StoryStore extends ChangeNotifier {
  final _db = FirebaseFirestore.instance;
  List<Story> _mine = [];
  Story? _draft;
  StreamSubscription<User?>? _authSub;

  StoryStore() {
    // Fires once at startup and again on every sign in / sign out, so the
    // saved stories always belong to whoever is signed in right now.
    _authSub = FirebaseAuth.instance.authStateChanges().listen(_onAuthChanged);
  }

  @override
  void dispose() {
    _authSub?.cancel();
    super.dispose();
  }

  CollectionReference<Map<String, dynamic>>? get _myCollection {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;
    return _db.collection('users').doc(uid).collection('stories');
  }

  Future<void> _onAuthChanged(User? user) async {
    // Signed out: forget the previous person's stories.
    _mine = [];
    notifyListeners();

    final collection = _myCollection;
    if (collection == null) return;
    try {
      final snapshot = await collection.orderBy('createdAt', descending: true).get();
      _mine = snapshot.docs.map((d) => Story.fromMap(d.id, d.data())).toList();
      notifyListeners();
    } catch (e) {
      debugPrint('Could not load stories: $e');
    }
  }

  /// Only the stories this mother wrote (not the built-in library).
  List<Story> get myStories => List.unmodifiable(_mine);

  List<Story> get stories => List.unmodifiable([..._mine, ...mockStories]);

  List<Story> get inProgress =>
      stories.where((s) => s.progress != null && s.progress! < 1).toList();

  Story? get draft => _draft;

  Story? getStory(String id) {
    for (final story in stories) {
      if (story.id == id) return story;
    }
    if (_draft?.id == id) return _draft;
    return null;
  }

  void setDraft(Story? story) {
    _draft = story;
    notifyListeners();
  }

  /// Shows the story right away, then saves it. Firestore keeps the write
  /// queued if the phone is offline and sends it when internet returns.
  Future<void> approveDraft() async {
    final story = _draft;
    if (story == null) return;
    _mine.insert(0, story);
    _draft = null;
    notifyListeners();

    final collection = _myCollection;
    if (collection == null) return;
    try {
      await collection.doc(story.id).set({
        ...story.toMap(),
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint('Could not save story: $e');
    }
  }
}
