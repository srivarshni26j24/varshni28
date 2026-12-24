import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/application_record.dart';
import '../../../shared/widgets/empty_state_view.dart';
import '../../../shared/widgets/info_badge.dart';
import '../../../state/services_provider.dart';

class ApplicationsScreen extends StatelessWidget {
  const ApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final provider = context.watch<ServicesProvider>();
    final records = provider.records;

    final completedCount =
        records.where((r) => r.status == ApplicationStatus.completed).length;
    final activeCount = records.length - completedCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Procedure Tracker'),
      ),
      body: records.isEmpty
          ? EmptyStateView(
              icon: Icons.fact_check_outlined,
              title: 'Nothing tracked yet',
              message:
                  'Open any service guide and tap "Start Tracking This Guide" to keep your checklist here — saved offline on your phone.',
              actionLabel: 'Browse Services',
              onAction: () => context.go(AppRoutes.services),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.xl,
              ),
              children: [
                // Clear overview summary row
                Row(
                  children: [
                    Expanded(
                      child: _SummaryTile(
                        icon: Icons.pending_actions_rounded,
                        label: 'In Progress',
                        count: '$activeCount',
                        color: isDark
                            ? AppColors.primaryOnDark
                            : AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm + 4),
                    Expanded(
                      child: _SummaryTile(
                        icon: Icons.task_alt_rounded,
                        label: 'Completed',
                        count: '$completedCount',
                        color: AppColors.success,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),

                ...records.map((record) {
                  final service = provider.getServiceById(record.serviceId);
                  if (service == null) return const SizedBox.shrink();

                  final progress = record.calculateProgress(
                    totalDocuments: service.requiredDocuments.length,
                    totalSteps: service.steps.length,
                  );
                  final isDone = record.status == ApplicationStatus.completed;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm + 6),
                    child: Card(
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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      service.title,
                                      style:
                                          theme.textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  InfoBadge(
                                    label: record.status.label,
                                    backgroundColor: isDone
                                        ? AppColors.successSoft
                                        : (isDark
                                            ? AppColors.primaryContainerDark
                                            : AppColors.primarySoft),
                                    foregroundColor: isDone
                                        ? AppColors.success
                                        : (isDark
                                            ? AppColors.primaryOnDark
                                            : AppColors.primaryDark),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Started ${Formatters.formatDate(record.startedAt)}',
                                style: theme.textTheme.bodySmall,
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${record.checkedDocumentIds.length}/${service.requiredDocuments.length} docs • '
                                    '${record.completedStepOrders.length}/${service.steps.length} steps',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    Formatters.formatProgressPercent(progress),
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      color: isDone
                                          ? AppColors.success
                                          : theme.colorScheme.primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(
                                  value: progress,
                                  minHeight: 10,
                                  color: isDone ? AppColors.success : null,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
    );
  }
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({
    required this.icon,
    required this.label,
    required this.count,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: AppSpacing.sm + 4),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  count,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(label, style: theme.textTheme.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
