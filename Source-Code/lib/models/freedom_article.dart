import 'package:material_ui/material_ui.dart';

/// Represents a single Article (19–22) under the Right to Freedom.
class FreedomArticle {
  const FreedomArticle({
    required this.articleNumber,
    required this.shortLabel,
    required this.title,
    required this.easyDefinition,
    required this.realLifeExample,
    required this.keyTakeaway,
    required this.icon,
  });

  final String articleNumber;
  final String shortLabel;
  final String title;
  final String easyDefinition;
  final String realLifeExample;
  final String keyTakeaway;
  final IconData icon;
}

const List<FreedomArticle> freedomArticles = [
  FreedomArticle(
    articleNumber: 'Article 19',
    shortLabel: '19',
    title: 'Six Essential Freedoms',
    easyDefinition:
        'Gives citizens six core freedoms: to speak and express opinions, gather peacefully without arms, form groups or unions, travel anywhere in India, live anywhere in India, and choose any lawful job or business.',
    realLifeExample:
        'A graduate from Kerala can freely move to Bengaluru to start a business, share ideas on a blog, and join a community cycling club—as long as it stays peaceful and follows the law.',
    keyTakeaway:
        'Freedom lets you grow while respecting the safety and rights of others.',
    icon: Icons.record_voice_over_rounded,
  ),
  FreedomArticle(
    articleNumber: 'Article 20',
    shortLabel: '20',
    title: 'Protection Against Unfair Punishment',
    easyDefinition:
        'Protects you from unfair criminal penalties. You cannot be punished for an act that was legal when you did it, cannot be punished twice for the same crime, and cannot be forced to confess against yourself.',
    realLifeExample:
        'If a new rule increases a fine starting today, authorities cannot punish you under that new rule for something that happened last month. During questioning, no one can force a suspect to admit guilt.',
    keyTakeaway: 'Every punishment must be fair, lawful, and just.',
    icon: Icons.gavel_rounded,
  ),
  FreedomArticle(
    articleNumber: 'Article 21',
    shortLabel: '21',
    title: 'Right to Life & Personal Liberty',
    easyDefinition:
        'No one can take away your life or personal freedom except through a fair legal process. Courts also recognize this as the right to live with dignity—including privacy, health, clean air, and shelter.',
    realLifeExample:
        'Your personal phone messages are protected by privacy, and every person has the right to emergency medical care and a safe, healthy environment.',
    keyTakeaway: 'Everyone deserves to live freely, safely, and with dignity.',
    icon: Icons.favorite_border_rounded,
  ),
  FreedomArticle(
    articleNumber: 'Article 21A',
    shortLabel: '21A',
    title: 'Right to Free Education',
    easyDefinition:
        'Guarantees free and compulsory education for every child between the ages of 6 and 14 as a fundamental right.',
    realLifeExample:
        'A 9-year-old child from any family can enroll in a nearby government school and study without paying tuition fees up to age 14.',
    keyTakeaway: 'Education is every child’s right, not a luxury.',
    icon: Icons.school_rounded,
  ),
  FreedomArticle(
    articleNumber: 'Article 22',
    shortLabel: '22',
    title: 'Protection Against Unfair Arrest',
    easyDefinition:
        'Protects people who are arrested or detained. Police must tell you the reason for your arrest, allow you to speak to a lawyer, and present you before a magistrate within 24 hours.',
    realLifeExample:
        'If someone is arrested on suspicion, they cannot be kept locked up secretly for days. They have the right to call a lawyer and appear before a judge within 24 hours.',
    keyTakeaway: 'Legal safeguards protect you even during an arrest.',
    icon: Icons.shield_outlined,
  ),
];
