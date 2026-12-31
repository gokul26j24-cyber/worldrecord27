import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Stores bookmarked Fundamental Rights and Constitutional Articles locally.
class BookmarksStore extends ChangeNotifier {
  BookmarksStore._();

  static final BookmarksStore instance = BookmarksStore._();

  static const String _rightsKey = 'bookmarked_right_ids';
  static const String _articlesKey = 'bookmarked_article_numbers';

  final Set<int> _rightIds = <int>{};
  final Set<String> _articleNumbers = <String>{};

  Set<int> get rightIds => Set.unmodifiable(_rightIds);
  Set<String> get articleNumbers => Set.unmodifiable(_articleNumbers);

  int get totalCount => _rightIds.length + _articleNumbers.length;

  bool isRightBookmarked(int id) => _rightIds.contains(id);

  bool isArticleBookmarked(String number) => _articleNumbers.contains(number);

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedRights = prefs.getStringList(_rightsKey) ?? const [];
      final savedArticles = prefs.getStringList(_articlesKey) ?? const [];
      _rightIds
        ..clear()
        ..addAll(savedRights.map(int.tryParse).whereType<int>());
      _articleNumbers
        ..clear()
        ..addAll(savedArticles);
      notifyListeners();
    } catch (_) {
      // Keep in-memory state if local storage is unavailable (e.g. in tests).
    }
  }

  Future<void> toggleRight(int id) async {
    if (!_rightIds.remove(id)) {
      _rightIds.add(id);
    }
    notifyListeners();
    await _save();
  }

  Future<void> toggleArticle(String number) async {
    if (!_articleNumbers.remove(number)) {
      _articleNumbers.add(number);
    }
    notifyListeners();
    await _save();
  }

  Future<void> clearAll() async {
    _rightIds.clear();
    _articleNumbers.clear();
    notifyListeners();
    await _save();
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(
        _rightsKey,
        _rightIds.map((e) => e.toString()).toList(),
      );
      await prefs.setStringList(_articlesKey, _articleNumbers.toList());
    } catch (_) {
      // Ignore persistence errors in restricted environments.
    }
  }
}
