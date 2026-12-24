import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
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
        title: const Text('Government Services'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.xs,
              AppSpacing.md,
              AppSpacing.sm,
            ),
            child: TextField(
              controller: _searchController,
              onChanged: provider.setSearchQuery,
              decoration: InputDecoration(
                hintText: 'Search by service or department...',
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
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.sm),
                  child: FilterChip(
                    label: const Text('All'),
                    selected: selectedCategoryId == null,
                    onSelected: (_) => provider.selectCategory(null),
                  ),
                ),
                ...categories.map(
                  (category) => Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.sm),
                    child: FilterChip(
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
          const SizedBox(height: AppSpacing.sm),
          Expanded(
            child: services.isEmpty
                ? EmptyStateView(
                    icon: Icons.search_off_rounded,
                    title: 'No matching services',
                    message:
                        'Try a different keyword or clear the selected category filter.',
                    actionLabel: 'Reset filters',
                    onAction: () {
                      _searchController.clear();
                      provider.clearFilters();
                    },
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.md,
                      AppSpacing.xs,
                      AppSpacing.md,
                      AppSpacing.xl,
                    ),
                    itemCount: services.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.sm + 4),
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
