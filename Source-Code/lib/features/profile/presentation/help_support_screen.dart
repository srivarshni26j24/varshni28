import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/section_header.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          // Friendly 3-step intro card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'How to use BENIVO',
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  const _HowToRow(
                    step: '1',
                    title: 'Choose a service',
                    detail: 'Pick a topic from Home or search by name.',
                  ),
                  const SizedBox(height: AppSpacing.sm + 4),
                  const _HowToRow(
                    step: '2',
                    title: 'Check your documents',
                    detail: 'Tick off each ID, form, or photo you need.',
                  ),
                  const SizedBox(height: AppSpacing.sm + 4),
                  const _HowToRow(
                    step: '3',
                    title: 'Follow & apply safely',
                    detail:
                        'Track every step here, then visit the official website.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          const SectionHeader(title: 'Common Questions'),
          const SizedBox(height: AppSpacing.sm + 2),
          const Card(
            child: Column(
              children: [
                ExpansionTile(
                  title: Text('Does BENIVO work without internet?'),
                  childrenPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: [
                    Text(
                      'Yes. All guides, document checklists, bookmarks, and saved notes stay on your device. Internet is only needed when opening an official government website.',
                    ),
                  ],
                ),
                Divider(height: 1),
                ExpansionTile(
                  title: Text('Can I make the text bigger?'),
                  childrenPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: [
                    Text(
                      'Yes. Go to the Profile tab and turn on "Larger Reading Text" for easier reading across every screen.',
                    ),
                  ],
                ),
                Divider(height: 1),
                ExpansionTile(
                  title: Text('Does BENIVO submit applications for me?'),
                  childrenPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: [
                    Text(
                      'No. BENIVO explains procedures clearly so you feel prepared. Final submissions and fees always happen directly on the official government website.',
                    ),
                  ],
                ),
                Divider(height: 1),
                ExpansionTile(
                  title: Text('Is my information private?'),
                  childrenPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: [
                    Text(
                      'Yes. Everything you tick off or write in your notes stays on your own phone. No account or login is required.',
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          const SectionHeader(title: 'Important Notice'),
          const SizedBox(height: AppSpacing.sm + 2),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.primaryContainerDark
                  : AppColors.primarySoft,
              borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_rounded,
                  color: isDark ? AppColors.primaryOnDark : AppColors.primary,
                ),
                const SizedBox(width: AppSpacing.sm + 4),
                Expanded(
                  child: Text(
                    AppConstants.disclaimerText,
                    style: theme.textTheme.bodyMedium?.copyWith(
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
      ),
    );
  }
}

class _HowToRow extends StatelessWidget {
  const _HowToRow({
    required this.step,
    required this.title,
    required this.detail,
  });

  final String step;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 30,
          height: 30,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            shape: BoxShape.circle,
          ),
          child: Text(
            step,
            style: TextStyle(
              color: theme.colorScheme.onPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm + 4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(detail, style: theme.textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
