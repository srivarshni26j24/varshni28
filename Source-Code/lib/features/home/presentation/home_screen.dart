import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/benivo_logo.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/service_card.dart';
import '../../../state/services_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<ServicesProvider>();
    final categories = provider.categories;
    final popular = provider.popularServices;
    final activeRecords = provider.records;

    return Scaffold(
      appBar: AppBar(
        title: const BrandedWordmark(),
        actions: [
          IconButton(
            tooltip: 'Help & Support',
            onPressed: () => context.push(AppRoutes.helpSupportPath()),
            icon: const Icon(Icons.help_outline_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.sm,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          // Hero banner
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Simplify your next\ngovernment procedure',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Clear steps, document checklists, and official portals — ready offline.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    onTap: () {
                      provider.clearFilters();
                      context.go(AppRoutes.services);
                    },
                    child: const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.search_rounded,
                            color: AppColors.textSecondaryLight,
                          ),
                          SizedBox(width: AppSpacing.sm),
                          Text(
                            'Search passports, licenses, certificates...',
                            style: TextStyle(
                              color: AppColors.textSecondaryLight,
                              fontSize: 14,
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
          const SizedBox(height: AppSpacing.lg),

          // Active tracker summary if any
          if (activeRecords.isNotEmpty) ...[
            SectionHeader(
              title: 'Continue Tracking',
              actionLabel: 'View all',
              onAction: () => context.go(AppRoutes.applications),
            ),
            const SizedBox(height: AppSpacing.sm),
            Builder(builder: (context) {
              final record = activeRecords.first;
              final service = provider.getServiceById(record.serviceId);
              if (service == null) return const SizedBox.shrink();
              final progress = record.calculateProgress(
                totalDocuments: service.requiredDocuments.length,
                totalSteps: service.steps.length,
              );
              return Card(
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                service.title,
                                style: theme.textTheme.titleMedium,
                              ),
                            ),
                            Text(
                              Formatters.formatProgressPercent(progress),
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: theme.colorScheme.secondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 8,
                            color: theme.colorScheme.secondary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs + 2),
                        Text(
                          'Status: ${record.status.label}',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: AppSpacing.lg),
          ],

          // Categories grid
          SectionHeader(
            title: 'Service Categories',
            actionLabel: 'Browse all',
            onAction: () {
              provider.clearFilters();
              context.go(AppRoutes.services);
            },
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            height: 116,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm + 4),
              itemBuilder: (context, index) {
                final category = categories[index];
                return SizedBox(
                  width: 128,
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () {
                        provider.setSearchQuery('');
                        provider.selectCategory(category.id);
                        context.go(AppRoutes.services);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.sm + 4),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: category.accentColor.withValues(alpha: 0.12),
                                borderRadius:
                                    BorderRadius.circular(AppSpacing.radiusSm),
                              ),
                              child: Icon(
                                category.icon,
                                size: 22,
                                color: category.accentColor,
                              ),
                            ),
                            Text(
                              category.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelLarge?.copyWith(
                                fontSize: 13,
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
          ),
          const SizedBox(height: AppSpacing.lg),

          // Popular procedures
          SectionHeader(
            title: 'Popular Procedures',
            actionLabel: 'See all',
            onAction: () {
              provider.clearFilters();
              context.go(AppRoutes.services);
            },
          ),
          const SizedBox(height: AppSpacing.sm),
          ...popular.map(
            (service) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm + 4),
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
