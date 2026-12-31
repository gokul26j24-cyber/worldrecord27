import 'package:material_ui/material_ui.dart';

/// Simple information about one of the five constitutional writs.
class WritInfo {
  const WritInfo({
    required this.name,
    required this.meaning,
    required this.simpleExplanation,
    required this.example,
    required this.icon,
  });

  final String name;
  final String meaning;
  final String simpleExplanation;
  final String example;
  final IconData icon;
}

/// Represents one simple step for approaching the courts.
class CourtStep {
  const CourtStep({
    required this.stepNumber,
    required this.title,
    required this.description,
  });

  final int stepNumber;
  final String title;
  final String description;
}

const List<WritInfo> constitutionalWrits = [
  WritInfo(
    name: 'Habeas Corpus',
    meaning: '“To have the body”',
    simpleExplanation:
        'Protects personal freedom. If someone is detained illegally, the court orders the authorities to bring that person before a judge to check if the detention is lawful.',
    example:
        'A family files this writ if a relative is arrested and kept locked up without being told the reason or taken before a magistrate.',
    icon: Icons.person_search_rounded,
  ),
  WritInfo(
    name: 'Mandamus',
    meaning: '“We command”',
    simpleExplanation:
        'A court order directing a government officer or public body to perform a legal duty they have refused or failed to do.',
    example:
        'If a municipal office refuses to issue a valid certificate despite complete documents, the court can order it to act.',
    icon: Icons.assignment_turned_in_outlined,
  ),
  WritInfo(
    name: 'Prohibition',
    meaning: '“To forbid”',
    simpleExplanation:
        'Issued by a higher court to stop a lower court or tribunal from handling a case outside its legal authority.',
    example:
        'If a local tribunal begins deciding a matter reserved only for a higher court, the higher court orders it to stop.',
    icon: Icons.block_rounded,
  ),
  WritInfo(
    name: 'Certiorari',
    meaning: '“To be certified”',
    simpleExplanation:
        'Allows a higher court to transfer a case from a lower court or cancel an order that was passed unfairly or beyond its powers.',
    example:
        'If a lower court passes a penalty without following the law, a higher court can review and cancel that unfair decision.',
    icon: Icons.fact_check_outlined,
  ),
  WritInfo(
    name: 'Quo Warranto',
    meaning: '“By what authority?”',
    simpleExplanation:
        'Challenges someone holding a public office by asking them to prove they have the legal right and qualification to hold it.',
    example:
        'If a person is appointed to a government post without meeting the required rules, a citizen can ask the court to examine the appointment.',
    icon: Icons.help_outline_rounded,
  ),
];

const List<CourtStep> courtSteps = [
  CourtStep(
    stepNumber: 1,
    title: 'Identify the Violated Right',
    description:
        'Check which Fundamental Right (Articles 14–30) has been unfairly denied or restricted.',
  ),
  CourtStep(
    stepNumber: 2,
    title: 'Gather Basic Proof',
    description:
        'Collect letters, notices, photos, dates, or any documents that clearly show what happened.',
  ),
  CourtStep(
    stepNumber: 3,
    title: 'Approach the Right Court',
    description:
        'You can file a writ petition in your state High Court (Article 226) or directly in the Supreme Court of India (Article 32).',
  ),
  CourtStep(
    stepNumber: 4,
    title: 'Seek Legal Help if Needed',
    description:
        'Consult a lawyer or free legal aid clinic. After reviewing the facts, the court can issue the right writ to protect you.',
  ),
];
