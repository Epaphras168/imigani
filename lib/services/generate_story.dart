import 'package:flutter/material.dart';
import '../models/story.dart';
import '../theme.dart';

enum Mood { ishyushye, isomo, igitangaza, agahindaGaciyeBugufi }

extension MoodLabel on Mood {
  String get label {
    switch (this) {
      case Mood.ishyushye:
        return 'Ishyushye';
      case Mood.isomo:
        return 'Isomo';
      case Mood.igitangaza:
        return 'Igitangaza';
      case Mood.agahindaGaciyeBugufi:
        return 'Agahinda gaciye bugufi';
    }
  }

  StoryCategory get category {
    switch (this) {
      case Mood.ishyushye:
        return StoryCategory.urukundo;
      case Mood.isomo:
        return StoryCategory.isomo;
      case Mood.igitangaza:
        return StoryCategory.igitangaza;
      case Mood.agahindaGaciyeBugufi:
        return StoryCategory.ubutwari;
    }
  }
}

enum StoryLength { gufi, hagati, rurerure }

extension StoryLengthLabel on StoryLength {
  String get label {
    switch (this) {
      case StoryLength.gufi:
        return 'Gufi';
      case StoryLength.hagati:
        return 'Hagati';
      case StoryLength.rurerure:
        return 'Rurerure';
    }
  }

  int get pages {
    switch (this) {
      case StoryLength.gufi:
        return 6;
      case StoryLength.hagati:
        return 10;
      case StoryLength.rurerure:
        return 16;
    }
  }

  int get minutes {
    switch (this) {
      case StoryLength.gufi:
        return 3;
      case StoryLength.hagati:
        return 5;
      case StoryLength.rurerure:
        return 9;
    }
  }
}

/// Stands in for a real story-generation API call. Swap the body of this
/// function for an `http` request later — every screen that calls it only
/// depends on this signature, not on how the story is actually produced.
Future<Story> generateStory({
  required String childName,
  required String favoriteThing,
  required Mood mood,
  required StoryLength length,
}) async {
  await Future.delayed(const Duration(milliseconds: 900));

  final name = childName.trim().isEmpty ? 'Keza' : childName.trim();
  final thing = favoriteThing.trim().isEmpty ? 'inyoni zo mu ishyamba' : favoriteThing.trim();

  final paragraphs = <String>[
    '$name yari akunda cyane $thing, kandi buri joro yasabaga mama we '
        'kumubwira inkuru nshya. Uyu munsi, inkuru yari iy\'ubutwari '
        'n\'ubushishozi.',
    'Mu rugendo rwe, $name yahuye n\'ibibazo bike, ariko buri gihe yibukaga '
        'amagambo ya mama we: "Jya ukurikira umutima wawe, kandi ube '
        'umunyabwenge."',
    if (length != StoryLength.gufi)
      '$name yakomeje urugendo rwe, asanga inshuti nshya zimufasha. Bose '
          'hamwe, barashoboye gukemura ikibazo bari bahuye na cyo, binyuze mu '
          'bufatanye n\'urukundo.',
    if (length == StoryLength.rurerure)
      'Igihe yasubiraga murugo, $name yumvaga ashimye cyane, kandi yari azi '
          'ko buri rugendo rushya rumuha ubumenyi bushya.',
  ];

  return Story(
    id: 'gen-${DateTime.now().millisecondsSinceEpoch}',
    title: 'Urugendo rwa $name',
    byline: 'yakozwe na mama',
    category: mood.category,
    color: AppColors.moss,
    icon: Icons.auto_awesome_outlined,
    rating: 5,
    pages: length.pages,
    language: 'Ikinyarwanda',
    durationMin: length.minutes,
    narrator: 'Ijwi rya nyogokuru',
    excerpt: '$name yari akunda $thing cyane, kandi buri joro yabonaga igitangaza gishya...',
    about:
        "Iyi ni inkuru ya $name, ikubiyemo $thing n'ubutwari bwinshi, yanditswe ku bwenge bw'umwana.",
    forWhom: 'Iyi nkuru ikwiye abana bato bashaka kwishima mbere yo gusinzira.',
    paragraphs: paragraphs,
  );
}
