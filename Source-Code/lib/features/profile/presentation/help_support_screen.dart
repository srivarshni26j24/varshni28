import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_spacing.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.sm,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          Text(
            'Frequently Asked Questions',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          const Card(
            child: Column(
              children: [
                ExpansionTile(
                  title: Text('Does BENIVO work offline?'),
                  childrenPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: [
                    Text(
                      'Yes. Service guides, required document checklists, bookmarks, '
                      'and tracked procedure progress are stored locally on your device. '
                      'You only need an internet connection to open external official government portals.',
                    ),
                  ],
                ),
                Divider(height: 1),
                ExpansionTile(
                  title: Text('Does BENIVO submit applications for me?'),
                  childrenPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: [
                    Text(
                      'No. BENIVO simplifies procedures by giving you clear steps and '
                      'checklists. Final submissions and payments are always made directly '
                      'on the official government portal.',
                    ),
                  ],
                ),
                Divider(height: 1),
                ExpansionTile(
                  title: Text('Where is my data stored?'),
                  childrenPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: [
                    Text(
                      'All saved checklists, notes, bookmarks, and preferences stay on your '
                      'phone using local storage. No account or login is required.',
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Important Disclaimer', style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: AppSpacing.sm + 4),
                  Expanded(
                    child: Text(
                      AppConstants.disclaimerText,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
