import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/benivo_logo.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../state/app_state_provider.dart';
import '../../../state/services_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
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
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          // Branded blue identity card
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: AppColors.heroGradient,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              boxShadow: isDark
                  ? null
                  : [
                      BoxShadow(
                        color: AppColors.primaryDark.withValues(alpha: 0.18),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const BenivoLogo(size: 52, showBackground: false),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppConstants.appName,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            letterSpacing: 1.0,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          AppConstants.appTagline,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.92),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          appState.isGuest
                              ? 'Guest Mode • Version ${AppConstants.appVersion}'
                              : 'Version ${AppConstants.appVersion} • Ready offline',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Colors.white.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Accessibility & Display settings tailored for all age groups
          const SectionHeader(
            title: 'Display & Comfort',
            subtitle: 'Adjust text size and screen brightness',
          ),
          const SizedBox(height: AppSpacing.sm + 2),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.primaryContainerDark
                          : AppColors.primarySoft,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    ),
                    child: Icon(
                      Icons.text_fields_rounded,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  title: const Text('Larger Reading Text'),
                  subtitle: const Text(
                    'Makes words easier to read on every screen',
                  ),
                  value: appState.largeText,
                  onChanged: appState.setLargeText,
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('App theme', style: theme.textTheme.titleSmall),
                      const SizedBox(height: AppSpacing.sm + 2),
                      SizedBox(
                        width: double.infinity,
                        child: SegmentedButton<ThemeMode>(
                          segments: const [
                            ButtonSegment(
                              value: ThemeMode.light,
                              icon: Icon(Icons.light_mode_rounded),
                              label: Text('Light'),
                            ),
                            ButtonSegment(
                              value: ThemeMode.dark,
                              icon: Icon(Icons.dark_mode_rounded),
                              label: Text('Dark'),
                            ),
                            ButtonSegment(
                              value: ThemeMode.system,
                              icon: Icon(Icons.brightness_auto_rounded),
                              label: Text('Auto'),
                            ),
                          ],
                          selected: {appState.themeMode},
                          onSelectionChanged: (selection) {
                            appState.setThemeMode(selection.first);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          SectionHeader(
            title: 'Saved Guides (${bookmarked.length})',
            subtitle: 'Quick shortcuts to bookmarked procedures',
          ),
          const SizedBox(height: AppSpacing.sm + 2),
          if (bookmarked.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    Icon(
                      Icons.bookmark_border_rounded,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: AppSpacing.sm + 4),
                    Expanded(
                      child: Text(
                        'Tap the bookmark icon on any guide to save it here for quick access.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            Card(
              child: Column(
                children: [
                  for (var i = 0; i < bookmarked.length; i++) ...[
                    ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.primaryContainerDark
                              : AppColors.primarySoft,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusSm),
                        ),
                        child: Icon(
                          Icons.bookmark_rounded,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      title: Text(
                        bookmarked[i].title,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: Text(bookmarked[i].department),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push(
                        AppRoutes.serviceDetailPath(bookmarked[i].id),
                      ),
                    ),
                    if (i < bookmarked.length - 1) const Divider(height: 1),
                  ],
                ],
              ),
            ),
          const SizedBox(height: AppSpacing.lg),

          const SectionHeader(title: 'Help & Information'),
          const SizedBox(height: AppSpacing.sm + 2),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: _LeadingIcon(icon: Icons.fact_check_rounded),
                  title: const Text('My Procedure Tracker'),
                  subtitle: const Text('View checklists and saved progress'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push(AppRoutes.applications),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: _LeadingIcon(icon: Icons.help_outline_rounded),
                  title: const Text('Help & Frequently Asked Questions'),
                  subtitle: const Text('How BENIVO works and civic disclaimer'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push(AppRoutes.helpSupportPath()),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: _LeadingIcon(icon: Icons.replay_rounded),
                  title: const Text('Replay Welcome Guide'),
                  subtitle: const Text('View the 3-step app introduction again'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () async {
                    await appState.resetOnboarding();
                    if (!context.mounted) return;
                    context.go(AppRoutes.welcome);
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

class _LeadingIcon extends StatelessWidget {
  const _LeadingIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.primaryContainerDark : AppColors.primarySoft,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
      child: Icon(icon, color: theme.colorScheme.primary),
    );
  }
}
