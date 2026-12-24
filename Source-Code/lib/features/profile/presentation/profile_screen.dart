import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
import '../../../shared/widgets/benivo_logo.dart';
import '../../../state/app_state_provider.dart';
import '../../../state/services_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = context.watch<AppStateProvider>();
    final servicesProvider = context.watch<ServicesProvider>();
    final bookmarked = servicesProvider.bookmarkedServices;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile & Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.sm,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  const BenivoLogo(size: 52),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppConstants.appName,
                          style: theme.textTheme.titleLarge?.copyWith(
                            letterSpacing: 0.8,
                          ),
                        ),
                        Text(
                          AppConstants.appTagline,
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Version ${AppConstants.appVersion}',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          Text('Appearance', style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Theme mode', style: theme.textTheme.titleSmall),
                  const SizedBox(height: AppSpacing.sm),
                  SegmentedButton<ThemeMode>(
                    segments: const [
                      ButtonSegment(
                        value: ThemeMode.system,
                        icon: Icon(Icons.brightness_auto_rounded),
                        label: Text('System'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.light,
                        icon: Icon(Icons.light_mode_outlined),
                        label: Text('Light'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.dark,
                        icon: Icon(Icons.dark_mode_outlined),
                        label: Text('Dark'),
                      ),
                    ],
                    selected: {appState.themeMode},
                    onSelectionChanged: (selection) {
                      appState.setThemeMode(selection.first);
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          Text(
            'Saved Services (${bookmarked.length})',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          if (bookmarked.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Text(
                  'Bookmark any government service guide for quick offline access here.',
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            )
          else
            Card(
              child: Column(
                children: bookmarked.map((service) {
                  return ListTile(
                    leading: const Icon(Icons.bookmark_rounded),
                    title: Text(service.title),
                    subtitle: Text(service.department),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () =>
                        context.push(AppRoutes.serviceDetailPath(service.id)),
                  );
                }).toList(),
              ),
            ),
          const SizedBox(height: AppSpacing.lg),

          Text('Support & Info', style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.help_outline_rounded),
                  title: const Text('Help & Civic Support'),
                  subtitle: const Text('FAQs, tips, and disclaimer'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push(AppRoutes.helpSupportPath()),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.replay_rounded),
                  title: const Text('Replay Welcome Guide'),
                  subtitle: const Text('Show the onboarding walkthrough again'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () async {
                    await appState.resetOnboarding();
                    if (!context.mounted) return;
                    context.go(AppRoutes.onboarding);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
