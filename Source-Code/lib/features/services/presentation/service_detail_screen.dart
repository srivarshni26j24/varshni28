import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
import '../../../shared/widgets/empty_state_view.dart';
import '../../../state/services_provider.dart';

class ServiceDetailScreen extends StatelessWidget {
  const ServiceDetailScreen({
    super.key,
    required this.serviceId,
  });

  final String serviceId;

  Future<void> _openPortal(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open the official portal on this device.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<ServicesProvider>();
    final service = provider.getServiceById(serviceId);

    if (service == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Service Guide')),
        body: EmptyStateView(
          icon: Icons.help_outline_rounded,
          title: 'Service not found',
          message: 'This procedure guide is no longer available.',
          actionLabel: 'Browse services',
          onAction: () => context.go(AppRoutes.services),
        ),
      );
    }

    final isBookmarked = provider.isBookmarked(service.id);
    final existingRecord = provider.getRecordForService(service.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Procedure Guide'),
        actions: [
          IconButton(
            tooltip: isBookmarked ? 'Remove bookmark' : 'Save service',
            onPressed: () => provider.toggleBookmark(service.id),
            icon: Icon(
              isBookmarked
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
            ),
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
          Text(service.title, style: theme.textTheme.headlineMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(
            service.department,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(service.shortSummary, style: theme.textTheme.bodyLarge),
          const SizedBox(height: AppSpacing.md),

          // Key facts card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  _FactRow(
                    icon: Icons.schedule_rounded,
                    label: 'Estimated timeline',
                    value: service.estimatedTimeline,
                  ),
                  const Divider(height: AppSpacing.lg),
                  _FactRow(
                    icon: Icons.payments_outlined,
                    label: 'Estimated fee',
                    value: service.estimatedFee,
                  ),
                  const Divider(height: AppSpacing.lg),
                  _FactRow(
                    icon: Icons.public_rounded,
                    label: 'Application mode',
                    value: service.mode,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Required documents preview
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Required Documents (${service.requiredDocuments.length})',
                style: theme.textTheme.titleMedium,
              ),
              TextButton(
                onPressed: () =>
                    context.push(AppRoutes.serviceChecklistPath(service.id)),
                child: const Text('Open checklist'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          ...service.requiredDocuments.map(
            (doc) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Card(
                child: ListTile(
                  leading: Icon(
                    doc.isMandatory
                        ? Icons.fact_check_outlined
                        : Icons.note_add_outlined,
                    color: theme.colorScheme.primary,
                  ),
                  title: Text(doc.name, style: theme.textTheme.titleSmall),
                  subtitle: Text(doc.details, style: theme.textTheme.bodySmall),
                  trailing: doc.isMandatory
                      ? const Chip(
                          label: Text('Required'),
                          visualDensity: VisualDensity.compact,
                        )
                      : const Chip(
                          label: Text('Optional'),
                          visualDensity: VisualDensity.compact,
                        ),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Step-by-step instructions
          Text(
            'Step-by-Step Procedure',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          ...service.steps.map(
            (step) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm + 4),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: theme.colorScheme.onPrimary,
                        child: Text(
                          '${step.order}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm + 4),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(step.title, style: theme.textTheme.titleSmall),
                            const SizedBox(height: 4),
                            Text(
                              step.description,
                              style: theme.textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Estimated time: ${step.estimatedTime}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (step.tip != null) ...[
                              const SizedBox(height: AppSpacing.sm),
                              Container(
                                padding: const EdgeInsets.all(AppSpacing.sm),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.tertiary
                                      .withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusSm,
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.lightbulb_outline_rounded,
                                      size: 16,
                                      color: theme.colorScheme.tertiary,
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        step.tip!,
                                        style: theme.textTheme.bodySmall,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Actions
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () async {
                final record =
                    await provider.startOrGetApplication(service.id);
                if (!context.mounted) return;
                context.push(AppRoutes.applicationDetailPath(record.id));
              },
              icon: Icon(
                existingRecord != null
                    ? Icons.assignment_turned_in_outlined
                    : Icons.play_arrow_rounded,
              ),
              label: Text(
                existingRecord != null
                    ? 'Open Progress Tracker'
                    : 'Start Tracking Procedure',
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _openPortal(context, service.officialPortalUrl),
              icon: const Icon(Icons.open_in_new_rounded),
              label: const Text('Visit Official Portal'),
            ),
          ),
        ],
      ),
    );
  }
}

class _FactRow extends StatelessWidget {
  const _FactRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 20, color: theme.colorScheme.primary),
        const SizedBox(width: AppSpacing.sm + 4),
        Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: theme.textTheme.titleSmall,
          ),
        ),
      ],
    );
  }
}
