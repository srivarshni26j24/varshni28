import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/application_record.dart';
import '../../../shared/widgets/empty_state_view.dart';
import '../../../state/services_provider.dart';

class ApplicationDetailScreen extends StatefulWidget {
  const ApplicationDetailScreen({
    super.key,
    required this.recordId,
  });

  final String recordId;

  @override
  State<ApplicationDetailScreen> createState() =>
      _ApplicationDetailScreenState();
}

class _ApplicationDetailScreenState extends State<ApplicationDetailScreen> {
  final TextEditingController _notesController = TextEditingController();
  bool _notesInitialized = false;

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<ServicesProvider>();
    final record = provider.getRecordById(widget.recordId);

    if (record == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Application Tracker')),
        body: EmptyStateView(
          icon: Icons.assignment_late_outlined,
          title: 'Record not found',
          message: 'This tracked procedure may have been removed.',
          actionLabel: 'Back to Tracker',
          onAction: () => context.go(AppRoutes.applications),
        ),
      );
    }

    final service = provider.getServiceById(record.serviceId);
    if (service == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Application Tracker')),
        body: const EmptyStateView(
          icon: Icons.error_outline_rounded,
          title: 'Service unavailable',
          message: 'Could not load guide details for this record.',
        ),
      );
    }

    if (!_notesInitialized) {
      _notesController.text = record.notes;
      _notesInitialized = true;
    }

    final progress = record.calculateProgress(
      totalDocuments: service.requiredDocuments.length,
      totalSteps: service.steps.length,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Track Progress'),
        actions: [
          IconButton(
            tooltip: 'Remove tracked procedure',
            icon: const Icon(Icons.delete_outline_rounded),
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Remove tracker?'),
                  content: const Text(
                    'Your saved checklist progress and notes for this procedure will be removed.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(dialogContext).pop(false),
                      child: const Text('Cancel'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.of(dialogContext).pop(true),
                      child: const Text('Remove'),
                    ),
                  ],
                ),
              );
              if (confirmed != true || !context.mounted) return;
              await provider.removeApplication(record.id);
              if (!context.mounted) return;
              context.go(AppRoutes.applications);
            },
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
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(service.title, style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 4),
                  Text(service.department, style: theme.textTheme.bodySmall),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Overall progress', style: theme.textTheme.titleSmall),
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
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.sm,
                    children: ApplicationStatus.values.map((status) {
                      return ChoiceChip(
                        label: Text(status.label),
                        selected: record.status == status,
                        onSelected: (_) => provider.updateApplicationStatus(
                          record.id,
                          status,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          Text('Documents Checklist', style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          ...service.requiredDocuments.map((doc) {
            final checked = record.checkedDocumentIds.contains(doc.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Card(
                child: CheckboxListTile(
                  value: checked,
                  onChanged: (_) =>
                      provider.toggleDocumentChecked(record.id, doc.id),
                  title: Text(
                    doc.name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      decoration: checked ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Text(doc.details, style: theme.textTheme.bodySmall),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ),
            );
          }),
          const SizedBox(height: AppSpacing.lg),

          Text('Procedure Steps', style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          ...service.steps.map((step) {
            final completed = record.completedStepOrders.contains(step.order);
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Card(
                child: CheckboxListTile(
                  value: completed,
                  onChanged: (_) =>
                      provider.toggleStepCompleted(record.id, step.order),
                  title: Text(
                    'Step ${step.order}: ${step.title}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      decoration:
                          completed ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Text(
                    step.description,
                    style: theme.textTheme.bodySmall,
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ),
            );
          }),
          const SizedBox(height: AppSpacing.lg),

          Text('Personal Notes', style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          TextField(
            controller: _notesController,
            minLines: 3,
            maxLines: 5,
            decoration: const InputDecoration(
              hintText:
                  'Appointment date, reference number, office counter notes...',
            ),
            onChanged: (value) =>
                provider.updateApplicationNotes(record.id, value),
          ),
        ],
      ),
    );
  }
}
