import 'dart:convert';
import 'package:firebase_ai/firebase_ai.dart';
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

  /// How many paragraphs we ask the AI to write.
  int get paragraphCount {
    switch (this) {
      case StoryLength.gufi:
        return 4;
      case StoryLength.hagati:
        return 6;
      case StoryLength.rurerure:
        return 9;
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

/// The instructions we give the AI. It is plain text, so you can read and
/// change it. The more precise it is, the better the Kinyarwanda comes out.
String _buildPrompt(String name, String thing, Mood mood, StoryLength length) {
  return 'Andika inkuru y\'abana yo kuryama mu Kinyarwanda cyiza, cyoroshye, '
      'cy\'ababyeyi bavuga buri munsi.\n'
      '- Umwana witwa: $name\n'
      '- Ikintu akunda cyane: $thing\n'
      '- Umwuka w\'inkuru: ${mood.label}\n'
      '- Paragarafu zigomba kuba: ${length.paragraphCount}\n'
      '- Inkuru ibe ituje, ifite umusozo mwiza utuma umwana asinzira.\n'
      '- Koresha amagambo yoroheje, ntukoreshe icyongereza.\n'
      'Subiza gusa muri JSON: "title" (umutwe mugufi) na "paragraphs" '
      '(urutonde rwa paragarafu).';
}

/// Asks Gemini (through Firebase, so no API key is stored in the app) to
/// write the story. Throws an exception if the call fails; the screen that
/// calls this shows the error message to the user.
Future<Story> generateStory({
  required String childName,
  required String favoriteThing,
  required Mood mood,
  required StoryLength length,
}) async {
  final name = childName.trim();
  final thing = favoriteThing.trim();

  // The "schema" tells Gemini exactly what shape of answer we want back.
  final model = FirebaseAI.googleAI().generativeModel(
    model: 'gemini-2.5-flash',
    generationConfig: GenerationConfig(
      responseMimeType: 'application/json',
      responseSchema: Schema.object(
        properties: {
          'title': Schema.string(),
          'paragraphs': Schema.array(items: Schema.string()),
        },
      ),
    ),
  );

  final response = await model
      .generateContent([Content.text(_buildPrompt(name, thing, mood, length))])
      .timeout(const Duration(seconds: 45));

  // Turn the JSON text into a title and a list of paragraphs.
  final data = jsonDecode(response.text ?? '') as Map<String, dynamic>;
  final title = (data['title'] as String).trim();
  final paragraphs = (data['paragraphs'] as List).map((p) => (p as String).trim()).toList();
  if (title.isEmpty || paragraphs.isEmpty) {
    throw const FormatException('Empty story');
  }

  return Story(
    id: 'gen-${DateTime.now().millisecondsSinceEpoch}',
    title: title,
    byline: 'yakozwe na mama',
    category: mood.category,
    color: AppColors.moss,
    icon: Icons.auto_awesome_outlined,
    rating: 5,
    pages: paragraphs.length,
    language: 'Ikinyarwanda',
    durationMin: length.minutes,
    narrator: 'Ijwi rya telefone yawe',
    excerpt: paragraphs.first,
    about: "Iyi ni inkuru ya $name, ikubiyemo $thing, yanditswe na AI.",
    forWhom: 'Iyi nkuru ikwiye abana bato bashaka kwishima mbere yo gusinzira.',
    paragraphs: paragraphs,
  );
}
