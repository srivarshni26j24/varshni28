import 'package:benivo/app.dart';
import 'package:benivo/core/routes/app_routes.dart';
import 'package:benivo/core/services/local_storage_service.dart';
import 'package:benivo/data/models/application_record.dart';
import 'package:benivo/data/repositories/service_repository.dart';
import 'package:benivo/shared/widgets/benivo_logo.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ServiceRepository', () {
    final repo = ServiceRepository();

    test('loads all 7 core scheme categories with services', () {
      final categories = repo.getCategories();
      final ids = categories.map((c) => c.id).toSet();
      expect(
        ids,
        containsAll([
          'education',
          'agriculture',
          'healthcare',
          'employment',
          'women-empowerment',
          'housing',
          'financial-assistance',
        ]),
      );
      expect(repo.getAllServices(), isNotEmpty);
      expect(repo.getPopularServices(), isNotEmpty);

      for (final category in categories) {
        expect(category.description, isNotEmpty);
        expect(repo.searchServices(categoryId: category.id), isNotEmpty);
      }
    });

    test('filters services by query and category', () {
      final passport = repo.searchServices(query: 'passport');
      expect(passport, isNotEmpty);
      expect(passport.first.id, 'passport-renewal');

      final education = repo.searchServices(categoryId: 'education');
      expect(education, isNotEmpty);
      expect(
        education.every((service) => service.categoryId == 'education'),
        isTrue,
      );
    });
  });

  group('ApplicationRecord', () {
    test('calculates progress and round-trips JSON', () {
      final record = ApplicationRecord(
        id: 'rec-1',
        serviceId: 'passport-renewal',
        startedAt: DateTime(2026, 12, 24),
        checkedDocumentIds: const ['doc-old-passport'],
        completedStepOrders: const [1],
        status: ApplicationStatus.preparing,
        notes: 'Appointment booked',
      );

      expect(
        record.calculateProgress(totalDocuments: 2, totalSteps: 2),
        closeTo(0.5, 0.001),
      );

      final restored = ApplicationRecord.fromJson(record.toJson());
      expect(restored.id, record.id);
      expect(restored.serviceId, record.serviceId);
      expect(restored.checkedDocumentIds, record.checkedDocumentIds);
      expect(restored.completedStepOrders, record.completedStepOrders);
      expect(restored.status, ApplicationStatus.preparing);
      expect(restored.notes, 'Appointment booked');
    });
  });

  group('BenivoApp navigation', () {
    testWidgets(
        'splash screen shows logo, name, tagline and navigates to welcome screen',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      final storage = await LocalStorageService.init();

      await tester.pumpWidget(
        BenivoApp(
          storage: storage,
          initialRoute: AppRoutes.splash,
        ),
      );
      await tester.pump(const Duration(milliseconds: 1200));

      expect(find.byType(BenivoLogo), findsOneWidget);
      expect(find.text('BENIVO'), findsOneWidget);
      expect(find.text('Government services Made Simple'), findsOneWidget);
      expect(find.byType(LinearProgressIndicator), findsOneWidget);

      // Advance past the 2.4s loading animation + 300ms fade transition
      await tester.pump(const Duration(milliseconds: 1500));
      await tester.pumpAndSettle();

      expect(find.text('Welcome to BENIVO'), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);
      expect(find.text('Explore as Guest'), findsOneWidget);
    });

    testWidgets(
        'welcome screen explains BENIVO in simple language and opens home as guest',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      final storage = await LocalStorageService.init();

      await tester.pumpWidget(
        BenivoApp(
          storage: storage,
          initialRoute: AppRoutes.welcome,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Welcome to BENIVO'), findsOneWidget);
      expect(find.text('Government Schemes'), findsOneWidget);
      expect(find.text('Step-by-Step Procedures'), findsOneWidget);
      expect(find.text('Public Services'), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);

      await tester.ensureVisible(find.text('Explore as Guest'));
      await tester.tap(find.text('Explore as Guest'));
      await tester.pumpAndSettle();

      expect(find.text('Hello, Guest!'), findsOneWidget);
      expect(storage.getBool('benivo_guest_mode'), isTrue);
    });

    testWidgets(
        'onboarding walks through 3 screens with Skip, Next, and Continue',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      final storage = await LocalStorageService.init();

      await tester.pumpWidget(
        BenivoApp(
          storage: storage,
          initialRoute: AppRoutes.onboarding,
        ),
      );
      await tester.pumpAndSettle();

      // Screen 1: Scheme Information
      expect(find.text('Skip'), findsOneWidget);
      expect(find.text('Next'), findsOneWidget);
      expect(find.textContaining('Understand Schemes'), findsOneWidget);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      // Screen 2: Step-by-Step Procedures
      expect(find.text('Skip'), findsOneWidget);
      expect(find.text('Next'), findsOneWidget);
      expect(find.textContaining('Follow Simple'), findsOneWidget);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      // Screen 3: Learning through examples & quizzes
      expect(find.text('Skip'), findsOneWidget);
      expect(find.text('Continue'), findsOneWidget);
      expect(find.textContaining('Learn with Examples'), findsOneWidget);

      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.text('Welcome back!'), findsOneWidget);
      expect(storage.getBool('benivo_onboarding_complete'), isTrue);
    });

    testWidgets(
        'renders home dashboard sections and switches Home, Explore, Quiz, Profile tabs',
        (tester) async {
      SharedPreferences.setMockInitialValues({
        'benivo_onboarding_complete': true,
      });
      final storage = await LocalStorageService.init();

      await tester.pumpWidget(
        BenivoApp(
          storage: storage,
          initialRoute: AppRoutes.home,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('BENIVO'), findsOneWidget);
      expect(find.text('Welcome back!'), findsOneWidget);
      expect(find.text('Government Scheme Categories'), findsOneWidget);
      expect(find.byType(NavigationBar), findsOneWidget);

      // Scroll down through each dashboard section in order
      await tester.scrollUntilVisible(
        find.text('Popular Topics'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Popular Topics'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Recently Viewed'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Recently Viewed'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Quick Reference'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Quick Reference'), findsOneWidget);

      // Switch to Explore tab
      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Explore'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Explore Schemes & Services'), findsOneWidget);

      // Switch to Quiz tab and answer Question 1
      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Quiz'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Question 1 of 4'), findsOneWidget);

      // Switch to Profile tab
      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Profile'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Profile & Settings'), findsOneWidget);
      expect(find.text('Larger Reading Text'), findsOneWidget);
    });

    testWidgets(
        'scheme categories screen displays organized categories and navigates to filtered Explore',
        (tester) async {
      SharedPreferences.setMockInitialValues({
        'benivo_onboarding_complete': true,
      });
      final storage = await LocalStorageService.init();

      await tester.pumpWidget(
        BenivoApp(
          storage: storage,
          initialRoute: AppRoutes.categories,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Scheme Categories'), findsOneWidget);
      expect(find.text('Education'), findsOneWidget);
      expect(find.text('Agriculture'), findsOneWidget);
      expect(find.text('Healthcare'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Financial Assistance'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Employment'), findsOneWidget);
      expect(find.text('Women Empowerment'), findsOneWidget);
      expect(find.text('Housing'), findsOneWidget);
      expect(find.text('Financial Assistance'), findsOneWidget);

      // Tap Housing category and verify navigation to filtered Explore results
      await tester.tap(find.text('Housing'));
      await tester.pumpAndSettle();
      expect(find.text('Explore Schemes & Services'), findsOneWidget);
      expect(find.text('Affordable Housing Subsidy Scheme'), findsOneWidget);
    });
  });
}
