import 'package:material_ui/material_ui.dart';

/// A concise, memorable fact about the Constitution of India.
class ConstitutionalFact {
  const ConstitutionalFact({
    required this.title,
    required this.fact,
    required this.tag,
    required this.icon,
  });

  final String title;
  final String fact;
  final String tag;
  final IconData icon;
}

const List<ConstitutionalFact> constitutionalFacts = [
  ConstitutionalFact(
    title: 'Longest Written Constitution',
    fact:
        'The Constitution of India is the longest written constitution of any sovereign country in the world.',
    tag: 'History',
    icon: Icons.menu_book_rounded,
  ),
  ConstitutionalFact(
    title: 'Constitution Day — 26 November',
    fact:
        'The Constituent Assembly adopted the Constitution on 26 November 1949; it came into effect on 26 January 1950 (Republic Day).',
    tag: 'Milestone',
    icon: Icons.event_available_rounded,
  ),
  ConstitutionalFact(
    title: 'Handwritten Masterpiece',
    fact:
        'The original copies of the Constitution were carefully handwritten in English and Hindi by calligrapher Prem Behari Narain Raizada—never printed.',
    tag: 'Heritage',
    icon: Icons.history_edu_rounded,
  ),
  ConstitutionalFact(
    title: 'Heart & Soul of the Constitution',
    fact:
        'Dr. B. R. Ambedkar called Article 32 (Right to Constitutional Remedies) the “heart and soul” of the Constitution because it makes all other rights enforceable.',
    tag: 'Article 32',
    icon: Icons.gavel_rounded,
  ),
  ConstitutionalFact(
    title: 'Free Education for Every Child',
    fact:
        'Article 21A was added in 2002 by the 86th Amendment to guarantee free and compulsory education for children aged 6 to 14.',
    tag: 'Article 21A',
    icon: Icons.school_rounded,
  ),
  ConstitutionalFact(
    title: 'Six Fundamental Rights',
    fact:
        'Part III (Articles 12–35) grants six Fundamental Rights to protect equality, freedom, religion, culture, and protection from exploitation.',
    tag: 'Part III',
    icon: Icons.balance_rounded,
  ),
  ConstitutionalFact(
    title: 'Eleven Fundamental Duties',
    fact:
        'Article 51A lists 11 Fundamental Duties added in 1976 (10 duties) and 2002 (the 11th duty on child education).',
    tag: 'Article 51A',
    icon: Icons.assignment_rounded,
  ),
  ConstitutionalFact(
    title: 'Two Years, 11 Months, 18 Days',
    fact:
        'The Constituent Assembly took exactly 2 years, 11 months, and 18 days of thoughtful debate to draft the Constitution.',
    tag: 'Drafting',
    icon: Icons.schedule_rounded,
  ),
  ConstitutionalFact(
    title: 'Secular & Inclusive Republic',
    fact:
        'India has no official state religion. Articles 25–28 guarantee freedom of belief and equal respect for all faiths.',
    tag: 'Articles 25–28',
    icon: Icons.volunteer_activism_rounded,
  ),
  ConstitutionalFact(
    title: 'Universal Adult Franchise',
    fact:
        'Since the very first general election, every Indian citizen aged 18 or above (originally 21) has the equal right to vote.',
    tag: 'Democracy',
    icon: Icons.how_to_vote_rounded,
  ),
  ConstitutionalFact(
    title: 'Protection Against Forced Labour',
    fact:
        'Articles 23 and 24 strictly ban human trafficking, forced labour, and hazardous child labour for children under 14.',
    tag: 'Articles 23–24',
    icon: Icons.shield_outlined,
  ),
  ConstitutionalFact(
    title: 'Living Document',
    fact:
        'The Constitution can be amended to meet changing needs while preserving its core democratic values.',
    tag: 'Governance',
    icon: Icons.autorenew_rounded,
  ),
];

/// Returns the deterministic index of today's constitutional fact.
int factIndexForDate(DateTime date) {
  final startOfYear = DateTime(date.year, 1, 1);
  final dayOfYear = date.difference(startOfYear).inDays;
  return dayOfYear % constitutionalFacts.length;
}
