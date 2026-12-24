import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/benivo_logo.dart';
import '../../../state/app_state_provider.dart';

/// Welcoming Blue & White screen clearly explaining how BENIVO simplifies
/// government schemes, procedures, and services in plain language.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  Future<void> _onGetStarted(BuildContext context) async {
    await context.read<AppStateProvider>().completeOnboarding(asGuest: false);
    if (!context.mounted) return;
    context.go(AppRoutes.home);
  }

  Future<void> _onExploreAsGuest(BuildContext context) async {
    await context.read<AppStateProvider>().enterAsGuest();
    if (!context.mounted) return;
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: isDark
              ? const LinearGradient(
                  colors: [AppColors.backgroundDark, Color(0xFF0E1D34)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                )
              : const LinearGradient(
                  colors: [Colors.white, AppColors.backgroundLight],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.xl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Brand header
                Row(
                  children: [
                    const BrandedWordmark(),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.primaryContainerDark
                            : AppColors.primarySoft,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Welcome',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: isDark
                              ? AppColors.primaryOnDark
                              : AppColors.primaryDark,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),

                // Friendly royal-blue welcome card
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: AppColors.heroGradient,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    boxShadow: isDark
                        ? null
                        : [
                            BoxShadow(
                              color:
                                  AppColors.primaryDark.withValues(alpha: 0.2),
                              blurRadius: 22,
                              offset: const Offset(0, 10),
                            ),
                          ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Center(
                            child: BenivoLogo(size: 54, showBackground: false),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md + 2),
                        Text(
                          'Welcome to BENIVO',
                          style: theme.textTheme.headlineMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          'BENIVO helps you understand government schemes, '
                          'procedures, and services in simple language — so '
                          'every citizen can apply with confidence.',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: Colors.white.withValues(alpha: 0.94),
                            height: 1.48,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                Text(
                  'What you can do here',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm + 4),

                // 3 clear highlight cards for Schemes, Procedures, and Services
                const _FeatureTile(
                  icon: Icons.volunteer_activism_rounded,
                  title: 'Government Schemes',
                  description:
                      'Discover welfare benefits and who can apply, explained clearly without confusing terms.',
                ),
                const SizedBox(height: AppSpacing.sm + 2),
                const _FeatureTile(
                  icon: Icons.checklist_rounded,
                  title: 'Step-by-Step Procedures',
                  description:
                      'Follow easy numbered instructions and tick off required documents before visiting any office.',
                ),
                const SizedBox(height: AppSpacing.sm + 2),
                const _FeatureTile(
                  icon: Icons.account_balance_rounded,
                  title: 'Public Services',
                  description:
                      'Access passports, licenses, certificates, and official portals in one simple place.',
                ),

                const SizedBox(height: AppSpacing.xl),

                // Primary action: Get Started
                FilledButton.icon(
                  onPressed: () => _onGetStarted(context),
                  iconAlignment: IconAlignment.end,
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: const Text('Get Started'),
                ),
                const SizedBox(height: AppSpacing.sm + 4),

                // Secondary action: Explore as Guest
                OutlinedButton.icon(
                  onPressed: () => _onExploreAsGuest(context),
                  icon: const Icon(Icons.explore_outlined),
                  label: const Text('Explore as Guest'),
                ),
                const SizedBox(height: AppSpacing.md),

                // Calm reassurance note
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.offline_pin_rounded,
                      size: 16,
                      color: theme.textTheme.bodySmall?.color,
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        'No account required • Works offline on your phone',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.primaryContainerDark
                    : AppColors.primarySoft,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: Icon(
                icon,
                color: theme.colorScheme.primary,
                size: 24,
              ),
            ),
            const SizedBox(width: AppSpacing.sm + 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 15.5,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    description,
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
