import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/application_record.dart';
import '../../../shared/widgets/empty_state_view.dart';
import '../../../shared/widgets/section_header.dart';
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
    final isDark = theme.brightness == Brightness.dark;
    final provider = context.watch<ServicesProvider>();
    final record = provider.getRecordById(widget.recordId);

    if (record == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Track Progress')),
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
        appBar: AppBar(title: const Text('Track Progress')),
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
    final isDone = record.status == ApplicationStatus.completed;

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
                  Text(service.title, style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 4),
                  Text(service.department, style: theme.textTheme.bodySmall),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Overall progress',
                        style: theme.textTheme.titleSmall,
                      ),
                      Text(
                        Formatters.formatProgressPercent(progress),
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: isDone
                              ? AppColors.success
                              : theme.colorScheme.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 11,
                      color: isDone ? AppColors.success : null,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Current status',
                    style: theme.textTheme.labelMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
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

          const SectionHeader(
            title: '1. Documents Checklist',
            subtitle: 'Check each item once you have it ready',
          ),
          const SizedBox(height: AppSpacing.sm + 2),
          ...service.requiredDocuments.map((doc) {
            final checked = record.checkedDocumentIds.contains(doc.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm + 2),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: checked
                      ? (isDark
                          ? AppColors.primaryContainerDark
                          : AppColors.primaryUltraSoft)
                      : theme.cardTheme.color,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                  border: Border.all(
                    color: checked
                        ? theme.colorScheme.primary
                        : (isDark
                            ? AppColors.borderDark
                            : AppColors.borderLight),
                  ),
                ),
                child: CheckboxListTile(
                  value: checked,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs + 2,
                  ),
                  onChanged: (_) =>
                      provider.toggleDocumentChecked(record.id, doc.id),
                  title: Text(
                    doc.name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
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

          const SectionHeader(
            title: '2. Procedure Steps',
            subtitle: 'Mark each step as you finish it',
          ),
          const SizedBox(height: AppSpacing.sm + 2),
          ...service.steps.map((step) {
            final completed = record.completedStepOrders.contains(step.order);
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm + 2),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: completed
                      ? (isDark
                          ? AppColors.primaryContainerDark
                          : AppColors.primaryUltraSoft)
                      : theme.cardTheme.color,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                  border: Border.all(
                    color: completed
                        ? theme.colorScheme.primary
                        : (isDark
                            ? AppColors.borderDark
                            : AppColors.borderLight),
                  ),
                ),
                child: CheckboxListTile(
                  value: completed,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs + 2,
                  ),
                  onChanged: (_) =>
                      provider.toggleStepCompleted(record.id, step.order),
                  title: Text(
                    'Step ${step.order}: ${step.title}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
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

          const SectionHeader(
            title: '3. Personal Notes',
            subtitle: 'Write down dates, counter numbers, or reminders',
          ),
          const SizedBox(height: AppSpacing.sm + 2),
          TextField(
            controller: _notesController,
            minLines: 3,
            maxLines: 5,
            decoration: const InputDecoration(
              hintText:
                  'Example: Appointment on Monday at 10:30 AM, Window 4...',
            ),
            onChanged: (value) =>
                provider.updateApplicationNotes(record.id, value),
          ),
        ],
      ),
    );
  }
}
