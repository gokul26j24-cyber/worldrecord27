import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Stores user display preferences: theme mode (light/dark/system) and font scale.
class SettingsStore extends ChangeNotifier {
  SettingsStore._();

  static final SettingsStore instance = SettingsStore._();

  static const String _themeModeKey = 'app_theme_mode';
  static const String _fontScaleKey = 'app_font_scale';

  static const double minFontScale = 0.85;
  static const double defaultFontScale = 1.0;
  static const double maxFontScale = 1.30;

  ThemeMode _themeMode = ThemeMode.system;
  double _fontScale = defaultFontScale;

  ThemeMode get themeMode => _themeMode;
  double get fontScale => _fontScale;

  String get fontSizeLabel {
    if (_fontScale <= 0.90) return 'Small';
    if (_fontScale <= 1.05) return 'Normal';
    if (_fontScale <= 1.20) return 'Large';
    return 'Extra Large';
  }

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedTheme = prefs.getString(_themeModeKey);
      _themeMode = switch (savedTheme) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };
      final savedScale = prefs.getDouble(_fontScaleKey) ?? defaultFontScale;
      _fontScale = savedScale.clamp(minFontScale, maxFontScale);
      notifyListeners();
    } catch (_) {
      // Keep defaults if storage is unavailable.
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    await _save();
  }

  Future<void> setFontScale(double scale) async {
    final clamped = scale.clamp(minFontScale, maxFontScale);
    if (_fontScale == clamped) return;
    _fontScale = clamped;
    notifyListeners();
    await _save();
  }

  Future<void> resetFontScale() async {
    await setFontScale(defaultFontScale);
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final themeValue = switch (_themeMode) {
        ThemeMode.light => 'light',
        ThemeMode.dark => 'dark',
        ThemeMode.system => 'system',
      };
      await prefs.setString(_themeModeKey, themeValue);
      await prefs.setDouble(_fontScaleKey, _fontScale);
    } catch (_) {
      // Ignore persistence errors in restricted environments.
    }
  }
}
