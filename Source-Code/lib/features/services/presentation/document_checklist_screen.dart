import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
import '../../../shared/widgets/empty_state_view.dart';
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
    final provider = context.watch<ServicesProvider>();
    final service = provider.getServiceById(serviceId);

    if (service == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Document Checklist')),
        body: EmptyStateView(
          icon: Icons.help_outline_rounded,
          title: 'Service not found',
          message: 'Unable to load required documents for this service.',
          actionLabel: 'Back to Services',
          onAction: () => context.go(AppRoutes.services),
        ),
      );
    }

    final record = provider.getRecordForService(service.id);
    final checkedIds = record?.checkedDocumentIds.toSet() ?? <String>{};
    final doneCount = service.requiredDocuments
        .where((doc) => checkedIds.contains(doc.id))
        .length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Checklist'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.sm,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(service.title, style: theme.textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '$doneCount of ${service.requiredDocuments.length} documents ready',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: service.requiredDocuments.isEmpty
                          ? 0
                          : doneCount / service.requiredDocuments.length,
                      minHeight: 8,
                      color: theme.colorScheme.secondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          ...service.requiredDocuments.map((doc) {
            final isChecked = checkedIds.contains(doc.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Card(
                child: CheckboxListTile(
                  value: isChecked,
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
                    style: theme.textTheme.titleSmall?.copyWith(
                      decoration:
                          isChecked ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Text(
                    doc.isMandatory
                        ? '${doc.details} (Required)'
                        : '${doc.details} (Optional)',
                    style: theme.textTheme.bodySmall,
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ),
            );
          }),
          const SizedBox(height: AppSpacing.md),
          if (record != null)
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => context.push(
                  AppRoutes.applicationDetailPath(record.id),
                ),
                child: const Text('Go to Progress Tracker'),
              ),
            ),
        ],
      ),
    );
  }
}
