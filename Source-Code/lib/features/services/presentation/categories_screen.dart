import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/category_card.dart';
import '../../../state/services_provider.dart';

/// Organized directory of all government scheme categories with icons,
/// clear descriptions, guide counts, and clickable navigation into Explore.
class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final provider = context.watch<ServicesProvider>();
    final categories = provider.categories;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scheme Categories'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md + 2),
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.primaryContainerDark
                  : AppColors.primarySoft,
              borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.category_rounded,
                  color: isDark ? AppColors.primaryOnDark : AppColors.primary,
                  size: 28,
                ),
                const SizedBox(width: AppSpacing.sm + 4),
                Expanded(
                  child: Text(
                    'Choose a topic below to see government schemes, eligibility, and step-by-step guides.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? AppColors.textPrimaryDark
                          : AppColors.primaryDark,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md + 4),
          ...categories.map(
            (category) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm + 4),
              child: CategoryCard(
                category: category,
                guideCount: provider.getServiceCountForCategory(category.id),
                onTap: () {
                  provider.setSearchQuery('');
                  provider.selectCategory(category.id);
                  context.go(AppRoutes.services);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
