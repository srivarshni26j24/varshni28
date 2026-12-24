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
import '../../../state/app_state_provider.dart';
import '../../../state/services_provider.dart';

/// BENIVO Home Dashboard featuring:
/// - Welcome message
/// - Interactive search bar
/// - Government scheme categories
/// - Popular topics
/// - Recently viewed information
/// - Quick reference section
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openExploreWithSearch(ServicesProvider provider, [String? query]) {
    final text = (query ?? _searchController.text).trim();
    provider.selectCategory(null);
    provider.setSearchQuery(text);
    _searchController.clear();
    context.go(AppRoutes.services);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final appState = context.watch<AppStateProvider>();
    final provider = context.watch<ServicesProvider>();

    final categories = provider.categories;
    final popular = provider.popularServices;
    final recentlyViewed = provider.recentlyViewedServices;
    final activeRecords = provider.records;

    final greetingTitle =
        appState.isGuest ? 'Hello, Guest!' : 'Welcome back!';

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
          // 1. Welcome message + real interactive Search Bar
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
                          'Offline-ready • Simple language',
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
                    greetingTitle,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs + 2),
                  Text(
                    'Search government schemes, procedures, and services in one simple place.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.92),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md + 4),
                  TextField(
                    controller: _searchController,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (value) =>
                        _openExploreWithSearch(provider, value),
                    style: const TextStyle(
                      color: AppColors.textPrimaryLight,
                      fontSize: 15,
                    ),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: 'Search schemes, passport, license...',
                      hintStyle: const TextStyle(
                        color: AppColors.textSecondaryLight,
                        fontSize: 14.5,
                      ),
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: AppColors.primary,
                      ),
                      suffixIcon: IconButton(
                        tooltip: 'Search',
                        onPressed: () => _openExploreWithSearch(provider),
                        icon: const Icon(
                          Icons.arrow_forward_rounded,
                          color: AppColors.primary,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusLg),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusLg),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusLg),
                        borderSide: const BorderSide(
                          color: Colors.white,
                          width: 2,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Active tracker shortcut banner if the user has an ongoing guide
          if (activeRecords.isNotEmpty) ...[
            SectionHeader(
              title: 'Continue Where You Left Off',
              actionLabel: 'Tracker',
              onAction: () => context.push(AppRoutes.applications),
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
                          children: [
                            Expanded(
                              child: Text(
                                service.title,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            InfoBadge(
                              label: Formatters.formatProgressPercent(progress),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm + 2),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 9,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          'Status: ${record.status.label} • Tap to continue',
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

          // 2. Government Scheme Categories
          SectionHeader(
            title: 'Government Scheme Categories',
            subtitle: 'Tap any category to explore guides in simple words',
            actionLabel: 'Explore',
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
              childAspectRatio: 1.42,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              final count = provider.getServiceCountForCategory(category.id);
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? AppColors.primaryContainerDark
                                      : accent.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusMd,
                                  ),
                                ),
                                child: Icon(
                                  category.icon,
                                  size: 24,
                                  color: accent,
                                ),
                              ),
                              InfoBadge(
                                label: count == 1 ? '1 guide' : '$count guides',
                              ),
                            ],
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

          // 3. Popular Topics
          SectionHeader(
            title: 'Popular Topics',
            subtitle: 'Most helpful government schemes & procedures',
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
          const SizedBox(height: AppSpacing.sm),

          // 4. Recently Viewed Information
          SectionHeader(
            title: 'Recently Viewed',
            subtitle: 'Jump back into guides you opened earlier',
            actionLabel: recentlyViewed.isNotEmpty ? 'Clear' : null,
            onAction: recentlyViewed.isNotEmpty
                ? provider.clearRecentlyViewed
                : null,
          ),
          const SizedBox(height: AppSpacing.sm + 2),
          if (recentlyViewed.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.primaryContainerDark
                            : AppColors.primarySoft,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusMd),
                      ),
                      child: Icon(
                        Icons.history_rounded,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm + 4),
                    Expanded(
                      child: Text(
                        'Guides you open will appear here automatically so you can revisit them anytime.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            SizedBox(
              height: 112,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: recentlyViewed.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: AppSpacing.sm + 4),
                itemBuilder: (context, index) {
                  final service = recentlyViewed[index];
                  final category = provider.getCategoryById(service.categoryId);
                  return SizedBox(
                    width: 224,
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => context
                            .push(AppRoutes.serviceDetailPath(service.id)),
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.md - 2),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    category?.icon ??
                                        Icons.description_rounded,
                                    size: 18,
                                    color: theme.colorScheme.primary,
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      service.estimatedTimeline,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                service.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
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

          // 5. Quick Reference Section
          const SectionHeader(
            title: 'Quick Reference',
            subtitle: 'Handy shortcuts for everyday help',
          ),
          const SizedBox(height: AppSpacing.sm + 4),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: AppSpacing.sm + 4,
            mainAxisSpacing: AppSpacing.sm + 4,
            childAspectRatio: 1.55,
            children: [
              _QuickRefTile(
                icon: Icons.fact_check_rounded,
                title: 'Procedure Tracker',
                subtitle: activeRecords.isEmpty
                    ? 'Start a checklist'
                    : '${activeRecords.length} active',
                onTap: () => context.push(AppRoutes.applications),
              ),
              _QuickRefTile(
                icon: Icons.bookmark_rounded,
                title: 'Saved Guides',
                subtitle: provider.bookmarkedIds.isEmpty
                    ? 'None saved yet'
                    : '${provider.bookmarkedIds.length} bookmarked',
                onTap: () => context.go(AppRoutes.profile),
              ),
              _QuickRefTile(
                icon: Icons.quiz_rounded,
                title: 'Quick Quiz',
                subtitle: 'Test your knowledge',
                onTap: () => context.go(AppRoutes.quiz),
              ),
              _QuickRefTile(
                icon: Icons.support_agent_rounded,
                title: 'Help & Tips',
                subtitle: 'FAQs & guidance',
                onTap: () => context.push(AppRoutes.helpSupportPath()),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickRefTile extends StatelessWidget {
  const _QuickRefTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md - 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.primaryContainerDark
                      : AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: Icon(
                  icon,
                  size: 20,
                  color: theme.colorScheme.primary,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
