import 'package:material_ui/material_ui.dart';

/// Represents one of the 11 Fundamental Duties under Article 51A.
class FundamentalDuty {
  const FundamentalDuty({
    required this.clause,
    required this.title,
    required this.explanation,
    required this.example,
    required this.icon,
  });

  final String clause;
  final String title;
  final String explanation;
  final String example;
  final IconData icon;
}

const List<FundamentalDuty> elevenFundamentalDuties = [
  FundamentalDuty(
    clause: '51A(a)',
    title: 'Respect the Constitution & National Symbols',
    explanation:
        'Abide by the Constitution and respect its ideals, democratic institutions, the National Flag, and the National Anthem.',
    example:
        'Standing respectfully during the National Anthem at school or public events and following the laws of the country.',
    icon: Icons.flag_outlined,
  ),
  FundamentalDuty(
    clause: '51A(b)',
    title: 'Follow Ideals of the Freedom Struggle',
    explanation:
        'Cherish and practice the noble values—like truth, non-violence, and equality—that inspired India’s freedom movement.',
    example:
        'Resolving community disagreements peacefully through dialogue instead of anger or conflict.',
    icon: Icons.history_edu_rounded,
  ),
  FundamentalDuty(
    clause: '51A(c)',
    title: 'Uphold Unity & Integrity of India',
    explanation:
        'Protect the sovereignty, unity, and territorial integrity of India so the nation stays strong and united.',
    example:
        'Supporting fellow citizens from every state and rejecting messages that try to divide communities.',
    icon: Icons.public_rounded,
  ),
  FundamentalDuty(
    clause: '51A(d)',
    title: 'Defend the Country & Serve When Needed',
    explanation:
        'Be ready to defend the nation and offer national service whenever the country calls upon citizens in times of need.',
    example:
        'Volunteering during natural disasters like floods or donating blood during emergency drives.',
    icon: Icons.shield_outlined,
  ),
  FundamentalDuty(
    clause: '51A(e)',
    title: 'Promote Harmony & Respect Women',
    explanation:
        'Build brotherhood across all religions, languages, and regions, and reject any practice that harms the dignity of women.',
    example:
        'Celebrating friends’ festivals with respect and speaking up for equal treatment of women at home, school, and work.',
    icon: Icons.diversity_1_rounded,
  ),
  FundamentalDuty(
    clause: '51A(f)',
    title: 'Preserve Our Rich Cultural Heritage',
    explanation:
        'Value and protect India’s diverse traditions, monuments, languages, art forms, and shared composite culture.',
    example:
        'Visiting historical monuments without writing on walls or littering, and encouraging traditional local crafts.',
    icon: Icons.account_balance_rounded,
  ),
  FundamentalDuty(
    clause: '51A(g)',
    title: 'Protect the Environment & Wildlife',
    explanation:
        'Care for forests, lakes, rivers, and wildlife, and show kindness and compassion toward all living creatures.',
    example:
        'Saving water, reducing plastic waste, planting trees, and being gentle toward stray and wild animals.',
    icon: Icons.eco_outlined,
  ),
  FundamentalDuty(
    clause: '51A(h)',
    title: 'Develop Scientific Temper & Curiosity',
    explanation:
        'Think logically, ask questions, seek evidence, show humanism, and stay open to positive social reform.',
    example:
        'Checking facts from trusted sources before forwarding rumors or false news on messaging apps.',
    icon: Icons.science_outlined,
  ),
  FundamentalDuty(
    clause: '51A(i)',
    title: 'Safeguard Public Property & Avoid Violence',
    explanation:
        'Protect buses, trains, parks, and government buildings meant for everyone, and never turn to violence during protests.',
    example:
        'Keeping public parks and metro stations clean and expressing opinions peacefully without damaging property.',
    icon: Icons.domain_rounded,
  ),
  FundamentalDuty(
    clause: '51A(j)',
    title: 'Strive for Excellence in Everything',
    explanation:
        'Always try to do your best in studies, work, sports, and teamwork so the nation keeps moving forward.',
    example:
        'A student working honestly to improve their skills, or a worker taking pride in delivering quality service.',
    icon: Icons.trending_up_rounded,
  ),
  FundamentalDuty(
    clause: '51A(k)',
    title: 'Provide Education to Children (Ages 6–14)',
    explanation:
        'Parents and guardians have a duty to give children between the ages of 6 and 14 the opportunity to receive an education.',
    example:
        'Ensuring a 10-year-old child attends school regularly and has time and encouragement to study at home.',
    icon: Icons.school_outlined,
  ),
];
