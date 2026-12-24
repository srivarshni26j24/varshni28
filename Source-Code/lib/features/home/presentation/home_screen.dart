import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/benivo_logo.dart';
import '../../../shared/widgets/info_badge.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/service_card.dart';
import '../../../state/services_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final provider = context.watch<ServicesProvider>();
    final categories = provider.categories;
    final popular = provider.popularServices;
    final activeRecords = provider.records;

    return Scaffold(
      appBar: AppBar(
        title: const BrandedWordmark(),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: IconButton.filledTonal(
              tooltip: 'Help & Guide',
              onPressed: () => context.push(AppRoutes.helpSupportPath()),
              style: IconButton.styleFrom(
                backgroundColor: isDark
                    ? AppColors.primaryContainerDark
                    : AppColors.primarySoft,
                foregroundColor: isDark
                    ? AppColors.primaryOnDark
                    : AppColors.primaryDark,
              ),
              icon: const Icon(Icons.help_outline_rounded),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          // Welcoming blue hero card with embedded white search button
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: AppColors.heroGradient,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              boxShadow: isDark
                  ? null
                  : [
                      BoxShadow(
                        color: AppColors.primaryDark.withValues(alpha: 0.22),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.offline_pin_rounded,
                          size: 15,
                          color: Colors.white,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Works offline • Easy for all ages',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'How can we help\nyou today?',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Find clear steps, document lists, and official links in one place.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.92),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md + 4),
                  Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                      onTap: () {
                        provider.clearFilters();
                        context.go(AppRoutes.services);
                      },
                      child: const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.search_rounded,
                              color: AppColors.primary,
                              size: 24,
                            ),
                            SizedBox(width: AppSpacing.sm + 2),
                            Expanded(
                              child: Text(
                                'Search passport, license, certificate...',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: AppColors.textSecondaryLight,
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Active tracker highlight card (when user has started a guide)
          if (activeRecords.isNotEmpty) ...[
            SectionHeader(
              title: 'Continue Where You Left Off',
              actionLabel: 'All',
              onAction: () => context.go(AppRoutes.applications),
            ),
            const SizedBox(height: AppSpacing.sm + 2),
            Builder(builder: (context) {
              final record = activeRecords.first;
              final service = provider.getServiceById(record.serviceId);
              if (service == null) return const SizedBox.shrink();
              final progress = record.calculateProgress(
                totalDocuments: service.requiredDocuments.length,
                totalSteps: service.steps.length,
              );
              return DecoratedBox(
                decoration: BoxDecoration(
                  color: theme.cardTheme.color,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                  border: Border.all(
                    color: isDark
                        ? AppColors.borderDark
                        : AppColors.primary.withValues(alpha: 0.25),
                  ),
                  boxShadow: isDark
                      ? null
                      : [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.08),
                            blurRadius: 14,
                            offset: const Offset(0, 4),
                          ),
                        ],
                ),
                child: Material(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => context.push(
                      AppRoutes.applicationDetailPath(record.id),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? AppColors.primaryContainerDark
                                      : AppColors.primarySoft,
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusMd,
                                  ),
                                ),
                                child: Icon(
                                  Icons.fact_check_rounded,
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm + 4),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      service.title,
                                      style: theme.textTheme.titleMedium
                                          ?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'Tap to continue your checklist',
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                              InfoBadge(
                                label:
                                    Formatters.formatProgressPercent(progress),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.md),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 10,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            'Status: ${record.status.label}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: AppSpacing.lg),
          ],

          // Easy-to-tap 2-column category grid for all age groups
          SectionHeader(
            title: 'Browse by Topic',
            subtitle: 'Tap any category to see simple step-by-step guides',
            actionLabel: 'See all',
            onAction: () {
              provider.clearFilters();
              context.go(AppRoutes.services);
            },
          ),
          const SizedBox(height: AppSpacing.sm + 4),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: AppSpacing.sm + 4,
              mainAxisSpacing: AppSpacing.sm + 4,
              childAspectRatio: 1.48,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              final accent =
                  isDark ? AppColors.primaryOnDark : category.accentColor;
              return DecoratedBox(
                decoration: BoxDecoration(
                  color: theme.cardTheme.color,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                  border: Border.all(
                    color:
                        isDark ? AppColors.borderDark : AppColors.borderLight,
                  ),
                  boxShadow: isDark
                      ? null
                      : [
                          BoxShadow(
                            color:
                                AppColors.primaryDark.withValues(alpha: 0.045),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                ),
                child: Material(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () {
                      provider.setSearchQuery('');
                      provider.selectCategory(category.id);
                      context.go(AppRoutes.services);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md - 2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.primaryContainerDark
                                  : accent.withValues(alpha: 0.12),
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusMd),
                            ),
                            child: Icon(
                              category.icon,
                              size: 24,
                              color: accent,
                            ),
                          ),
                          Text(
                            category.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: AppSpacing.lg),

          // Popular guides
          SectionHeader(
            title: 'Most Used Guides',
            subtitle: 'Quick access to common government services',
            actionLabel: 'All',
            onAction: () {
              provider.clearFilters();
              context.go(AppRoutes.services);
            },
          ),
          const SizedBox(height: AppSpacing.sm + 4),
          ...popular.map(
            (service) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm + 6),
              child: ServiceCard(
                service: service,
                category: provider.getCategoryById(service.categoryId),
                isBookmarked: provider.isBookmarked(service.id),
                onTap: () =>
                    context.push(AppRoutes.serviceDetailPath(service.id)),
                onToggleBookmark: () => provider.toggleBookmark(service.id),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
