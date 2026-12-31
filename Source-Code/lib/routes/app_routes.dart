import 'package:material_ui/material_ui.dart';

import '../screens/articles_directory_screen.dart';
import '../screens/bookmarks_screen.dart';
import '../screens/constitutional_remedies_screen.dart';
import '../screens/cultural_rights_screen.dart';
import '../screens/fundamental_duties_screen.dart';
import '../screens/home_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/quiz_screen.dart';
import '../screens/right_against_exploitation_screen.dart';
import '../screens/right_to_equality_screen.dart';
import '../screens/right_to_freedom_screen.dart';
import '../screens/right_to_religion_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/splash_screen.dart';
import '../screens/welcome_screen.dart';

abstract final class AppRoutes {
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String home = '/home';
  static const String rightToEquality = '/right-to-equality';
  static const String rightToFreedom = '/right-to-freedom';
  static const String rightAgainstExploitation = '/right-against-exploitation';
  static const String rightToReligion = '/right-to-religion';
  static const String culturalRights = '/cultural-rights';
  static const String constitutionalRemedies = '/constitutional-remedies';
  static const String fundamentalDuties = '/fundamental-duties';
  static const String articlesDirectory = '/articles-directory';
  static const String quiz = '/quiz';
  static const String bookmarks = '/bookmarks';
  static const String profile = '/profile';
  static const String settings = '/settings';

  static Map<String, WidgetBuilder> get routes => {
        splash: (_) => const SplashScreen(),
        welcome: (_) => const WelcomeScreen(),
        home: (_) => const HomeScreen(),
        rightToEquality: (_) => const RightToEqualityScreen(),
        rightToFreedom: (_) => const RightToFreedomScreen(),
        rightAgainstExploitation: (_) =>
            const RightAgainstExploitationScreen(),
        rightToReligion: (_) => const RightToReligionScreen(),
        culturalRights: (_) => const CulturalRightsScreen(),
        constitutionalRemedies: (_) => const ConstitutionalRemediesScreen(),
        fundamentalDuties: (_) => const FundamentalDutiesScreen(),
        articlesDirectory: (_) => const ArticlesDirectoryScreen(),
        quiz: (_) => const QuizScreen(),
        bookmarks: (_) => const BookmarksScreen(),
        profile: (_) => const ProfileScreen(),
        settings: (_) => const SettingsScreen(),
      };
}
