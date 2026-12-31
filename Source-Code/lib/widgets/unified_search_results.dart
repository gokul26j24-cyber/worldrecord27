import 'package:material_ui/material_ui.dart';

import '../models/constitution_article.dart';
import '../models/fundamental_duty.dart';
import '../models/fundamental_right.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';

/// Displays instant, unified search results across Fundamental Rights,
/// Fundamental Duties (Article 51A), and Constitutional Articles (12–35).
class UnifiedSearchResults extends StatefulWidget {
  const UnifiedSearchResults({
    super.key,
    required this.query,
    required this.onOpenDutiesTab,
    required this.onOpenArticlesTab,
  });

  final String query;
  final VoidCallback onOpenDutiesTab;
  final VoidCallback onOpenArticlesTab;

  @override
  State<UnifiedSearchResults> createState() => _UnifiedSearchResultsState();
}

class _UnifiedSearchResultsState extends State<UnifiedSearchResults> {
  String _scope = 'All';

  static const List<String> _scopes = ['All', 'Rights', 'Duties', 'Articles'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final normalized = widget.query.trim().toLowerCase();

    final matchedRights = (_scope == 'All' || _scope == 'Rights')
        ? sixFundamentalRights.where((r) {
            return r.title.toLowerCase().contains(normalized) ||
                r.articles.toLowerCase().contains(normalized) ||
                r.shortDescription.toLowerCase().contains(normalized) ||
                r.keyThought.toLowerCase().contains(normalized) ||
                r.dailyLifeExamples
                    .any((e) => e.toLowerCase().contains(normalized));
          }).toList()
        : <FundamentalRight>[];

    final matchedDuties = (_scope == 'All' || _scope == 'Duties')
        ? elevenFundamentalDuties.where((d) {
            return d.clause.toLowerCase().contains(normalized) ||
                d.title.toLowerCase().contains(normalized) ||
                d.explanation.toLowerCase().contains(normalized) ||
                d.example.toLowerCase().contains(normalized);
          }).toList()
        : <FundamentalDuty>[];

    final matchedArticles = (_scope == 'All' || _scope == 'Articles')
        ? importantArticles12To35.where((a) {
            return a.number.toLowerCase().contains(normalized) ||
                a.title.toLowerCase().contains(normalized) ||
                a.category.toLowerCase().contains(normalized) ||
                a.shortExplanation.toLowerCase().contains(normalized);
          }).toList()
        : <ConstitutionArticle>[];

    final totalCount =
        matchedRights.length + matchedDuties.length + matchedArticles.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Scope filter chips
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _scopes.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final scope = _scopes[index];
              final isSelected = scope == _scope;
              return ChoiceChip(
                label: Text(scope),
                selected: isSelected,
                selectedColor: colors.primary,
                backgroundColor: colors.surface,
                labelStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? AppColors.white : colors.onSurface,
                ),
                side: BorderSide(
                  color: isSelected ? colors.primary : colors.outline,
                ),
                onSelected: (_) => setState(() => _scope = scope),
              );
            },
          ),
        ),
        const SizedBox(height: 12),

        // Total count label
        Text(
          '$totalCount ${totalCount == 1 ? 'result' : 'results'} for "${widget.query.trim()}"',
          style: theme.textTheme.labelMedium,
        ),
        const SizedBox(height: 12),

        if (totalCount == 0)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Icon(
                    Icons.search_off_rounded,
                    size: 36,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'No matching rights, duties, or articles found.',
                    style: theme.textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),

        // Rights results
        if (matchedRights.isNotEmpty) ...[
          _GroupHeader(
            icon: Icons.balance_rounded,
            label: 'Fundamental Rights (${matchedRights.length})',
          ),
          const SizedBox(height: 8),
          for (final right in matchedRights) ...[
            _SearchResultTile(
              badge: right.articles,
              title: right.title,
              subtitle: right.shortDescription,
              icon: right.icon,
              onTap: () => _openRight(context, right.id),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 10),
        ],

        // Duties results
        if (matchedDuties.isNotEmpty) ...[
          _GroupHeader(
            icon: Icons.assignment_rounded,
            label: 'Fundamental Duties (${matchedDuties.length})',
          ),
          const SizedBox(height: 8),
          for (final duty in matchedDuties) ...[
            _SearchResultTile(
              badge: duty.clause,
              title: duty.title,
              subtitle: duty.explanation,
              icon: duty.icon,
              onTap: widget.onOpenDutiesTab,
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 10),
        ],

        // Articles results
        if (matchedArticles.isNotEmpty) ...[
          _GroupHeader(
            icon: Icons.article_rounded,
            label: 'Articles 12–35 (${matchedArticles.length})',
          ),
          const SizedBox(height: 8),
          for (final article in matchedArticles) ...[
            _SearchResultTile(
              badge: article.number,
              title: article.title,
              subtitle: article.shortExplanation,
              icon: Icons.article_outlined,
              onTap: widget.onOpenArticlesTab,
            ),
            const SizedBox(height: 10),
          ],
        ],
      ],
    );
  }

  void _openRight(BuildContext context, int id) {
    final route = switch (id) {
      1 => AppRoutes.rightToEquality,
      2 => AppRoutes.rightToFreedom,
      3 => AppRoutes.rightAgainstExploitation,
      4 => AppRoutes.rightToReligion,
      5 => AppRoutes.culturalRights,
      6 => AppRoutes.constitutionalRemedies,
      _ => null,
    };
    if (route != null) {
      Navigator.of(context).pushNamed(route);
    }
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      children: [
        Icon(icon, size: 18, color: colors.primary),
        const SizedBox(width: 8),
        Text(
          label,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _SearchResultTile extends StatelessWidget {
  const _SearchResultTile({
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String badge;
  final String title;
  final String subtitle;
  final IconData icon;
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: colors.primary, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: colors.primary,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        badge,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textMuted,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
