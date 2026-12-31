import 'package:material_ui/material_ui.dart';

import '../models/quiz_question.dart';
import '../providers/user_progress_provider.dart';
import '../theme/app_colors.dart';

/// Interactive MCQ Quiz covering Fundamental Rights and Fundamental Duties.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const List<String> _optionLabels = ['A', 'B', 'C', 'D'];

  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  int _wrongCount = 0;
  bool _completed = false;
  final List<int?> _selectedAnswers =
      List<int?>.filled(rightsAndDutiesQuiz.length, null);

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final question = rightsAndDutiesQuiz[_currentIndex];
    setState(() {
      _selectedOption = index;
      _selectedAnswers[_currentIndex] = index;
      if (index == question.correctIndex) {
        _score++;
      } else {
        _wrongCount++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < rightsAndDutiesQuiz.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      UserProgressStore.instance
          .recordQuizResult(_score, rightsAndDutiesQuiz.length);
      setState(() => _completed = true);
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _wrongCount = 0;
      _completed = false;
      for (int i = 0; i < _selectedAnswers.length; i++) {
        _selectedAnswers[i] = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    if (_completed) {
      return _QuizResultView(
        correctCount: _score,
        wrongCount: _wrongCount,
        total: rightsAndDutiesQuiz.length,
        selectedAnswers: _selectedAnswers,
        onRestart: _restartQuiz,
      );
    }

    final question = rightsAndDutiesQuiz[_currentIndex];
    final progress = (_currentIndex + 1) / rightsAndDutiesQuiz.length;
    final hasAnswered = _selectedOption != null;
    final isCorrect = _selectedOption == question.correctIndex;
    final correctAnswerText = question.options[question.correctIndex];

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Text('Rights & Duties Quiz', style: theme.textTheme.titleLarge),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Score: $_score',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: colors.primary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          children: [
            // Progress Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Question ${_currentIndex + 1} of ${rightsAndDutiesQuiz.length}',
                  style: theme.textTheme.labelLarge,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    question.category,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: colors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: colors.outline,
                valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
              ),
            ),
            const SizedBox(height: 20),

            // Question Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  question.question,
                  style: theme.textTheme.titleLarge?.copyWith(height: 1.35),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 4 Answer Options
            for (int i = 0; i < question.options.length; i++) ...[
              _OptionCard(
                label: _optionLabels[i],
                text: question.options[i],
                isSelected: _selectedOption == i,
                isCorrectOption: i == question.correctIndex,
                hasAnswered: hasAnswered,
                onTap: () => _selectOption(i),
              ),
              const SizedBox(height: 12),
            ],

            // Instant Explanation Feedback
            if (hasAnswered) ...[
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isCorrect
                      ? const Color(0xFFECFDF5)
                      : const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isCorrect
                        ? const Color(0xFF10B981)
                        : const Color(0xFFEF4444),
                    width: 1.2,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      isCorrect
                          ? Icons.check_circle_rounded
                          : Icons.cancel_rounded,
                      color: isCorrect
                          ? const Color(0xFF059669)
                          : const Color(0xFFDC2626),
                      size: 22,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isCorrect ? 'Correct Answer!' : 'Wrong Answer',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                              color: isCorrect
                                  ? const Color(0xFF065F46)
                                  : const Color(0xFF991B1B),
                            ),
                          ),
                          if (!isCorrect) ...[
                            const SizedBox(height: 4),
                            Text(
                              'Correct answer: $correctAnswerText',
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF065F46),
                              ),
                            ),
                          ],
                          const SizedBox(height: 4),
                          Text(
                            question.explanation,
                            style: TextStyle(
                              fontSize: 13.5,
                              height: 1.45,
                              color: isCorrect
                                  ? const Color(0xFF065F46)
                                  : const Color(0xFF991B1B),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                height: 52,
                child: FilledButton.icon(
                  onPressed: _nextQuestion,
                  icon: Icon(
                    _currentIndex < rightsAndDutiesQuiz.length - 1
                        ? Icons.arrow_forward_rounded
                        : Icons.emoji_events_rounded,
                    size: 20,
                  ),
                  label: Text(
                    _currentIndex < rightsAndDutiesQuiz.length - 1
                        ? 'Next Question'
                        : 'View Results',
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  const _OptionCard({
    required this.label,
    required this.text,
    required this.isSelected,
    required this.isCorrectOption,
    required this.hasAnswered,
    required this.onTap,
  });

  final String label;
  final String text;
  final bool isSelected;
  final bool isCorrectOption;
  final bool hasAnswered;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    Color backgroundColor = colors.surface;
    Color borderColor = colors.outline;
    Color badgeColor = colors.primaryContainer;
    Color badgeTextColor = colors.primary;
    IconData? trailingIcon;
    Color? trailingColor;

    if (hasAnswered) {
      if (isCorrectOption) {
        backgroundColor = const Color(0xFFECFDF5);
        borderColor = const Color(0xFF10B981);
        badgeColor = const Color(0xFF10B981);
        badgeTextColor = AppColors.white;
        trailingIcon = Icons.check_circle_rounded;
        trailingColor = const Color(0xFF059669);
      } else if (isSelected) {
        backgroundColor = const Color(0xFFFEF2F2);
        borderColor = const Color(0xFFEF4444);
        badgeColor = const Color(0xFFEF4444);
        badgeTextColor = AppColors.white;
        trailingIcon = Icons.cancel_rounded;
        trailingColor = const Color(0xFFDC2626);
      }
    }

    return Material(
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: borderColor,
          width: hasAnswered && (isCorrectOption || isSelected) ? 1.5 : 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: hasAnswered ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: badgeColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: badgeTextColor,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  text,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: hasAnswered && (isCorrectOption || isSelected)
                        ? AppColors.textPrimary
                        : colors.onSurface,
                  ),
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: 8),
                Icon(trailingIcon, color: trailingColor, size: 22),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _QuizResultView extends StatelessWidget {
  const _QuizResultView({
    required this.correctCount,
    required this.wrongCount,
    required this.total,
    required this.selectedAnswers,
    required this.onRestart,
  });

  final int correctCount;
  final int wrongCount;
  final int total;
  final List<int?> selectedAnswers;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final percent = ((correctCount / total) * 100).round();

    final String title;
    final String message;
    if (percent >= 80) {
      title = 'Outstanding Performance!';
      message =
          'Excellent work! You have a strong understanding of Fundamental Rights and Duties.';
    } else if (percent >= 50) {
      title = 'Good Job!';
      message =
          'Nice effort! Review the missed questions below to boost your score even higher.';
    } else {
      title = 'Keep Learning!';
      message =
          'Great start! Revisit the Learn and Duties sections in Freedia and try again.';
    }

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Text('Quiz Results', style: theme.textTheme.titleLarge),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          children: [
            // Final Score & Performance Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryNavy],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.22),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.emoji_events_rounded,
                    color: AppColors.white,
                    size: 46,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '$percent%',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 42,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.white.withValues(alpha: 0.9),
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Correct & Wrong Counts
            Row(
              children: [
                Expanded(
                  child: _ResultStatCard(
                    icon: Icons.check_circle_rounded,
                    value: '$correctCount',
                    label: 'Correct Answers',
                    accentColor: const Color(0xFF059669),
                    softColor: const Color(0xFFECFDF5),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ResultStatCard(
                    icon: Icons.cancel_rounded,
                    value: '$wrongCount',
                    label: 'Wrong Answers',
                    accentColor: const Color(0xFFDC2626),
                    softColor: const Color(0xFFFEF2F2),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Restart Button
            SizedBox(
              height: 52,
              child: FilledButton.icon(
                onPressed: onRestart,
                icon: const Icon(Icons.refresh_rounded, size: 20),
                label: const Text('Restart Quiz'),
              ),
            ),
            const SizedBox(height: 26),

            // Answer Review Section
            Text('Answer Review', style: theme.textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              'Check your answers and the correct solution for each question.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),

            for (int i = 0; i < total; i++) ...[
              _ReviewCard(
                index: i,
                question: rightsAndDutiesQuiz[i],
                selectedIndex: selectedAnswers[i],
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}

class _ResultStatCard extends StatelessWidget {
  const _ResultStatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.accentColor,
    required this.softColor,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color accentColor;
  final Color softColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: softColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: accentColor, size: 24),
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: theme.textTheme.headlineMedium?.copyWith(
                color: accentColor,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: theme.textTheme.labelMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.index,
    required this.question,
    required this.selectedIndex,
  });

  final int index;
  final QuizQuestion question;
  final int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCorrect = selectedIndex == question.correctIndex;
    final userAnswer =
        selectedIndex != null ? question.options[selectedIndex!] : 'Not answered';
    final correctAnswer = question.options[question.correctIndex];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  isCorrect ? Icons.check_circle_rounded : Icons.cancel_rounded,
                  color: isCorrect
                      ? const Color(0xFF059669)
                      : const Color(0xFFDC2626),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Q${index + 1}. ${question.question}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Your answer: $userAnswer',
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: isCorrect
                    ? const Color(0xFF059669)
                    : const Color(0xFFDC2626),
              ),
            ),
            if (!isCorrect) ...[
              const SizedBox(height: 4),
              Text(
                'Correct answer: $correctAnswer',
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF059669),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
