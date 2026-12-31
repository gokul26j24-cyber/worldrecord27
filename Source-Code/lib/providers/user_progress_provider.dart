import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Metadata for a trackable learning topic in Freedia.
class LearningTopic {
  const LearningTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
}

const List<LearningTopic> allLearningTopics = [
  LearningTopic(
    id: 'equality',
    title: 'Right to Equality',
    subtitle: 'Articles 14–18',
    icon: Icons.balance_rounded,
  ),
  LearningTopic(
    id: 'freedom',
    title: 'Right to Freedom',
    subtitle: 'Articles 19–22',
    icon: Icons.record_voice_over_rounded,
  ),
  LearningTopic(
    id: 'exploitation',
    title: 'Right against Exploitation',
    subtitle: 'Articles 23–24',
    icon: Icons.shield_outlined,
  ),
  LearningTopic(
    id: 'religion',
    title: 'Right to Freedom of Religion',
    subtitle: 'Articles 25–28',
    icon: Icons.volunteer_activism_rounded,
  ),
  LearningTopic(
    id: 'cultural',
    title: 'Cultural & Educational Rights',
    subtitle: 'Articles 29–30',
    icon: Icons.school_rounded,
  ),
  LearningTopic(
    id: 'remedies',
    title: 'Constitutional Remedies',
    subtitle: 'Article 32 & Writs',
    icon: Icons.gavel_rounded,
  ),
  LearningTopic(
    id: 'duties',
    title: '11 Fundamental Duties',
    subtitle: 'Article 51A',
    icon: Icons.assignment_rounded,
  ),
  LearningTopic(
    id: 'articles',
    title: 'Constitutional Articles',
    subtitle: 'Articles 12–35',
    icon: Icons.article_rounded,
  ),
];

/// Stores the user's display name, quiz scores, and completed topics locally.
class UserProgressStore extends ChangeNotifier {
  UserProgressStore._();

  static final UserProgressStore instance = UserProgressStore._();

  static const String _nameKey = 'user_display_name';
  static const String _bestScoreKey = 'quiz_best_score';
  static const String _lastScoreKey = 'quiz_last_score';
  static const String _totalQuestionsKey = 'quiz_total_questions';
  static const String _quizzesTakenKey = 'quiz_taken_count';
  static const String _completedTopicsKey = 'completed_topic_ids';

  String _userName = 'Guest Learner';
  int _bestScore = 0;
  int _lastScore = 0;
  int _totalQuestions = 10;
  int _quizzesTaken = 0;
  final Set<String> _completedTopics = <String>{};

  String get userName => _userName;
  int get bestScore => _bestScore;
  int get lastScore => _lastScore;
  int get totalQuestions => _totalQuestions;
  int get quizzesTaken => _quizzesTaken;
  Set<String> get completedTopics => Set.unmodifiable(_completedTopics);

  int get completedCount => _completedTopics.length;
  int get totalTopics => allLearningTopics.length;

  double get completionRatio =>
      totalTopics == 0 ? 0 : completedCount / totalTopics;

  int get bestPercentage =>
      _totalQuestions == 0 ? 0 : ((_bestScore / _totalQuestions) * 100).round();

  bool isTopicCompleted(String topicId) => _completedTopics.contains(topicId);

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _userName = prefs.getString(_nameKey) ?? 'Guest Learner';
      _bestScore = prefs.getInt(_bestScoreKey) ?? 0;
      _lastScore = prefs.getInt(_lastScoreKey) ?? 0;
      _totalQuestions = prefs.getInt(_totalQuestionsKey) ?? 10;
      _quizzesTaken = prefs.getInt(_quizzesTakenKey) ?? 0;
      _completedTopics
        ..clear()
        ..addAll(prefs.getStringList(_completedTopicsKey) ?? const []);
      notifyListeners();
    } catch (_) {
      // Keep in-memory defaults if local storage is unavailable.
    }
  }

  Future<void> setUserName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    _userName = trimmed;
    notifyListeners();
    await _save();
  }

  Future<void> recordQuizResult(int score, int total) async {
    _lastScore = score;
    _totalQuestions = total;
    _quizzesTaken++;
    if (score > _bestScore) {
      _bestScore = score;
    }
    notifyListeners();
    await _save();
  }

  Future<void> markTopicCompleted(String topicId) async {
    if (_completedTopics.add(topicId)) {
      notifyListeners();
      await _save();
    }
  }

  Future<void> resetProgress() async {
    _bestScore = 0;
    _lastScore = 0;
    _quizzesTaken = 0;
    _completedTopics.clear();
    notifyListeners();
    await _save();
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_nameKey, _userName);
      await prefs.setInt(_bestScoreKey, _bestScore);
      await prefs.setInt(_lastScoreKey, _lastScore);
      await prefs.setInt(_totalQuestionsKey, _totalQuestions);
      await prefs.setInt(_quizzesTakenKey, _quizzesTaken);
      await prefs.setStringList(
        _completedTopicsKey,
        _completedTopics.toList(),
      );
    } catch (_) {
      // Ignore persistence errors in restricted environments.
    }
  }
}
