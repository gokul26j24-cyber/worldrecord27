import 'package:flutter_test/flutter_test.dart';
import 'package:freedia/app.dart';
import 'package:freedia/providers/bookmarks_provider.dart';
import 'package:freedia/providers/settings_provider.dart';
import 'package:freedia/providers/user_progress_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await BookmarksStore.instance.clearAll();
    await UserProgressStore.instance.resetProgress();
    await UserProgressStore.instance.setUserName('Guest Learner');
    await SettingsStore.instance.setThemeMode(ThemeMode.system);
    await SettingsStore.instance.resetFontScale();
  });

  Future<void> scrollToAndExpect(
    WidgetTester tester,
    Finder target, {
    double delta = 300,
  }) async {
    if (target.evaluate().isEmpty) {
      final scrollable = find
          .byWidgetPredicate(
            (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
          )
          .first;
      await tester.scrollUntilVisible(
        target,
        delta,
        scrollable: scrollable,
        maxScrolls: 20,
      );
      await tester.pumpAndSettle();
    }
    expect(target, findsWidgets);
  }

  Future<void> scrollToAndTap(
    WidgetTester tester,
    Finder target, {
    double delta = 300,
  }) async {
    if (target.evaluate().isEmpty) {
      final scrollable = find
          .byWidgetPredicate(
            (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
          )
          .first;
      await tester.scrollUntilVisible(
        target,
        delta,
        scrollable: scrollable,
        maxScrolls: 20,
      );
      await tester.pumpAndSettle();
    }
    await tester.ensureVisible(target.first);
    await tester.pumpAndSettle();
    await tester.tap(target.first);
    await tester.pumpAndSettle();
  }

  testWidgets('Splash screen displays Freedia logo, name, and action buttons',
      (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    expect(find.text('Freedia'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Continue as Guest'), findsOneWidget);
  });

  testWidgets('Get Started opens WelcomeScreen explaining Freedia purpose',
      (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('OUR PURPOSE'), findsOneWidget);
    expect(find.text('Why Freedia?'), findsOneWidget);
    expect(find.text('Continue to Home'), findsOneWidget);

    await tester.tap(find.text('Continue to Home'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back!'), findsOneWidget);
    expect(find.text('DAILY LEARNING FACT'), findsOneWidget);
    expect(find.text('Learning Progress'), findsOneWidget);
  });

  testWidgets('Learn tab displays all six Fundamental Rights', (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Learn').last);
    await tester.pumpAndSettle();

    expect(find.text('6 Fundamental Rights'), findsOneWidget);
    expect(find.text('Right to Equality'), findsOneWidget);
    expect(find.text('In Daily Life'), findsWidgets);
    await scrollToAndExpect(tester, find.text('Right to Freedom'));
    await scrollToAndExpect(tester, find.text('Right against Exploitation'));
    await scrollToAndExpect(
      tester,
      find.text('Right to Freedom of Religion'),
    );
    await scrollToAndExpect(
      tester,
      find.text('Cultural and Educational Rights'),
    );
    await scrollToAndExpect(
      tester,
      find.text('Right to Constitutional Remedies'),
    );
  });

  testWidgets('Right to Equality opens Articles 14–18 educational screen',
      (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Learn').last);
    await tester.pumpAndSettle();

    await scrollToAndTap(tester, find.text('Right to Equality'));

    expect(find.text('ARTICLES 14–18'), findsOneWidget);
    await scrollToAndExpect(tester, find.text('Article 14'));
    await scrollToAndExpect(tester, find.text('Article 15'));
    await scrollToAndExpect(tester, find.text('Article 16'));
    await scrollToAndExpect(tester, find.text('Article 17'));
    await scrollToAndExpect(tester, find.text('Article 18'));
  });

  testWidgets('Right to Freedom opens Articles 19–22 educational screen',
      (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Learn').last);
    await tester.pumpAndSettle();

    await scrollToAndTap(tester, find.text('Right to Freedom'));

    expect(find.text('ARTICLES 19–22'), findsOneWidget);
    await scrollToAndExpect(tester, find.text('Article 19'));
    await scrollToAndExpect(tester, find.text('Article 21A'));
    await scrollToAndExpect(tester, find.text('Article 22'));
  });

  testWidgets(
      'Right against Exploitation opens Articles 23–24 educational screen',
      (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Learn').last);
    await tester.pumpAndSettle();

    await scrollToAndTap(tester, find.text('Right against Exploitation'));

    expect(find.text('ARTICLES 23–24'), findsOneWidget);
    await scrollToAndExpect(tester, find.text('Article 23'));
    await scrollToAndExpect(tester, find.text('Understanding Forced Labour'));
    await scrollToAndExpect(tester, find.text('Article 24'));
    await scrollToAndExpect(tester, find.text('Understanding Child Labour'));
  });

  testWidgets(
      'Right to Freedom of Religion opens Articles 25–28 educational screen',
      (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Learn').last);
    await tester.pumpAndSettle();

    await scrollToAndTap(tester, find.text('Right to Freedom of Religion'));

    expect(find.text('ARTICLES 25–28'), findsOneWidget);
    await scrollToAndExpect(tester, find.text('Article 25'));
    await scrollToAndExpect(tester, find.text('Article 26'));
    await scrollToAndExpect(tester, find.text('Article 27'));
    await scrollToAndExpect(tester, find.text('Article 28'));
  });

  testWidgets('Cultural and Educational Rights opens Articles 29–30 screen',
      (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Learn').last);
    await tester.pumpAndSettle();

    await scrollToAndTap(
      tester,
      find.text('Cultural and Educational Rights'),
    );

    expect(find.text('ARTICLES 29–30'), findsOneWidget);
    await scrollToAndExpect(tester, find.text('Article 29'));
    await scrollToAndExpect(
      tester,
      find.text('How Citizens Can Protect Language & Culture'),
    );
    await scrollToAndExpect(tester, find.text('Article 30'));
  });

  testWidgets(
      'Right to Constitutional Remedies opens Article 32 screen with writs',
      (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Learn').last);
    await tester.pumpAndSettle();

    await scrollToAndTap(
      tester,
      find.text('Right to Constitutional Remedies'),
    );

    expect(find.text('ARTICLE 32'), findsOneWidget);
    await scrollToAndExpect(tester, find.text('The 5 Writs Explained Simply'));
    await scrollToAndExpect(tester, find.text('Habeas Corpus'));
    await scrollToAndExpect(tester, find.text('Mandamus'));
    await scrollToAndExpect(tester, find.text('Prohibition'));
    await scrollToAndExpect(tester, find.text('Certiorari'));
    await scrollToAndExpect(tester, find.text('Quo Warranto'));
  });

  testWidgets('Duties tab displays all 11 Fundamental Duties under Article 51A',
      (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Duties').last);
    await tester.pumpAndSettle();

    expect(find.text('ARTICLE 51A · PART IV-A'), findsOneWidget);
    expect(find.text('11 Fundamental Duties'), findsOneWidget);
    await scrollToAndExpect(tester, find.text('51A(a)'));
    await scrollToAndExpect(tester, find.text('51A(k)'), delta: 350);
  });

  testWidgets('Articles tab lists Articles 12–35 and supports search',
      (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Articles').last);
    await tester.pumpAndSettle();

    expect(find.text('Part III · Articles 12–35'), findsOneWidget);
    await scrollToAndExpect(tester, find.text('Article 12'));

    await tester.enterText(find.byType(TextField), 'Article 32');
    await tester.pumpAndSettle();

    expect(find.text('Right to Constitutional Remedies'), findsOneWidget);
    expect(find.text('Article 12'), findsNothing);
  });

  testWidgets(
      'Home search bar instantly matches Rights, Duties, and Articles',
      (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Equality');
    await tester.pumpAndSettle();
    expect(find.textContaining('Fundamental Rights ('), findsOneWidget);
    expect(find.text('Right to Equality'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, '51A(g)');
    await tester.pumpAndSettle();
    expect(find.text('Fundamental Duties (1)'), findsOneWidget);
    expect(find.text('Protect the Environment & Wildlife'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Article 12');
    await tester.pumpAndSettle();
    expect(find.text('Articles 12–35 (1)'), findsOneWidget);
    expect(find.text('Definition of the State'), findsOneWidget);
  });

  testWidgets('Home dashboard displays Daily Learning Fact and cycles facts',
      (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    expect(find.text('DAILY LEARNING FACT'), findsOneWidget);
    expect(find.text('Next Fact'), findsOneWidget);

    await tester.tap(find.text('Next Fact'));
    await tester.pumpAndSettle();

    expect(find.text('DAILY LEARNING FACT'), findsOneWidget);
  });

  testWidgets(
      'Quiz tab runs interactive MCQ with 4 options and instant feedback',
      (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Quiz').last);
    await tester.pumpAndSettle();

    expect(find.text('Question 1 of 10'), findsOneWidget);
    expect(find.text('A'), findsOneWidget);
    expect(find.text('B'), findsOneWidget);
    expect(find.text('C'), findsOneWidget);
    expect(find.text('D'), findsOneWidget);

    await tester.tap(find.text('Article 14'));
    await tester.pumpAndSettle();

    await scrollToAndExpect(tester, find.text('Correct Answer!'));
    await scrollToAndTap(tester, find.text('Next Question'));

    expect(find.text('Question 2 of 10'), findsOneWidget);

    await tester.tap(find.text('Forced labour'));
    await tester.pumpAndSettle();

    await scrollToAndExpect(tester, find.text('Wrong Answer'));
    await scrollToAndExpect(
      tester,
      find.text('Correct answer: Untouchability'),
    );
  });

  testWidgets('Users can bookmark a Fundamental Right and view Saved Bookmarks',
      (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Saved Bookmarks'));
    await tester.pumpAndSettle();
    expect(find.text('No bookmarks yet'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await scrollToAndTap(tester, find.byTooltip('Save bookmark'));

    await tester.tap(find.byTooltip('Saved Bookmarks'));
    await tester.pumpAndSettle();
    expect(find.text('Saved Rights (1)'), findsOneWidget);
    expect(find.text('Right to Equality'), findsOneWidget);
  });

  testWidgets('Profile page displays user name, quiz score, and topics',
      (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Profile & Progress'), findsOneWidget);
    expect(find.text('Guest Learner'), findsOneWidget);
    expect(find.text('Quiz Score'), findsOneWidget);
    expect(find.text('Learning Information'), findsOneWidget);

    await tester.tap(find.byTooltip('Edit name'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Aarav');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Aarav'), findsOneWidget);

    await scrollToAndExpect(tester, find.textContaining('Completed Lessons ('));
    await scrollToAndExpect(tester, find.textContaining('Remaining Topics ('));
    await scrollToAndExpect(tester, find.text('Available Offline'));
    await scrollToAndExpect(tester, find.text('Refresh Offline Copy'));
  });

  testWidgets('Settings page switches Light/Dark theme and adjusts font size',
      (tester) async {
    await tester.pumpWidget(const FreediaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Profile'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Appearance'), findsOneWidget);
    expect(find.text('Light Theme'), findsOneWidget);
    expect(find.text('Dark Theme'), findsOneWidget);
    expect(find.text('Text Size'), findsOneWidget);

    await tester.tap(find.text('Dark Theme'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Light Theme'));
    await tester.pumpAndSettle();

    expect(find.text('Preview'), findsOneWidget);
  });
}
