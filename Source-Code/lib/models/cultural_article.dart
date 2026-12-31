import 'package:material_ui/material_ui.dart';

/// Represents a single Article (29–30) under Cultural and Educational Rights.
class CulturalArticle {
  const CulturalArticle({
    required this.articleNumber,
    required this.shortLabel,
    required this.title,
    required this.simpleExplanation,
    required this.howToProtectTitle,
    required this.howToProtectPoints,
    required this.simpleExample,
    required this.keyTakeaway,
    required this.icon,
  });

  final String articleNumber;
  final String shortLabel;
  final String title;
  final String simpleExplanation;
  final String howToProtectTitle;
  final List<String> howToProtectPoints;
  final String simpleExample;
  final String keyTakeaway;
  final IconData icon;
}

const List<CulturalArticle> culturalArticles = [
  CulturalArticle(
    articleNumber: 'Article 29',
    shortLabel: '29',
    title: 'Protecting Language, Script & Culture',
    simpleExplanation:
        'Any group of citizens in India with its own distinct language, script, or culture has the right to preserve it. Also, no citizen can be denied admission to a government-funded school or college based on religion, race, caste, or language.',
    howToProtectTitle: 'How Citizens Can Protect Language & Culture',
    howToProtectPoints: [
      'Speak, read, and teach your mother tongue to younger generations.',
      'Celebrate traditional festivals, music, dance, and crafts peacefully.',
      'Record local stories, songs, and books so rare scripts and traditions live on.',
    ],
    simpleExample:
        'A community that speaks a regional or tribal language can organize cultural festivals, publish books in its script, and send its youth to any government college without being denied admission because of their language.',
    keyTakeaway: 'Every language and culture is a valued part of India’s identity.',
    icon: Icons.translate_rounded,
  ),
  CulturalArticle(
    articleNumber: 'Article 30',
    shortLabel: '30',
    title: 'Right to Run Educational Institutions',
    simpleExplanation:
        'Religious and linguistic minorities have the right to establish and manage their own schools and colleges. The government must not discriminate against these institutions when providing financial aid.',
    howToProtectTitle: 'How Citizens Can Support Heritage Education',
    howToProtectPoints: [
      'Create or support schools, libraries, and study circles that teach both modern subjects and local heritage.',
      'Encourage scholarships and community programs that help minority students thrive.',
      'Manage educational institutions fairly while keeping high learning standards.',
    ],
    simpleExample:
        'A Tamil-speaking community living in Delhi can open and run a school where students study science and maths while also learning Tamil language and literature.',
    keyTakeaway:
        'Education is one of the strongest ways to keep heritage alive.',
    icon: Icons.school_rounded,
  ),
];
