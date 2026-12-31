import 'package:material_ui/material_ui.dart';

/// Data model representing one of the six Fundamental Rights.
class FundamentalRight {
  const FundamentalRight({
    required this.id,
    required this.title,
    required this.articles,
    required this.shortDescription,
    required this.keyThought,
    required this.dailyLifeExamples,
    required this.icon,
  });

  final int id;
  final String title;
  final String articles;
  final String shortDescription;
  final String keyThought;
  final List<String> dailyLifeExamples;
  final IconData icon;
}

const List<FundamentalRight> sixFundamentalRights = [
  FundamentalRight(
    id: 1,
    title: 'Right to Equality',
    articles: 'Articles 14–18',
    shortDescription:
        'Ensures equal treatment before the law and bans discrimination based on religion, race, caste, sex, or place of birth.',
    keyThought: 'Every citizen deserves equal dignity, opportunity, and justice.',
    dailyLifeExamples: [
      'Facing the same traffic rules and fines as everyone else regardless of status.',
      'Applying for a government job or scholarship based purely on merit and eligibility.',
      'Visiting any public park, road, or bus stop without unfair discrimination.',
    ],
    icon: Icons.balance_rounded,
  ),
  FundamentalRight(
    id: 2,
    title: 'Right to Freedom',
    articles: 'Articles 19–22',
    shortDescription:
        'Protects freedom of speech, expression, peaceful assembly, movement, profession, and personal liberty.',
    keyThought: 'True freedom empowers voice while respecting the rights of others.',
    dailyLifeExamples: [
      'Sharing your honest opinion respectfully online, in class, or in writing.',
      'Moving to another Indian city freely to pursue higher studies or a career.',
      'Enrolling children aged 6–14 in a nearby government school free of tuition fees.',
    ],
    icon: Icons.record_voice_over_rounded,
  ),
  FundamentalRight(
    id: 3,
    title: 'Right against Exploitation',
    articles: 'Articles 23–24',
    shortDescription:
        'Prohibits human trafficking, forced labour, and the employment of children under 14 in hazardous work.',
    keyThought: 'No person should ever be treated as property or denied a safe childhood.',
    dailyLifeExamples: [
      'Receiving fair, timely wages instead of being forced into unpaid work.',
      'Keeping control of your own ID documents and choosing your employment freely.',
      'Reporting hazardous child labour involving kids under 14 so they stay in school.',
    ],
    icon: Icons.shield_outlined,
  ),
  FundamentalRight(
    id: 4,
    title: 'Right to Freedom of Religion',
    articles: 'Articles 25–28',
    shortDescription:
        'Guarantees freedom of conscience and the right to freely profess, practice, and propagate any religion.',
    keyThought: 'Respecting every belief builds harmony in a diverse society.',
    dailyLifeExamples: [
      'Celebrating Diwali, Eid, Christmas, or Gurpurab peacefully with your community.',
      'Studying in a government school without forced religious instruction.',
      'Knowing public taxes fund roads and hospitals for everyone equally.',
    ],
    icon: Icons.volunteer_activism_rounded,
  ),
  FundamentalRight(
    id: 5,
    title: 'Cultural and Educational Rights',
    articles: 'Articles 29–30',
    shortDescription:
        'Protects the language, script, and culture of minorities and their right to establish and manage educational institutions.',
    keyThought: 'Preserving culture and education strengthens the future of every community.',
    dailyLifeExamples: [
      'Speaking, reading, and teaching your mother tongue to younger family members.',
      'Getting fair admission to government colleges regardless of your regional language.',
      'Attending or supporting a school that preserves local heritage alongside academics.',
    ],
    icon: Icons.school_rounded,
  ),
  FundamentalRight(
    id: 6,
    title: 'Right to Constitutional Remedies',
    articles: 'Article 32',
    shortDescription:
        'Empowers citizens to approach the Supreme Court or High Courts to enforce and protect their Fundamental Rights.',
    keyThought: 'Rights are meaningful only when you have the power to defend them.',
    dailyLifeExamples: [
      'Approaching the High Court or Supreme Court if an authority violates your rights.',
      'Using Habeas Corpus through a court to challenge an unlawful detention.',
      'Accessing free legal aid when you cannot afford a lawyer to defend your rights.',
    ],
    icon: Icons.gavel_rounded,
  ),
];
