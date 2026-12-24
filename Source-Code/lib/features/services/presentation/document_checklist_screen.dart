import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/empty_state_view.dart';
import '../../../shared/widgets/info_badge.dart';
import '../../../state/services_provider.dart';

class DocumentChecklistScreen extends StatelessWidget {
  const DocumentChecklistScreen({
    super.key,
    required this.serviceId,
  });

  final String serviceId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final provider = context.watch<ServicesProvider>();
    final service = provider.getServiceById(serviceId);

    if (service == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Document Checklist')),
        body: EmptyStateView(
          icon: Icons.help_outline_rounded,
          title: 'Service not found',
          message: 'Unable to load documents for this service.',
          actionLabel: 'Back to Services',
          onAction: () => context.go(AppRoutes.services),
        ),
      );
    }

    final record = provider.getRecordForService(service.id);
    final checkedIds = record?.checkedDocumentIds.toSet() ?? <String>{};
    final total = service.requiredDocuments.length;
    final doneCount = service.requiredDocuments
        .where((doc) => checkedIds.contains(doc.id))
        .length;
    final progress = total == 0 ? 0.0 : doneCount / total;
    final allReady = total > 0 && doneCount == total;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Checklist'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md + 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          service.title,
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      InfoBadge(
                        label: allReady ? 'All ready' : '$doneCount / $total',
                        backgroundColor: allReady
                            ? AppColors.successSoft
                            : (isDark
                                ? AppColors.primaryContainerDark
                                : AppColors.primarySoft),
                        foregroundColor: allReady
                            ? AppColors.success
                            : (isDark
                                ? AppColors.primaryOnDark
                                : AppColors.primaryDark),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs + 2),
                  Text(
                    allReady
                        ? 'Great job! All documents are checked off.'
                        : 'Tap each box below when you have the document ready.',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 10,
                      color: allReady ? AppColors.success : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md + 4),
          ...service.requiredDocuments.map((doc) {
            final isChecked = checkedIds.contains(doc.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm + 2),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: isChecked
                      ? (isDark
                          ? AppColors.primaryContainerDark
                          : AppColors.primaryUltraSoft)
                      : theme.cardTheme.color,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                  border: Border.all(
                    color: isChecked
                        ? theme.colorScheme.primary
                        : (isDark
                            ? AppColors.borderDark
                            : AppColors.borderLight),
                    width: isChecked ? 1.4 : 1,
                  ),
                ),
                child: CheckboxListTile(
                  value: isChecked,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  onChanged: (_) async {
                    final activeRecord =
                        await provider.startOrGetApplication(service.id);
                    await provider.toggleDocumentChecked(
                      activeRecord.id,
                      doc.id,
                    );
                  },
                  title: Text(
                    doc.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      decoration:
                          isChecked ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      doc.isMandatory
                          ? '${doc.details} • Required'
                          : '${doc.details} • Optional',
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ),
            );
          }),
          if (record != null) ...[
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => context.push(
                  AppRoutes.applicationDetailPath(record.id),
                ),
                icon: const Icon(Icons.fact_check_rounded),
                label: const Text('Go to Full Progress Tracker'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
