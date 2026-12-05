import 'package:flutter/material.dart';
import '../data/icon_names.dart';

enum StoryCategory { isomo, igitangaza, urukundo, ubutwari }

extension StoryCategoryLabel on StoryCategory {
  String get label {
    switch (this) {
      case StoryCategory.isomo:
        return 'Isomo';
      case StoryCategory.igitangaza:
        return 'Igitangaza';
      case StoryCategory.urukundo:
        return 'Urukundo';
      case StoryCategory.ubutwari:
        return 'Ubutwari';
    }
  }
}

/// A single story. This is the one shape both the mock data and the (future)
/// real API need to agree on.
class Story {
  final String id;
  final String title;
  final String byline;
  final StoryCategory category;
  final Color color;
  final IconData icon;
  final double rating;
  final int pages;
  final String language;
  final int durationMin;
  final String narrator;
  final String excerpt;
  final String about;
  final String forWhom;

  /// The story's actual body text, one entry per paragraph. `ReadScreen`
  /// paginates over this instead of faking pages from title/excerpt/about.
  final List<String> paragraphs;

  /// 0.0–1.0. Null means the reader hasn't started this story yet.
  final double? progress;

  const Story({
    required this.id,
    required this.title,
    required this.byline,
    required this.category,
    required this.color,
    required this.icon,
    required this.rating,
    required this.pages,
    required this.language,
    required this.durationMin,
    required this.narrator,
    required this.excerpt,
    required this.about,
    required this.forWhom,
    required this.paragraphs,
    this.progress,
  });

  /// The shape saved in Firestore: only plain values (strings, numbers,
  /// lists). The color becomes an int and the icon becomes a name.
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'byline': byline,
      'category': category.name,
      'color': color.toARGB32(),
      'icon': iconToName(icon),
      'rating': rating,
      'pages': pages,
      'language': language,
      'durationMin': durationMin,
      'narrator': narrator,
      'excerpt': excerpt,
      'about': about,
      'forWhom': forWhom,
      'paragraphs': paragraphs,
      'progress': progress,
    };
  }

  /// The reverse of [toMap]. [id] is the Firestore document id.
  factory Story.fromMap(String id, Map<String, dynamic> map) {
    return Story(
      id: id,
      title: map['title'] as String,
      byline: map['byline'] as String,
      category: StoryCategory.values.byName(map['category'] as String),
      color: Color(map['color'] as int),
      icon: iconFromName(map['icon'] as String?),
      rating: (map['rating'] as num).toDouble(),
      pages: map['pages'] as int,
      language: map['language'] as String,
      durationMin: map['durationMin'] as int,
      narrator: map['narrator'] as String,
      excerpt: map['excerpt'] as String,
      about: map['about'] as String,
      forWhom: map['forWhom'] as String,
      paragraphs: List<String>.from(map['paragraphs'] as List),
      progress: (map['progress'] as num?)?.toDouble(),
    );
  }

  Story copyWith({double? progress}) {
    return Story(
      id: id,
      title: title,
      byline: byline,
      category: category,
      color: color,
      icon: icon,
      rating: rating,
      pages: pages,
      language: language,
      durationMin: durationMin,
      narrator: narrator,
      excerpt: excerpt,
      about: about,
      forWhom: forWhom,
      paragraphs: paragraphs,
      progress: progress ?? this.progress,
    );
  }
}
