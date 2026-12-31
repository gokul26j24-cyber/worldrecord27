import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/constitution_article.dart';
import '../models/constitutional_fact.dart';
import '../models/fundamental_duty.dart';
import '../models/fundamental_right.dart';

/// Persists Freedia's educational content locally using SharedPreferences (JSON)
/// so users can read all Rights, Duties, Articles, and Facts without internet.
class OfflineContentService extends ChangeNotifier {
  OfflineContentService._();

  static final OfflineContentService instance = OfflineContentService._();

  static const int _schemaVersion = 1;
  static const String _versionKey = 'offline_content_version';
  static const String _rightsJsonKey = 'offline_rights_json';
  static const String _dutiesJsonKey = 'offline_duties_json';
  static const String _articlesJsonKey = 'offline_articles_json';
  static const String _factsJsonKey = 'offline_facts_json';
  static const String _lastSyncedKey = 'offline_last_synced_iso';

  bool _isCached = false;
  DateTime? _lastSyncedAt;
  int _rightsCount = sixFundamentalRights.length;
  int _dutiesCount = elevenFundamentalDuties.length;
  int _articlesCount = importantArticles12To35.length;
  int _factsCount = constitutionalFacts.length;

  bool get isCached => _isCached;
  DateTime? get lastSyncedAt => _lastSyncedAt;
  int get rightsCount => _rightsCount;
  int get dutiesCount => _dutiesCount;
  int get articlesCount => _articlesCount;
  int get factsCount => _factsCount;

  /// Ensures all educational content is cached locally for offline access.
  Future<void> ensureCached() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedVersion = prefs.getInt(_versionKey) ?? 0;
      if (savedVersion >= _schemaVersion &&
          prefs.containsKey(_rightsJsonKey) &&
          prefs.containsKey(_dutiesJsonKey) &&
          prefs.containsKey(_articlesJsonKey) &&
          prefs.containsKey(_factsJsonKey)) {
        _hydrateCountsFromCache(prefs);
        _isCached = true;
        final iso = prefs.getString(_lastSyncedKey);
        _lastSyncedAt = iso != null ? DateTime.tryParse(iso) : null;
        notifyListeners();
        return;
      }
      await refreshCache();
    } catch (_) {
      // Built-in local constants remain fully readable offline even if plugin fails.
      _isCached = true;
      notifyListeners();
    }
  }

  /// Writes all educational data as JSON to local storage.
  Future<void> refreshCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final rightsJson = jsonEncode(
        sixFundamentalRights
            .map(
              (r) => {
                'id': r.id,
                'title': r.title,
                'articles': r.articles,
                'shortDescription': r.shortDescription,
                'keyThought': r.keyThought,
                'dailyLifeExamples': r.dailyLifeExamples,
              },
            )
            .toList(),
      );

      final dutiesJson = jsonEncode(
        elevenFundamentalDuties
            .map(
              (d) => {
                'clause': d.clause,
                'title': d.title,
                'explanation': d.explanation,
                'example': d.example,
              },
            )
            .toList(),
      );

      final articlesJson = jsonEncode(
        importantArticles12To35
            .map(
              (a) => {
                'number': a.number,
                'title': a.title,
                'category': a.category,
                'shortExplanation': a.shortExplanation,
              },
            )
            .toList(),
      );

      final factsJson = jsonEncode(
        constitutionalFacts
            .map(
              (f) => {
                'title': f.title,
                'fact': f.fact,
                'tag': f.tag,
              },
            )
            .toList(),
      );

      final now = DateTime.now();
      await prefs.setString(_rightsJsonKey, rightsJson);
      await prefs.setString(_dutiesJsonKey, dutiesJson);
      await prefs.setString(_articlesJsonKey, articlesJson);
      await prefs.setString(_factsJsonKey, factsJson);
      await prefs.setInt(_versionKey, _schemaVersion);
      await prefs.setString(_lastSyncedKey, now.toIso8601String());

      _rightsCount = sixFundamentalRights.length;
      _dutiesCount = elevenFundamentalDuties.length;
      _articlesCount = importantArticles12To35.length;
      _factsCount = constitutionalFacts.length;
      _lastSyncedAt = now;
      _isCached = true;
      notifyListeners();
    } catch (_) {
      _isCached = true;
      notifyListeners();
    }
  }

  void _hydrateCountsFromCache(SharedPreferences prefs) {
    final rights = prefs.getString(_rightsJsonKey);
    final duties = prefs.getString(_dutiesJsonKey);
    final articles = prefs.getString(_articlesJsonKey);
    final facts = prefs.getString(_factsJsonKey);

    if (rights != null) {
      _rightsCount = (jsonDecode(rights) as List<dynamic>).length;
    }
    if (duties != null) {
      _dutiesCount = (jsonDecode(duties) as List<dynamic>).length;
    }
    if (articles != null) {
      _articlesCount = (jsonDecode(articles) as List<dynamic>).length;
    }
    if (facts != null) {
      _factsCount = (jsonDecode(facts) as List<dynamic>).length;
    }
  }
}
