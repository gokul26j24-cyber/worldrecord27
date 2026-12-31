import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../providers/settings_provider.dart';

/// Settings screen for Light/Dark/System theme and readable font-size adjustment.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final store = SettingsStore.instance;

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final scalePercent = (store.fontScale * 100).round();

        return Scaffold(
          appBar: AppBar(
            title: Text('Settings', style: theme.textTheme.titleLarge),
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
              children: [
                // Theme Mode Section
                Text('Appearance', style: theme.textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(
                  'Choose Light, Dark, or match your device theme.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      children: [
                        _ThemeOptionTile(
                          icon: Icons.brightness_auto_rounded,
                          title: 'System Default',
                          subtitle: 'Follows your device light/dark setting',
                          isSelected: store.themeMode == ThemeMode.system,
                          onTap: () => store.setThemeMode(ThemeMode.system),
                        ),
                        Divider(height: 16, color: colors.outline),
                        _ThemeOptionTile(
                          icon: Icons.light_mode_rounded,
                          title: 'Light Theme',
                          subtitle: 'Clean white, blue, and light grey look',
                          isSelected: store.themeMode == ThemeMode.light,
                          onTap: () => store.setThemeMode(ThemeMode.light),
                        ),
                        Divider(height: 16, color: colors.outline),
                        _ThemeOptionTile(
                          icon: Icons.dark_mode_rounded,
                          title: 'Dark Theme',
                          subtitle: 'Easy on the eyes in low light',
                          isSelected: store.themeMode == ThemeMode.dark,
                          onTap: () => store.setThemeMode(ThemeMode.dark),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Font Size Adjustment Section
                Text('Text Size', style: theme.textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(
                  'Adjust reading size across all articles, rights, and duties.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              store.fontSizeLabel,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: colors.primaryContainer,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '$scalePercent%',
                                style: TextStyle(
                                  color: colors.primary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Text(
                              'A',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Expanded(
                              child: Slider(
                                value: store.fontScale,
                                min: SettingsStore.minFontScale,
                                max: SettingsStore.maxFontScale,
                                divisions: 9,
                                label: '$scalePercent%',
                                onChanged: (value) =>
                                    store.setFontScale(value),
                              ),
                            ),
                            const Text(
                              'A',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: colors.primaryContainer.withValues(alpha: 0.45),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: colors.primary.withValues(alpha: 0.16),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Preview',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: colors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Article 14 guarantees equality before the law for every citizen in India.',
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton.icon(
                            onPressed: store.resetFontScale,
                            icon: const Icon(Icons.restore_rounded, size: 18),
                            label: const Text('Reset to Normal'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // About Card
                Text('About', style: theme.textTheme.titleLarge),
                const SizedBox(height: 10),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: colors.primaryContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.auto_awesome_rounded,
                            color: colors.primary,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppConstants.appName,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                'Version 1.0.0 · Offline-first learning app',
                                style: theme.textTheme.labelMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ThemeOptionTile extends StatelessWidget {
  const _ThemeOptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isSelected
                    ? colors.primary
                    : colors.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isSelected ? colors.onPrimary : colors.primary,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(subtitle, style: theme.textTheme.labelMedium),
                ],
              ),
            ),
            Icon(
              isSelected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              color: isSelected ? colors.primary : colors.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
