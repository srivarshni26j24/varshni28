import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/empty_state_view.dart';
import '../../../state/services_provider.dart';

class ApplicationsScreen extends StatelessWidget {
  const ApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<ServicesProvider>();
    final records = provider.records;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Procedure Tracker'),
      ),
      body: records.isEmpty
          ? EmptyStateView(
              icon: Icons.assignment_outlined,
              title: 'No procedures tracked yet',
              message:
                  'Open any government service guide and tap "Start Tracking Procedure" to track documents and steps offline.',
              actionLabel: 'Browse Services',
              onAction: () => context.go(AppRoutes.services),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.md,
                AppSpacing.xl,
              ),
              itemCount: records.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: AppSpacing.sm + 4),
              itemBuilder: (context, index) {
                final record = records[index];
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
                                  style: theme.textTheme.titleMedium,
                                ),
                              ),
                              Chip(
                                label: Text(record.status.label),
                                visualDensity: VisualDensity.compact,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Started ${Formatters.formatDate(record.startedAt)}',
                            style: theme.textTheme.bodySmall,
                          ),
                          const SizedBox(height: AppSpacing.sm + 2),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${record.checkedDocumentIds.length}/${service.requiredDocuments.length} docs • '
                                '${record.completedStepOrders.length}/${service.steps.length} steps',
                                style: theme.textTheme.bodySmall,
                              ),
                              Text(
                                Formatters.formatProgressPercent(progress),
                                style: theme.textTheme.titleSmall?.copyWith(
                                  color: theme.colorScheme.secondary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.xs + 2),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 8,
                              color: theme.colorScheme.secondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
