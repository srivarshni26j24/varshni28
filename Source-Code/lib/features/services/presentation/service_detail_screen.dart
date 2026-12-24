import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/empty_state_view.dart';
import '../../../shared/widgets/info_badge.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../state/services_provider.dart';

class ServiceDetailScreen extends StatefulWidget {
  const ServiceDetailScreen({
    super.key,
    required this.serviceId,
  });

  final String serviceId;

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<ServicesProvider>().recordServiceView(widget.serviceId);
    });
  }

  Future<void> _openPortal(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open the official website on this device.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final provider = context.watch<ServicesProvider>();
    final service = provider.getServiceById(widget.serviceId);

    if (service == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Service Guide')),
        body: EmptyStateView(
          icon: Icons.help_outline_rounded,
          title: 'Service not found',
          message: 'This guide is currently unavailable.',
          actionLabel: 'Browse Services',
          onAction: () => context.go(AppRoutes.services),
        ),
      );
    }

    final category = provider.getCategoryById(service.categoryId);
    final isBookmarked = provider.isBookmarked(service.id);
    final existingRecord = provider.getRecordForService(service.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Service Guide'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: IconButton(
              tooltip: isBookmarked ? 'Remove saved guide' : 'Save guide',
              onPressed: () => provider.toggleBookmark(service.id),
              icon: Icon(
                isBookmarked
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                color: theme.colorScheme.primary,
              ),
            ),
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
          // Clean royal-blue header summary card
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: AppColors.heroGradient,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              boxShadow: isDark
                  ? null
                  : [
                      BoxShadow(
                        color: AppColors.primaryDark.withValues(alpha: 0.2),
                        blurRadius: 18,
                        offset: const Offset(0, 6),
                      ),
                    ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        child: Icon(
                          category?.icon ?? Icons.description_rounded,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm + 4),
                      Expanded(
                        child: Text(
                          service.department,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: Colors.white.withValues(alpha: 0.92),
                            fontSize: 13.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    service.title,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    service.shortSummary,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.white.withValues(alpha: 0.92),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Easy-to-read key facts card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  _FactRow(
                    icon: Icons.schedule_rounded,
                    label: 'Expected time',
                    value: service.estimatedTimeline,
                  ),
                  const Divider(height: AppSpacing.lg),
                  _FactRow(
                    icon: Icons.payments_outlined,
                    label: 'Typical fee',
                    value: service.estimatedFee,
                  ),
                  const Divider(height: AppSpacing.lg),
                  _FactRow(
                    icon: Icons.public_rounded,
                    label: 'How to apply',
                    value: service.mode,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Required documents section
          SectionHeader(
            title: 'Documents Needed (${service.requiredDocuments.length})',
            subtitle: 'Keep these ready before starting',
            actionLabel: 'Checklist',
            onAction: () =>
                context.push(AppRoutes.serviceChecklistPath(service.id)),
          ),
          const SizedBox(height: AppSpacing.sm + 2),
          ...service.requiredDocuments.map(
            (doc) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm + 2),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(9),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.primaryContainerDark
                              : AppColors.primarySoft,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        child: Icon(
                          doc.isMandatory
                              ? Icons.fact_check_rounded
                              : Icons.note_add_outlined,
                          size: 22,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm + 4),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              doc.name,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(doc.details, style: theme.textTheme.bodySmall),
                            const SizedBox(height: 6),
                            InfoBadge(
                              label: doc.isMandatory ? 'Required' : 'Optional',
                              backgroundColor: doc.isMandatory
                                  ? (isDark
                                      ? AppColors.primaryContainerDark
                                      : AppColors.primarySoft)
                                  : (isDark
                                      ? AppColors.surfaceElevatedDark
                                      : AppColors.backgroundLight),
                              foregroundColor: doc.isMandatory
                                  ? (isDark
                                      ? AppColors.primaryOnDark
                                      : AppColors.primaryDark)
                                  : theme.textTheme.bodySmall?.color,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Step-by-step instructions
          const SectionHeader(
            title: 'Easy Step-by-Step Guide',
            subtitle: 'Follow each step in order',
          ),
          const SizedBox(height: AppSpacing.sm + 2),
          ...service.steps.map(
            (step) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm + 4),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${step.order}',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: theme.colorScheme.onPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm + 4),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              step.title,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              step.description,
                              style: theme.textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 8),
                            InfoBadge(
                              icon: Icons.timer_outlined,
                              label: 'About ${step.estimatedTime}',
                            ),
                            if (step.tip != null) ...[
                              const SizedBox(height: AppSpacing.sm + 2),
                              Container(
                                padding: const EdgeInsets.all(AppSpacing.sm + 4),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? AppColors.primaryContainerDark
                                      : AppColors.secondarySoft,
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusMd,
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.lightbulb_rounded,
                                      size: 18,
                                      color: isDark
                                          ? AppColors.primaryOnDark
                                          : AppColors.primaryDark,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        'Helpful tip: ${step.tip!}',
                                        style: theme.textTheme.bodySmall?.copyWith(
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

          // Clear large action buttons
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
                    ? Icons.fact_check_rounded
                    : Icons.play_arrow_rounded,
              ),
              label: Text(
                existingRecord != null
                    ? 'Open My Progress Tracker'
                    : 'Start Tracking This Guide',
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm + 2),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _openPortal(context, service.officialPortalUrl),
              icon: const Icon(Icons.open_in_new_rounded),
              label: const Text('Open Official Website'),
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
    final isDark = theme.brightness == Brightness.dark;
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.primaryContainerDark
                : AppColors.primarySoft,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          ),
          child: Icon(icon, size: 20, color: theme.colorScheme.primary),
        ),
        const SizedBox(width: AppSpacing.sm + 4),
        Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
