import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/applications/presentation/application_detail_screen.dart';
import '../../features/applications/presentation/applications_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/onboarding/presentation/splash_screen.dart';
import '../../features/onboarding/presentation/welcome_screen.dart';
import '../../features/profile/presentation/help_support_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/quiz/presentation/quiz_screen.dart';
import '../../features/services/presentation/categories_screen.dart';
import '../../features/services/presentation/document_checklist_screen.dart';
import '../../features/services/presentation/service_detail_screen.dart';
import '../../features/services/presentation/services_screen.dart';
import '../../shared/widgets/app_shell_scaffold.dart';
import 'app_routes.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final _homeNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final _exploreNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'explore');
final _quizNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'quiz');
final _profileNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'profile');

/// Smooth fade + gentle slide transition for sub-screens.
CustomTransitionPage<void> _smoothSlidePage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    transitionDuration: const Duration(milliseconds: 280),
    reverseTransitionDuration: const Duration(milliseconds: 220),
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.05, 0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

CustomTransitionPage<void> _smoothFadePage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    transitionDuration: const Duration(milliseconds: 300),
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurvedAnimation(
          parent: animation,
          curve: Curves.easeOut,
        ),
        child: child,
      );
    },
  );
}

GoRouter createAppRouter({String initialLocation = AppRoutes.splash}) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        pageBuilder: (context, state) => _smoothFadePage(
          state: state,
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        name: 'welcome',
        pageBuilder: (context, state) => _smoothFadePage(
          state: state,
          child: const WelcomeScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        name: 'onboarding',
        pageBuilder: (context, state) => _smoothSlidePage(
          state: state,
          child: const OnboardingScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.categories,
        name: 'categories',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _smoothSlidePage(
          state: state,
          child: const CategoriesScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.applications,
        name: 'applications',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => _smoothSlidePage(
          state: state,
          child: const ApplicationsScreen(),
        ),
        routes: [
          GoRoute(
            path: ':recordId',
            name: AppRoutes.applicationDetail,
            parentNavigatorKey: _rootNavigatorKey,
            pageBuilder: (context, state) {
              final recordId = state.pathParameters['recordId'] ?? '';
              return _smoothSlidePage(
                state: state,
                child: ApplicationDetailScreen(recordId: recordId),
              );
            },
          ),
        ],
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShellScaffold(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            navigatorKey: _homeNavigatorKey,
            routes: [
              GoRoute(
                path: AppRoutes.home,
                name: 'home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _exploreNavigatorKey,
            routes: [
              GoRoute(
                path: AppRoutes.services,
                name: 'explore',
                builder: (context, state) => const ServicesScreen(),
                routes: [
                  GoRoute(
                    path: ':serviceId',
                    name: AppRoutes.serviceDetail,
                    parentNavigatorKey: _rootNavigatorKey,
                    pageBuilder: (context, state) {
                      final serviceId = state.pathParameters['serviceId'] ?? '';
                      return _smoothSlidePage(
                        state: state,
                        child: ServiceDetailScreen(serviceId: serviceId),
                      );
                    },
                    routes: [
                      GoRoute(
                        path: 'checklist',
                        name: AppRoutes.serviceChecklist,
                        parentNavigatorKey: _rootNavigatorKey,
                        pageBuilder: (context, state) {
                          final serviceId =
                              state.pathParameters['serviceId'] ?? '';
                          return _smoothSlidePage(
                            state: state,
                            child:
                                DocumentChecklistScreen(serviceId: serviceId),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _quizNavigatorKey,
            routes: [
              GoRoute(
                path: AppRoutes.quiz,
                name: 'quiz',
                builder: (context, state) => const QuizScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _profileNavigatorKey,
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                name: 'profile',
                builder: (context, state) => const ProfileScreen(),
                routes: [
                  GoRoute(
                    path: 'help',
                    name: AppRoutes.helpSupport,
                    parentNavigatorKey: _rootNavigatorKey,
                    pageBuilder: (context, state) => _smoothSlidePage(
                      state: state,
                      child: const HelpSupportScreen(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Page not found')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline_rounded, size: 48),
              const SizedBox(height: 12),
              Text(
                'We could not open "${state.uri}".',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => context.go(AppRoutes.home),
                child: const Text('Return to Home'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
