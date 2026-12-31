import 'package:material_ui/material_ui.dart';

/// Represents a single Article (25–28) under the Right to Freedom of Religion.
class ReligionArticle {
  const ReligionArticle({
    required this.articleNumber,
    required this.shortLabel,
    required this.title,
    required this.simpleExplanation,
    required this.indiaExample,
    required this.keyTakeaway,
    required this.icon,
  });

  final String articleNumber;
  final String shortLabel;
  final String title;
  final String simpleExplanation;
  final String indiaExample;
  final String keyTakeaway;
  final IconData icon;
}

const List<ReligionArticle> religionArticles = [
  ReligionArticle(
    articleNumber: 'Article 25',
    shortLabel: '25',
    title: 'Freedom of Conscience & Religion',
    simpleExplanation:
        'Every person in India is free to believe in any religion, follow its practices, and peacefully share their beliefs—as long as it does not harm public order, health, or morality.',
    indiaExample:
        'People across India freely celebrate Diwali, Eid, Christmas, Gurpurab, and other festivals peacefully. Citizens are also free to follow any faith or no religion at all.',
    keyTakeaway: 'Your personal belief and conscience belong to you.',
    icon: Icons.volunteer_activism_rounded,
  ),
  ReligionArticle(
    articleNumber: 'Article 26',
    shortLabel: '26',
    title: 'Freedom to Manage Religious Affairs',
    simpleExplanation:
        'Religious groups can set up and manage their own places of worship, charities, and institutions, and handle their own affairs peacefully while following the law.',
    indiaExample:
        'A temple trust, mosque committee, church parish, or gurdwara committee can maintain its building, run schools or hospitals, and serve free meals (such as langar) to everyone.',
    keyTakeaway: 'Communities can organize and serve others peacefully.',
    icon: Icons.account_balance_rounded,
  ),
  ReligionArticle(
    articleNumber: 'Article 27',
    shortLabel: '27',
    title: 'No Forced Religious Taxes',
    simpleExplanation:
        'The government cannot force anyone to pay taxes specifically used to promote or maintain a particular religion.',
    indiaExample:
        'Taxes collected from citizens in India go toward common public needs like roads, healthcare, and education for everyone—not to promote one religion over another.',
    keyTakeaway: 'Public money serves every citizen equally.',
    icon: Icons.receipt_long_outlined,
  ),
  ReligionArticle(
    articleNumber: 'Article 28',
    shortLabel: '28',
    title: 'Freedom in Government Schools',
    simpleExplanation:
        'Schools funded entirely by the government cannot give forced religious instruction. This keeps public classrooms welcoming for students of every background.',
    indiaExample:
        'In a government school, students from different religions study together and cannot be forced to attend religious lessons or worship against their or their parents’ wishes.',
    keyTakeaway: 'Public classrooms respect every student’s faith.',
    icon: Icons.school_outlined,
  ),
];
