import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/fundamental_right.dart';
import '../providers/bookmarks_provider.dart';
import '../providers/user_progress_provider.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';
import '../widgets/daily_learning_card.dart';
import '../widgets/fundamental_right_card.dart';
import '../widgets/learning_progress_card.dart';
import '../widgets/stat_tile.dart';
import '../widgets/unified_search_results.dart';
import 'articles_directory_screen.dart';
import 'fundamental_duties_screen.dart';
import 'learn_screen.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const int _homeTab = 0;
  static const int _learnTab = 1;
  static const int _dutiesTab = 2;
  static const int _articlesTab = 3;
  static const int _quizTab = 4;

  int _selectedIndex = _homeTab;

  void _navigateTo(int index) {
    if (index == _dutiesTab) {
      UserProgressStore.instance.markTopicCompleted('duties');
    } else if (index == _articlesTab) {
      UserProgressStore.instance.markTopicCompleted('articles');
    }
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      _DashboardView(onNavigate: _navigateTo),
      const LearnScreen(),
      const FundamentalDutiesScreen(),
      const ArticlesDirectoryScreen(),
      const QuizScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Theme.of(context).colorScheme.outline),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _navigateTo,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book_rounded),
              label: 'Learn',
            ),
            NavigationDestination(
              icon: Icon(Icons.assignment_outlined),
              selectedIcon: Icon(Icons.assignment_rounded),
              label: 'Duties',
            ),
            NavigationDestination(
              icon: Icon(Icons.article_outlined),
              selectedIcon: Icon(Icons.article_rounded),
              label: 'Articles',
            ),
            NavigationDestination(
              icon: Icon(Icons.quiz_outlined),
              selectedIcon: Icon(Icons.quiz_rounded),
              label: 'Quiz',
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLink {
  const _SectionLink({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.tabIndex,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final int tabIndex;
}

class _DashboardView extends StatefulWidget {
  const _DashboardView({required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  State<_DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<_DashboardView> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  static const List<_SectionLink> _sections = [
    _SectionLink(
      icon: Icons.menu_book_rounded,
      title: 'Learn',
      subtitle: '6 Fundamental Rights',
      tabIndex: _HomeScreenState._learnTab,
    ),
    _SectionLink(
      icon: Icons.assignment_rounded,
      title: 'Duties (51A)',
      subtitle: '11 Fundamental Duties',
      tabIndex: _HomeScreenState._dutiesTab,
    ),
    _SectionLink(
      icon: Icons.article_rounded,
      title: 'Articles 12–35',
      subtitle: 'Searchable list',
      tabIndex: _HomeScreenState._articlesTab,
    ),
    _SectionLink(
      icon: Icons.quiz_rounded,
      title: 'MCQ Quiz',
      subtitle: '10 practice questions',
      tabIndex: _HomeScreenState._quizTab,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final hasQuery = _query.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.auto_awesome_rounded,
                color: AppColors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            Text(AppConstants.appName, style: theme.textTheme.titleLarge),
          ],
        ),
        actions: [
          ListenableBuilder(
            listenable: BookmarksStore.instance,
            builder: (context, _) {
              final count = BookmarksStore.instance.totalCount;
              return IconButton(
                tooltip: 'Saved Bookmarks',
                icon: Badge(
                  isLabelVisible: count > 0,
                  label: Text('$count'),
                  child: const Icon(Icons.bookmark_outline_rounded),
                ),
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.bookmarks),
              );
            },
          ),
          IconButton(
            tooltip: 'Articles 12–35',
            icon: const Icon(Icons.article_outlined),
            onPressed: () => widget.onNavigate(_HomeScreenState._articlesTab),
          ),
          IconButton(
            tooltip: 'Profile',
            icon: const Icon(Icons.person_outline_rounded),
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.profile),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          children: [
            // Welcome Text
            Text(
              'Welcome back!',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Explore and understand your six Fundamental Rights.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),

            // Search Bar (searches Rights, Duties & Articles instantly)
            TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search rights, duties (51A), or articles (12–35)...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: hasQuery
                    ? IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 20),

            if (hasQuery)
              UnifiedSearchResults(
                query: _query,
                onOpenDutiesTab: () =>
                    widget.onNavigate(_HomeScreenState._dutiesTab),
                onOpenArticlesTab: () =>
                    widget.onNavigate(_HomeScreenState._articlesTab),
              )
            else ...[
              // Daily Learning Card (1 constitutional fact per day)
              const DailyLearningCard(),
              const SizedBox(height: 18),

              // Learning Progress Tracker (Completed vs Remaining)
              const LearningProgressCard(),
              const SizedBox(height: 20),

              // Quick Stats
              const Row(
                children: [
                  Expanded(
                    child: StatTile(
                      icon: Icons.balance_rounded,
                      value: '6',
                      label: 'Fundamental Rights',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: StatTile(
                      icon: Icons.assignment_rounded,
                      value: '11',
                      label: 'Fundamental Duties',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Important Sections Navigation
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Important Sections', style: theme.textTheme.titleLarge),
                  TextButton(
                    onPressed: () =>
                        widget.onNavigate(_HomeScreenState._dutiesTab),
                    child: const Text('View duties'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _sections.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.35,
                ),
                itemBuilder: (context, index) {
                  final section = _sections[index];
                  return _QuickNavCard(
                    icon: section.icon,
                    title: section.title,
                    subtitle: section.subtitle,
                    onTap: () => widget.onNavigate(section.tabIndex),
                  );
                },
              ),
              const SizedBox(height: 26),

              // Learn Section — All Six Fundamental Rights
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Fundamental Rights', style: theme.textTheme.titleLarge),
                  TextButton(
                    onPressed: () =>
                        widget.onNavigate(_HomeScreenState._learnTab),
                    child: const Text('View all'),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Tap any card to read its summary and key thought.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              for (final right in sixFundamentalRights) ...[
                FundamentalRightCard(right: right),
                const SizedBox(height: 14),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _QuickNavCard extends StatelessWidget {
  const _QuickNavCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: colors.primary, size: 22),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: theme.textTheme.labelMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
