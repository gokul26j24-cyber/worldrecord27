import 'package:material_ui/material_ui.dart';

/// Represents a single Article (14–18) under the Right to Equality.
class EqualityArticle {
  const EqualityArticle({
    required this.articleNumber,
    required this.shortLabel,
    required this.title,
    required this.simpleExplanation,
    required this.realLifeExample,
    required this.keyTakeaway,
    required this.icon,
  });

  final String articleNumber;
  final String shortLabel;
  final String title;
  final String simpleExplanation;
  final String realLifeExample;
  final String keyTakeaway;
  final IconData icon;
}

const List<EqualityArticle> equalityArticles = [
  EqualityArticle(
    articleNumber: 'Article 14',
    shortLabel: '14',
    title: 'Equality Before Law',
    simpleExplanation:
        'The law treats every person equally. Whether someone is rich or poor, famous or ordinary, the same rules apply to everyone and the law protects everyone fairly.',
    realLifeExample:
        'If a wealthy business owner and a daily-wage worker both break the same traffic rule, both face the exact same fine and legal process.',
    keyTakeaway: 'No one is above the law.',
    icon: Icons.balance_rounded,
  ),
  EqualityArticle(
    articleNumber: 'Article 15',
    shortLabel: '15',
    title: 'No Discrimination',
    simpleExplanation:
        'The government cannot treat any citizen unfairly just because of their religion, race, caste, sex, or place of birth.',
    realLifeExample:
        'Every citizen has equal access to public parks, roads, buses, restaurants, and schools regardless of their background or hometown.',
    keyTakeaway: 'Every person belongs equally in public life.',
    icon: Icons.diversity_3_rounded,
  ),
  EqualityArticle(
    articleNumber: 'Article 16',
    shortLabel: '16',
    title: 'Equal Opportunity in Jobs',
    simpleExplanation:
        'All citizens deserve a fair and equal chance to apply for government jobs. Selection must be based on eligibility and merit, not unfair bias.',
    realLifeExample:
        'Two qualified candidates from different states or communities can apply for the same government exam and be judged by the same rules.',
    keyTakeaway: 'Fair chances for everyone to serve and succeed.',
    icon: Icons.work_outline_rounded,
  ),
  EqualityArticle(
    articleNumber: 'Article 17',
    shortLabel: '17',
    title: 'Abolition of Untouchability',
    simpleExplanation:
        'Practicing untouchability in any form is completely banned in India and is a punishable crime by law.',
    realLifeExample:
        'Stopping someone from entering a public school, temple, or shop because of their caste is illegal and can be reported to the authorities.',
    keyTakeaway: 'Dignity and respect belong to every human being.',
    icon: Icons.handshake_outlined,
  ),
  EqualityArticle(
    articleNumber: 'Article 18',
    shortLabel: '18',
    title: 'Abolition of Titles',
    simpleExplanation:
        'The government cannot give royal or hereditary titles (like Raja or Sir) that make some citizens seem higher than others. Only academic and military titles are allowed.',
    realLifeExample:
        'A doctor can use "Dr." and an army officer can use "Major", because they earned it through study or service—not by birth.',
    keyTakeaway: 'All citizens stand on equal footing.',
    icon: Icons.military_tech_outlined,
  ),
];
