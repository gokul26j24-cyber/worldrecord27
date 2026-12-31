import 'package:material_ui/material_ui.dart';

import '../providers/bookmarks_provider.dart';
import '../providers/user_progress_provider.dart';
import '../routes/app_routes.dart';
import '../services/offline_content_service.dart';
import '../theme/app_colors.dart';

/// Displays the user's name, quiz scores, completed topics, and learning info.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final progressStore = UserProgressStore.instance;
    final bookmarksStore = BookmarksStore.instance;
    final offlineService = OfflineContentService.instance;

    return ListenableBuilder(
      listenable:
          Listenable.merge([progressStore, bookmarksStore, offlineService]),
      builder: (context, _) {
        final percent = (progressStore.completionRatio * 100).round();
        final completedTopicsList = allLearningTopics
            .where((t) => progressStore.isTopicCompleted(t.id))
            .toList();
        final remainingTopicsList = allLearningTopics
            .where((t) => !progressStore.isTopicCompleted(t.id))
            .toList();

        return Scaffold(
          appBar: AppBar(
            title: Text('Profile & Progress', style: theme.textTheme.titleLarge),
            actions: [
              IconButton(
                tooltip: 'Settings',
                icon: const Icon(Icons.settings_outlined),
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.settings),
              ),
              IconButton(
                tooltip: 'Edit name',
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => _showEditNameDialog(context, progressStore),
              ),
              const SizedBox(width: 4),
            ],
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
              children: [
                // User Header Card
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, AppColors.primaryNavy],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.22),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.person_rounded,
                          color: AppColors.white,
                          size: 34,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              progressStore.userName,
                              style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Freedia Constitution Learner',
                              style: TextStyle(
                                color: AppColors.white.withValues(alpha: 0.88),
                                fontSize: 13.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Change user name',
                        onPressed: () =>
                            _showEditNameDialog(context, progressStore),
                        icon: const Icon(
                          Icons.edit_rounded,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Quiz Performance Summary
                Text('Quiz Score', style: theme.textTheme.titleLarge),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _ProfileStatTile(
                        icon: Icons.emoji_events_outlined,
                        value:
                            '${progressStore.bestScore}/${progressStore.totalQuestions}',
                        label: 'Best Score',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _ProfileStatTile(
                        icon: Icons.percent_rounded,
                        value: '${progressStore.bestPercentage}%',
                        label: 'Accuracy',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _ProfileStatTile(
                        icon: Icons.quiz_outlined,
                        value: '${progressStore.quizzesTaken}',
                        label: 'Attempts',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Learning Information Card
                Text('Learning Information', style: theme.textTheme.titleLarge),
                const SizedBox(height: 10),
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
                              'Overall Progress',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '$percent%',
                              style: TextStyle(
                                color: colors.primary,
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: progressStore.completionRatio,
                            minHeight: 8,
                            backgroundColor: colors.outline,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(colors.primary),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${progressStore.completedCount} of ${progressStore.totalTopics} topics completed',
                              style: theme.textTheme.bodyMedium,
                            ),
                            TextButton.icon(
                              onPressed: () => Navigator.of(context)
                                  .pushNamed(AppRoutes.bookmarks),
                              icon: const Icon(Icons.bookmark_rounded, size: 16),
                              label: Text('${bookmarksStore.totalCount} Saved'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Completed Lessons & Remaining Topics Breakdown
                Text(
                  'Completed Lessons (${completedTopicsList.length})',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'Lessons you have explored so far.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 10),
                if (completedTopicsList.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'No lessons completed yet. Tap any remaining topic below to begin!',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  )
                else
                  for (final topic in completedTopicsList) ...[
                    _TopicStatusTile(
                      topic: topic,
                      isCompleted: true,
                      onTap: () => _openTopic(context, topic.id),
                    ),
                    const SizedBox(height: 10),
                  ],
                const SizedBox(height: 20),

                Text(
                  'Remaining Topics (${remainingTopicsList.length})',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'Open any topic to mark it completed.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 10),
                if (remainingTopicsList.isEmpty)
                  Card(
                    color: const Color(0xFFECFDF5),
                    child: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Icon(
                            Icons.emoji_events_rounded,
                            color: Color(0xFF059669),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Awesome! You have completed every topic in Freedia.',
                              style: TextStyle(
                                color: Color(0xFF065F46),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  for (final topic in remainingTopicsList) ...[
                    _TopicStatusTile(
                      topic: topic,
                      isCompleted: false,
                      onTap: () => _openTopic(context, topic.id),
                    ),
                    const SizedBox(height: 10),
                  ],
                const SizedBox(height: 12),

                // Settings shortcut card
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () =>
                        Navigator.of(context).pushNamed(AppRoutes.settings),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: colors.primaryContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.tune_rounded,
                              color: colors.primary,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Theme & Font Size Settings',
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  'Switch Light/Dark mode and adjust text size',
                                  style: theme.textTheme.labelMedium,
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right_rounded,
                            color: AppColors.textMuted,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Offline Storage Status Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: const Color(0xFFECFDF5),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.offline_pin_rounded,
                                color: Color(0xFF059669),
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Available Offline',
                                    style:
                                        theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    '${offlineService.rightsCount} Rights · ${offlineService.dutiesCount} Duties · ${offlineService.articlesCount} Articles · ${offlineService.factsCount} Facts',
                                    style: theme.textTheme.labelMedium,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'All educational content is saved locally on your device so you can read anytime without internet access.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextButton.icon(
                          onPressed: () => offlineService.refreshCache(),
                          icon: const Icon(Icons.sync_rounded, size: 18),
                          label: const Text('Refresh Offline Copy'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Reset Progress Button
                OutlinedButton.icon(
                  onPressed: () => progressStore.resetProgress(),
                  icon: const Icon(Icons.restart_alt_rounded, size: 18),
                  label: const Text('Reset Learning Progress'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openTopic(BuildContext context, String topicId) {
    UserProgressStore.instance.markTopicCompleted(topicId);
    final route = switch (topicId) {
      'equality' => AppRoutes.rightToEquality,
      'freedom' => AppRoutes.rightToFreedom,
      'exploitation' => AppRoutes.rightAgainstExploitation,
      'religion' => AppRoutes.rightToReligion,
      'cultural' => AppRoutes.culturalRights,
      'remedies' => AppRoutes.constitutionalRemedies,
      'duties' => AppRoutes.fundamentalDuties,
      'articles' => AppRoutes.articlesDirectory,
      _ => null,
    };
    if (route != null) {
      Navigator.of(context).pushNamed(route);
    }
  }

  Future<void> _showEditNameDialog(
    BuildContext context,
    UserProgressStore store,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (_) => _EditNameDialog(store: store),
    );
  }
}

class _EditNameDialog extends StatefulWidget {
  const _EditNameDialog({required this.store});

  final UserProgressStore store;

  @override
  State<_EditNameDialog> createState() => _EditNameDialogState();
}

class _EditNameDialogState extends State<_EditNameDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.store.userName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Your Name'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        decoration: const InputDecoration(
          hintText: 'Enter your name',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            widget.store.setUserName(_controller.text);
            Navigator.of(context).pop();
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}

class _ProfileStatTile extends StatelessWidget {
  const _ProfileStatTile({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        child: Column(
          children: [
            Icon(icon, color: colors.primary, size: 22),
            const SizedBox(height: 8),
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(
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

class _TopicStatusTile extends StatelessWidget {
  const _TopicStatusTile({
    required this.topic,
    required this.isCompleted,
    required this.onTap,
  });

  final LearningTopic topic;
  final bool isCompleted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? const Color(0xFFECFDF5)
                      : colors.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  topic.icon,
                  color: isCompleted
                      ? const Color(0xFF059669)
                      : colors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      topic.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      topic.subtitle,
                      style: theme.textTheme.labelMedium,
                    ),
                  ],
                ),
              ),
              Icon(
                isCompleted
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: isCompleted
                    ? const Color(0xFF059669)
                    : AppColors.textMuted,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
