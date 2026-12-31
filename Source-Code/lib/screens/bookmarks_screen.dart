import 'package:material_ui/material_ui.dart';

import '../models/constitution_article.dart';
import '../models/fundamental_right.dart';
import '../providers/bookmarks_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/fundamental_right_card.dart';

/// Separate page displaying all bookmarked Fundamental Rights and Articles.
class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final store = BookmarksStore.instance;

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final savedRights = sixFundamentalRights
            .where((r) => store.isRightBookmarked(r.id))
            .toList();
        final savedArticles = importantArticles12To35
            .where((a) => store.isArticleBookmarked(a.number))
            .toList();
        final isEmpty = savedRights.isEmpty && savedArticles.isEmpty;

        return Scaffold(
          appBar: AppBar(
            title: Text('Saved Bookmarks', style: theme.textTheme.titleLarge),
            actions: [
              if (!isEmpty)
                TextButton(
                  onPressed: () => store.clearAll(),
                  child: const Text('Clear all'),
                ),
            ],
          ),
          body: SafeArea(
            child: isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 36,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 68,
                                height: 68,
                                decoration: BoxDecoration(
                                  color: colors.primaryContainer,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.bookmark_border_rounded,
                                  color: colors.primary,
                                  size: 32,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No bookmarks yet',
                                style: theme.textTheme.titleLarge,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Tap the bookmark icon on any Fundamental Right or Article 12–35 to save it here for quick reading.',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
                    children: [
                      if (savedRights.isNotEmpty) ...[
                        Row(
                          children: [
                            Icon(
                              Icons.balance_rounded,
                              size: 18,
                              color: colors.primary,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Saved Rights (${savedRights.length})',
                              style: theme.textTheme.titleLarge,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        for (final right in savedRights) ...[
                          FundamentalRightCard(right: right),
                          const SizedBox(height: 14),
                        ],
                      ],
                      if (savedArticles.isNotEmpty) ...[
                        if (savedRights.isNotEmpty) const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(
                              Icons.article_rounded,
                              size: 18,
                              color: colors.primary,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Saved Articles (${savedArticles.length})',
                              style: theme.textTheme.titleLarge,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        for (final article in savedArticles) ...[
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: colors.primary,
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          article.number,
                                          style: const TextStyle(
                                            color: AppColors.white,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: colors.primaryContainer,
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          article.category,
                                          style: TextStyle(
                                            color: colors.primary,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      const Spacer(),
                                      IconButton(
                                        tooltip: 'Remove bookmark',
                                        icon: Icon(
                                          Icons.bookmark_rounded,
                                          color: colors.primary,
                                        ),
                                        onPressed: () =>
                                            store.toggleArticle(article.number),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    article.title,
                                    style:
                                        theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    article.shortExplanation,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                      ],
                    ],
                  ),
          ),
        );
      },
    );
  }
}
