import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/empty_state_view.dart';
import '../../../shared/widgets/service_card.dart';
import '../../../state/services_provider.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    final initialQuery = context.read<ServicesProvider>().searchQuery;
    _searchController = TextEditingController(text: initialQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final provider = context.watch<ServicesProvider>();
    final categories = provider.categories;
    final services = provider.filteredServices;
    final selectedCategoryId = provider.selectedCategoryId;

    if (_searchController.text != provider.searchQuery) {
      _searchController.value = TextEditingValue(
        text: provider.searchQuery,
        selection: TextSelection.collapsed(offset: provider.searchQuery.length),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Schemes & Services'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: IconButton(
              tooltip: 'View all categories',
              onPressed: () => context.push(AppRoutes.categories),
              icon: const Icon(Icons.category_outlined),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Clean white search & filter header
          Container(
            color: theme.appBarTheme.backgroundColor,
            padding: const EdgeInsets.only(bottom: AppSpacing.sm + 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.sm,
                    AppSpacing.md,
                    AppSpacing.sm + 2,
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: provider.setSearchQuery,
                    decoration: InputDecoration(
                      hintText: 'Type a service name (e.g., Passport)',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: provider.searchQuery.isNotEmpty
                          ? IconButton(
                              tooltip: 'Clear search',
                              onPressed: () {
                                _searchController.clear();
                                provider.setSearchQuery('');
                              },
                              icon: const Icon(Icons.close_rounded),
                            )
                          : null,
                    ),
                  ),
                ),
                SizedBox(
                  height: 46,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: AppSpacing.sm),
                        child: FilterChip(
                          label: const Text('All Topics'),
                          selected: selectedCategoryId == null,
                          onSelected: (_) => provider.selectCategory(null),
                        ),
                      ),
                      ...categories.map(
                        (category) => Padding(
                          padding: const EdgeInsets.only(right: AppSpacing.sm),
                          child: FilterChip(
                            avatar: Icon(
                              category.icon,
                              size: 17,
                              color: selectedCategoryId == category.id
                                  ? theme.colorScheme.primary
                                  : theme.textTheme.bodySmall?.color,
                            ),
                            label: Text(category.title),
                            selected: selectedCategoryId == category.id,
                            onSelected: (selected) => provider.selectCategory(
                              selected ? category.id : null,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),

          // Clear result count label
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm + 4,
              AppSpacing.md,
              AppSpacing.xs,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  services.length == 1
                      ? '1 guide found'
                      : '${services.length} guides available',
                  style: theme.textTheme.labelMedium,
                ),
                if (selectedCategoryId != null ||
                    provider.searchQuery.isNotEmpty)
                  TextButton(
                    onPressed: () {
                      _searchController.clear();
                      provider.clearFilters();
                    },
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text('Clear filter'),
                  ),
              ],
            ),
          ),

          Expanded(
            child: services.isEmpty
                ? EmptyStateView(
                    icon: Icons.search_off_rounded,
                    title: 'No guides matched',
                    message:
                        'Try a simpler keyword or tap below to see all government services.',
                    actionLabel: 'Show All Services',
                    onAction: () {
                      _searchController.clear();
                      provider.clearFilters();
                    },
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.md,
                      AppSpacing.sm,
                      AppSpacing.md,
                      AppSpacing.xl,
                    ),
                    itemCount: services.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.sm + 6),
                    itemBuilder: (context, index) {
                      final service = services[index];
                      return ServiceCard(
                        service: service,
                        category: provider.getCategoryById(service.categoryId),
                        isBookmarked: provider.isBookmarked(service.id),
                        onTap: () => context
                            .push(AppRoutes.serviceDetailPath(service.id)),
                        onToggleBookmark: () =>
                            provider.toggleBookmark(service.id),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
