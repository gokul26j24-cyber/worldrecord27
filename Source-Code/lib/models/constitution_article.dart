/// Represents an important Constitutional Article from Part III (Articles 12–35).
class ConstitutionArticle {
  const ConstitutionArticle({
    required this.number,
    required this.title,
    required this.category,
    required this.shortExplanation,
  });

  final String number;
  final String title;
  final String category;
  final String shortExplanation;
}

const List<String> articleCategories = [
  'All',
  'General',
  'Equality',
  'Freedom',
  'Exploitation',
  'Religion',
  'Cultural',
  'Remedies',
];

const List<ConstitutionArticle> importantArticles12To35 = [
  ConstitutionArticle(
    number: 'Article 12',
    title: 'Definition of the State',
    category: 'General',
    shortExplanation:
        'Defines “the State” to include Parliament, the Government of India, state legislatures, and local or public authorities.',
  ),
  ConstitutionArticle(
    number: 'Article 13',
    title: 'Laws Against Fundamental Rights',
    category: 'General',
    shortExplanation:
        'Declares that any law inconsistent with or violating Fundamental Rights is void to the extent of the violation.',
  ),
  ConstitutionArticle(
    number: 'Article 14',
    title: 'Equality Before Law',
    category: 'Equality',
    shortExplanation:
        'Guarantees equality before the law and equal protection of laws to every person in India.',
  ),
  ConstitutionArticle(
    number: 'Article 15',
    title: 'Prohibition of Discrimination',
    category: 'Equality',
    shortExplanation:
        'Bans discrimination by the State solely on grounds of religion, race, caste, sex, or place of birth.',
  ),
  ConstitutionArticle(
    number: 'Article 16',
    title: 'Equality in Public Employment',
    category: 'Equality',
    shortExplanation:
        'Ensures equal opportunity for all citizens in matters related to government jobs and public appointments.',
  ),
  ConstitutionArticle(
    number: 'Article 17',
    title: 'Abolition of Untouchability',
    category: 'Equality',
    shortExplanation:
        'Completely abolishes untouchability and makes its practice in any form a punishable offence.',
  ),
  ConstitutionArticle(
    number: 'Article 18',
    title: 'Abolition of Titles',
    category: 'Equality',
    shortExplanation:
        'Stops the State from conferring royal or hereditary titles; only academic and military distinctions are permitted.',
  ),
  ConstitutionArticle(
    number: 'Article 19',
    title: 'Six Essential Freedoms',
    category: 'Freedom',
    shortExplanation:
        'Protects freedom of speech, peaceful assembly, forming associations, movement, residence, and profession.',
  ),
  ConstitutionArticle(
    number: 'Article 20',
    title: 'Protection in Criminal Offences',
    category: 'Freedom',
    shortExplanation:
        'Prevents punishment under retrospective laws, double punishment for the same crime, and forced self-incrimination.',
  ),
  ConstitutionArticle(
    number: 'Article 21',
    title: 'Life and Personal Liberty',
    category: 'Freedom',
    shortExplanation:
        'Protects every person’s right to life, dignity, privacy, and personal liberty except by fair legal procedure.',
  ),
  ConstitutionArticle(
    number: 'Article 21A',
    title: 'Right to Education',
    category: 'Freedom',
    shortExplanation:
        'Guarantees free and compulsory education for all children between the ages of 6 and 14 years.',
  ),
  ConstitutionArticle(
    number: 'Article 22',
    title: 'Protection Against Arrest & Detention',
    category: 'Freedom',
    shortExplanation:
        'Grants arrested persons the right to know the reason, consult a lawyer, and appear before a magistrate within 24 hours.',
  ),
  ConstitutionArticle(
    number: 'Article 23',
    title: 'Ban on Trafficking & Forced Labour',
    category: 'Exploitation',
    shortExplanation:
        'Prohibits human trafficking, begar (unpaid work), and all forms of forced or bonded labour.',
  ),
  ConstitutionArticle(
    number: 'Article 24',
    title: 'Ban on Child Labour',
    category: 'Exploitation',
    shortExplanation:
        'Forbids employing children under 14 years of age in factories, mines, or other hazardous jobs.',
  ),
  ConstitutionArticle(
    number: 'Article 25',
    title: 'Freedom of Conscience & Religion',
    category: 'Religion',
    shortExplanation:
        'Gives every person freedom to profess, practice, and peacefully propagate any religion.',
  ),
  ConstitutionArticle(
    number: 'Article 26',
    title: 'Manage Religious Affairs',
    category: 'Religion',
    shortExplanation:
        'Allows religious communities to establish and manage their own places of worship and charities.',
  ),
  ConstitutionArticle(
    number: 'Article 27',
    title: 'Freedom from Religious Taxes',
    category: 'Religion',
    shortExplanation:
        'Bars forcing citizens to pay taxes specifically meant to promote any particular religion.',
  ),
  ConstitutionArticle(
    number: 'Article 28',
    title: 'Religious Instruction in Schools',
    category: 'Religion',
    shortExplanation:
        'Prohibits compulsory religious instruction in educational institutions wholly funded by the State.',
  ),
  ConstitutionArticle(
    number: 'Article 29',
    title: 'Protection of Minorities’ Interests',
    category: 'Cultural',
    shortExplanation:
        'Lets any group with a distinct language, script, or culture conserve it and ensures fair admission to State schools.',
  ),
  ConstitutionArticle(
    number: 'Article 30',
    title: 'Minority Educational Institutions',
    category: 'Cultural',
    shortExplanation:
        'Gives religious and linguistic minorities the right to establish and administer their own schools and colleges.',
  ),
  ConstitutionArticle(
    number: 'Article 32',
    title: 'Right to Constitutional Remedies',
    category: 'Remedies',
    shortExplanation:
        'Lets citizens move the Supreme Court directly through writs to enforce their Fundamental Rights.',
  ),
  ConstitutionArticle(
    number: 'Article 33',
    title: 'Rights of Armed Forces',
    category: 'Remedies',
    shortExplanation:
        'Allows Parliament to modify Fundamental Rights for armed forces, police, and intelligence staff to maintain discipline.',
  ),
  ConstitutionArticle(
    number: 'Article 34',
    title: 'Restrictions During Martial Law',
    category: 'Remedies',
    shortExplanation:
        'Permits reasonable limits on Fundamental Rights in areas where martial law is in force.',
  ),
  ConstitutionArticle(
    number: 'Article 35',
    title: 'Parliament’s Power to Enforce Rights',
    category: 'Remedies',
    shortExplanation:
        'Gives Parliament the authority to make uniform laws for implementing certain Fundamental Rights and penalties.',
  ),
];
