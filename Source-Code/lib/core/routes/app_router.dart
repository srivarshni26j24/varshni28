import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../features/applications/presentation/application_detail_screen.dart';
import '../../features/applications/presentation/applications_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/onboarding/presentation/splash_screen.dart';
import '../../features/profile/presentation/help_support_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/services/presentation/document_checklist_screen.dart';
import '../../features/services/presentation/service_detail_screen.dart';
import '../../features/services/presentation/services_screen.dart';
import '../../shared/widgets/app_shell_scaffold.dart';
import 'app_routes.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final _homeNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final _servicesNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'services');
final _applicationsNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'applications');
final _profileNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'profile');

GoRouter createAppRouter({String initialLocation = AppRoutes.splash}) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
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
            navigatorKey: _servicesNavigatorKey,
            routes: [
              GoRoute(
                path: AppRoutes.services,
                name: 'services',
                builder: (context, state) => const ServicesScreen(),
                routes: [
                  GoRoute(
                    path: ':serviceId',
                    name: AppRoutes.serviceDetail,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) {
                      final serviceId = state.pathParameters['serviceId'] ?? '';
                      return ServiceDetailScreen(serviceId: serviceId);
                    },
                    routes: [
                      GoRoute(
                        path: 'checklist',
                        name: AppRoutes.serviceChecklist,
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) {
                          final serviceId =
                              state.pathParameters['serviceId'] ?? '';
                          return DocumentChecklistScreen(serviceId: serviceId);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _applicationsNavigatorKey,
            routes: [
              GoRoute(
                path: AppRoutes.applications,
                name: 'applications',
                builder: (context, state) => const ApplicationsScreen(),
                routes: [
                  GoRoute(
                    path: ':recordId',
                    name: AppRoutes.applicationDetail,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) {
                      final recordId = state.pathParameters['recordId'] ?? '';
                      return ApplicationDetailScreen(recordId: recordId);
                    },
                  ),
                ],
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
                    builder: (context, state) => const HelpSupportScreen(),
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
