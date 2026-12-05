import 'package:flutter/material.dart';
import '../models/story.dart';
import '../theme.dart';

/// The 4 browse categories shown on Home, each with a simple Material icon.
const List<MapEntry<StoryCategory, IconData>> kCategories = [
  MapEntry(StoryCategory.isomo, Icons.menu_book_outlined),
  MapEntry(StoryCategory.igitangaza, Icons.star_outline),
  MapEntry(StoryCategory.urukundo, Icons.favorite_outline),
  MapEntry(StoryCategory.ubutwari, Icons.shield_outlined),
];

/// Local mock data — stands in for a real backend. `StoryStore` is the only
/// place this list is read from, so swapping it for an API call later only
/// means changing `StoryStore`.
const List<Story> mockStories = [
  Story(
    id: '1',
    title: "Umukecuru n'Inkoko",
    byline: 'yakozwe na mama Aline',
    category: StoryCategory.isomo,
    color: AppColors.ember,
    icon: Icons.wb_sunny_outlined,
    rating: 4.8,
    pages: 8,
    language: 'Ikinyarwanda',
    durationMin: 4,
    narrator: 'Ijwi rya nyogokuru',
    excerpt:
        'Umukecuru yari afite inkoko imwe yamukundaga cyane, kandi buri joro bombi bagiraga inkuru zabo bwite...',
    about:
        "Iyi ni inkuru y'umukecuru n'inkoko ye, ikwiye kwigisha abana agaciro ko kwita ku bandi n'ibikoko byacu.",
    forWhom: 'Iyi nkuru ikwiye abana b’imyaka 3 kugeza 6, cyane cyane mbere yo kuryama.',
    paragraphs: [
      'Umukecuru yari afite inkoko imwe yamukundaga cyane, kandi buri joro '
          'bombi bagiraga inkuru zabo bwite. Inkoko yaramwumvaga kandi '
          'ikamwunguka mu bibazo byose yagiraga.',
      'Umunsi umwe, inkoko yarazimiye, maze umukecuru atangira kuyishaka '
          'impande zose z\'umudugudu. Yasanze yihishe munsi y\'igiti, '
          'yoroheje kandi yiteguye kugaruka iwabo.',
    ],
    progress: 0.62,
  ),
  Story(
    id: '2',
    title: "Igisimba cy'Umuganga",
    byline: 'yakozwe na mama Keza',
    category: StoryCategory.igitangaza,
    color: AppColors.moss,
    icon: Icons.nightlight_outlined,
    rating: 4.6,
    pages: 10,
    language: 'Ikinyarwanda',
    durationMin: 5,
    narrator: 'Ijwi rya mama',
    excerpt:
        'Mu ishyamba rya kure, hariho igisimba cyitwaga Umuganga, cyafashaga inyamaswa zose zarwaraga...',
    about: "Inkuru y'igisimba gifasha abandi, igaragaza ubuntu n'ubushobozi bwo gufasha utabizi.",
    forWhom: 'Ikwiye abana bakunda inyamaswa n’ibitangaza byo mu ishyamba.',
    paragraphs: [
      'Mu ishyamba rya kure, hariho igisimba cyitwaga Umuganga, cyari '
          'gifite ubushobozi budasanzwe: kumenya ibimera byose bifasha '
          'abarwayi. Cyafashaga inyamaswa zose zarwaraga, zitarangwaga '
          'n\'ubwoko bwazo.',
      'Uko ibyumweru byagiye bihita, inyamaswa zose zo mu ishyamba zaje '
          'gusaba ubufasha, kandi igisimba ntiyigeze yanga gufasha n\'imwe '
          'muri zo, kuko yibukaga ko ubuntu butagomba kurangira.',
    ],
    progress: 0.3,
  ),
  Story(
    id: '3',
    title: 'Impundu za Nyirarumba',
    byline: 'yakozwe na mama Uwase',
    category: StoryCategory.urukundo,
    color: AppColors.clay,
    icon: Icons.favorite_outline,
    rating: 4.9,
    pages: 12,
    language: 'Ikinyarwanda',
    durationMin: 6,
    narrator: 'Ijwi rya nyogokuru',
    excerpt:
        'Nyirarumba yaririmbaga indirimbo z’urukundo ku bana be buri gitondo mbere yuko bagenda ishuri...',
    about: 'Inkuru igaragaza urukundo rw’umubyeyi n’akamaro k’indirimbo z’urugo.',
    forWhom: 'Ikwiye umuryango wose, cyane cyane igihe cyo kuryamisha abana.',
    paragraphs: [
      'Nyirarumba yaririmbaga indirimbo z’urukundo ku bana be buri gitondo '
          'mbere yuko bagenda ishuri. Amajwi ye yuzuzaga inzu yose '
          'n\'urumuri rw\'urukundo.',
      'Nubwo imirimo myinshi yamutegeraga, Nyirarumba ntiyigeze yibagirwa '
          'iyo ndirimbo, kuko yari azi ko ari yo ishobora guha abana be '
          'imbaraga zo kurangiza umunsi uwo ari wo wose.',
    ],
  ),
  Story(
    id: '4',
    title: 'Urugendo rwa Kalinga',
    byline: 'yakozwe na mama Aline',
    category: StoryCategory.ubutwari,
    color: AppColors.ember,
    icon: Icons.map_outlined,
    rating: 4.7,
    pages: 12,
    language: 'Ikinyarwanda',
    durationMin: 5,
    narrator: 'Ijwi rya nyogokuru',
    excerpt:
        'Kalinga yagiye gusura inzu ya nyirasenge, anyuze mu ishyamba ryera cyane. Inyoni zaramuririmbiye...',
    about: 'Urugendo rwa Kalinga rwigisha abana gufata ibyemezo byiza no kwizera amagambo ya ba nyina.',
    forWhom: 'Ikwiye abana bakuze bakeya, bashaka inkuru z’ubutwari n’ubushishozi.',
    paragraphs: [
      'Kalinga yagiye gusura inzu ya nyirasenge, anyuze mu ishyamba ryera '
          'cyane. Inyoni zaramuririmbiye, ariko we ntiyari atinya — mama we '
          'yamubwiye ko ishyamba ribara abantu beza.',
      'Igihe yageraga aho inzira ebyiri zihuriraga, yibukije ijambo rya '
          'mama we: "Hitamo inzira ifite urumuri." Kandi ni ko byagenze — '
          'inzira y\'iburyo yari yuzuyemo imbuto zera.',
    ],
    progress: 0.18,
  ),
  Story(
    id: '5',
    title: 'Inzozi za Keza',
    byline: 'yakozwe na mama Keza',
    category: StoryCategory.igitangaza,
    color: AppColors.moss,
    icon: Icons.cloud_outlined,
    rating: 4.5,
    pages: 9,
    language: 'Ikinyarwanda',
    durationMin: 4,
    narrator: 'Ijwi rya mama',
    excerpt: 'Buri joro, Keza yinjiraga mu nzozi zuzuye amabara n’inyoni zivuga...',
    about: 'Inkuru yo kwishimira inzozi nziza n’ubwiza bwo gusinzira amahoro.',
    forWhom: 'Ikwiye abana bafite ubwoba bwo kuryama bonyine.',
    paragraphs: [
      'Buri joro, Keza yinjiraga mu nzozi zuzuye amabara n’inyoni zivuga, '
          'aho byose byari bishimye kandi birangwa n\'umutekano.',
      'Mu nzozi ze, Keza yamenyeye ko nta kintu na kimwe gishobora kumukoza '
          'ubwoba, kuko inzozi nziza zaramuherekezaga kugeza bucya.',
    ],
  ),
  Story(
    id: '6',
    title: "Inzira y'Umucyo",
    byline: 'yakozwe na mama Uwase',
    category: StoryCategory.ubutwari,
    color: AppColors.clay,
    icon: Icons.wb_twighlight,
    rating: 4.4,
    pages: 11,
    language: 'Ikinyarwanda',
    durationMin: 5,
    narrator: 'Ijwi rya nyogokuru',
    excerpt: 'Igihe cyose habaga umwijima, Dusabe yashakaga inzira ifite urumuri...',
    about: 'Inkuru igaragaza ko ubwoba budatsinda igihe hari icyizere n’urumuri.',
    forWhom: 'Ikwiye abana bagira ubwoba bw’umwijima.',
    paragraphs: [
      'Igihe cyose habaga umwijima, Dusabe yashakaga inzira ifite urumuri, '
          'kuko yari azi ko urumuri ruza runaka igihe kigeze.',
      'Amaherezo, Dusabe yasanze ko urumuri atari ko kuva hanze gusa, ahubwo '
          'rwinjiraga mu mutima we buri gihe yiringiraga.',
    ],
  ),
];
