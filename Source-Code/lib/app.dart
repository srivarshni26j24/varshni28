import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/constants/app_constants.dart';
import 'core/routes/app_router.dart';
import 'core/routes/app_routes.dart';
import 'core/services/local_storage_service.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/service_repository.dart';
import 'state/app_state_provider.dart';
import 'state/services_provider.dart';

class BenivoApp extends StatefulWidget {
  const BenivoApp({
    super.key,
    required this.storage,
    this.initialRoute = AppRoutes.splash,
  });

  final LocalStorageService storage;
  final String initialRoute;

  @override
  State<BenivoApp> createState() => _BenivoAppState();
}

class _BenivoAppState extends State<BenivoApp> {
  late final GoRouter _router;
  late final ServiceRepository _serviceRepository;

  @override
  void initState() {
    super.initState();
    _serviceRepository = ServiceRepository();
    _router = createAppRouter(initialLocation: widget.initialRoute);
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AppStateProvider(widget.storage),
        ),
        ChangeNotifierProvider(
          create: (_) => ServicesProvider(
            repository: _serviceRepository,
            storage: widget.storage,
          ),
        ),
      ],
      child: Consumer<AppStateProvider>(
        builder: (context, appState, _) {
          return MaterialApp.router(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: appState.themeMode,
            routerConfig: _router,
            builder: (context, child) {
              final mediaQuery = MediaQuery.of(context);
              final scale = appState.largeText ? 1.15 : 1.0;
              return MediaQuery(
                data: mediaQuery.copyWith(
                  textScaler: TextScaler.linear(scale),
                ),
                child: child ?? const SizedBox.shrink(),
              );
            },
          );
        },
      ),
    );
  }
}
