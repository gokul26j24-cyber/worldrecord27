/// A single multiple-choice question with four options.
class QuizQuestion {
  const QuizQuestion({
    required this.category,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String category;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

const List<QuizQuestion> rightsAndDutiesQuiz = [
  QuizQuestion(
    category: 'Equality',
    question: 'Which Article guarantees equality before the law for everyone?',
    options: [
      'Article 14',
      'Article 19',
      'Article 25',
      'Article 32',
    ],
    correctIndex: 0,
    explanation:
        'Article 14 ensures every person is equal before the law and receives equal protection of the laws.',
  ),
  QuizQuestion(
    category: 'Equality',
    question: 'What does Article 17 of the Indian Constitution abolish?',
    options: [
      'Forced labour',
      'Untouchability',
      'Religious taxes',
      'Private property',
    ],
    correctIndex: 1,
    explanation:
        'Article 17 completely abolishes untouchability and makes its practice in any form a punishable offence.',
  ),
  QuizQuestion(
    category: 'Freedom',
    question: 'Which Article guarantees free and compulsory education for children aged 6–14?',
    options: [
      'Article 15',
      'Article 20',
      'Article 21A',
      'Article 24',
    ],
    correctIndex: 2,
    explanation:
        'Article 21A was added in 2002 to guarantee free and compulsory education for children aged 6 to 14.',
  ),
  QuizQuestion(
    category: 'Exploitation',
    question: 'Under Article 24, children below what age cannot work in hazardous factories or mines?',
    options: [
      '12 years',
      '14 years',
      '16 years',
      '18 years',
    ],
    correctIndex: 1,
    explanation:
        'Article 24 forbids employing children under 14 years of age in factories, mines, or hazardous occupations.',
  ),
  QuizQuestion(
    category: 'Religion',
    question: 'Which Article stops the government from forcing taxes to promote a single religion?',
    options: [
      'Article 25',
      'Article 26',
      'Article 27',
      'Article 28',
    ],
    correctIndex: 2,
    explanation:
        'Article 27 guarantees freedom from paying taxes specifically meant to promote or maintain a particular religion.',
  ),
  QuizQuestion(
    category: 'Cultural',
    question: 'Articles 29 and 30 mainly protect which of the following?',
    options: [
      'Royal titles and honours',
      'Language, culture, and minority education',
      'Military discipline',
      'Traffic regulations',
    ],
    correctIndex: 1,
    explanation:
        'Articles 29–30 protect distinct languages, scripts, and cultures and allow minorities to run educational institutions.',
  ),
  QuizQuestion(
    category: 'Remedies',
    question: 'Which writ is issued by a court to protect a person from illegal detention?',
    options: [
      'Mandamus',
      'Prohibition',
      'Habeas Corpus',
      'Quo Warranto',
    ],
    correctIndex: 2,
    explanation:
        'Habeas Corpus (“to have the body”) orders authorities to present a detained person before a judge.',
  ),
  QuizQuestion(
    category: 'Remedies',
    question: 'Which Article did Dr. B. R. Ambedkar call the “Heart and Soul” of the Constitution?',
    options: [
      'Article 14',
      'Article 21',
      'Article 32',
      'Article 51A',
    ],
    correctIndex: 2,
    explanation:
        'Article 32 (Right to Constitutional Remedies) lets citizens approach the Supreme Court to enforce Fundamental Rights.',
  ),
  QuizQuestion(
    category: 'Duties',
    question: 'How many Fundamental Duties are listed under Article 51A?',
    options: [
      '6',
      '8',
      '10',
      '11',
    ],
    correctIndex: 3,
    explanation:
        'Article 51A contains 11 Fundamental Duties (clauses a to k), with the 11th added in 2002.',
  ),
  QuizQuestion(
    category: 'Duties',
    question: 'Which duty asks citizens to protect forests, lakes, rivers, and wildlife?',
    options: [
      'Article 51A(a)',
      'Article 51A(d)',
      'Article 51A(g)',
      'Article 51A(k)',
    ],
    correctIndex: 2,
    explanation:
        'Article 51A(g) makes it a duty to protect the natural environment and show compassion for living creatures.',
  ),
];
