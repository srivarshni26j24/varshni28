import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_colors.dart';

/// Brand mark for BENIVO representing trusted, simplified civic guidance.
class BenivoLogo extends StatelessWidget {
  const BenivoLogo({
    super.key,
    this.size = 64,
    this.showBackground = true,
  });

  final double size;
  final bool showBackground;

  @override
  Widget build(BuildContext context) {
    final iconSize = size * 0.54;
    if (!showBackground) {
      return Icon(
        Icons.account_balance_rounded,
        size: iconSize,
        color: AppColors.primary,
      );
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.28),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.account_balance_rounded,
            size: iconSize,
            color: Colors.white,
          ),
          Positioned(
            right: size * 0.13,
            bottom: size * 0.13,
            child: Container(
              width: size * 0.28,
              height: size * 0.28,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryDark.withValues(alpha: 0.2),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Icon(
                Icons.check_rounded,
                size: size * 0.18,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BrandedWordmark extends StatelessWidget {
  const BrandedWordmark({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const BenivoLogo(size: 36),
        const SizedBox(width: AppSpacing.sm + 2),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'BENIVO',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: 1.1,
                height: 1.05,
                color: theme.colorScheme.primary,
              ),
            ),
            Text(
              'Civic Guide',
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                height: 1.1,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
