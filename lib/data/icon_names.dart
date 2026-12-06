import 'package:flutter/material.dart';

/// Firestore can't store an [IconData], so a story saves its icon as a short
/// name and we look the real icon up here. Every icon a story can use must be
/// listed. Unknown names fall back to a book.
const Map<String, IconData> kIconsByName = {
  'auto_awesome': Icons.auto_awesome_outlined,
  'cloud': Icons.cloud_outlined,
  'favorite': Icons.favorite_outline,
  'map': Icons.map_outlined,
  'menu_book': Icons.menu_book_outlined,
  'nightlight': Icons.nightlight_outlined,
  'shield': Icons.shield_outlined,
  'star': Icons.star_outline,
  'sunny': Icons.wb_sunny_outlined,
  'twilight': Icons.wb_twighlight,
};

/// Icon -> name, for saving. Compares by icon code point.
String iconToName(IconData icon) {
  for (final entry in kIconsByName.entries) {
    if (entry.value.codePoint == icon.codePoint) return entry.key;
  }
  return 'menu_book';
}

IconData iconFromName(String? name) => kIconsByName[name] ?? Icons.menu_book_outlined;
