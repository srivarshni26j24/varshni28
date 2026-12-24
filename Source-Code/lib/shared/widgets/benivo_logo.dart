import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_colors.dart';

/// Brand mark for BENIVO representing structured, verified civic procedures.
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
    final iconSize = size * 0.56;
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
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(size * 0.26),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 6),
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
            right: size * 0.14,
            bottom: size * 0.14,
            child: Container(
              width: size * 0.26,
              height: size * 0.26,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.secondary,
                  width: 1.5,
                ),
              ),
              child: Icon(
                Icons.check_rounded,
                size: size * 0.16,
                color: AppColors.secondary,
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
        const BenivoLogo(size: 32),
        const SizedBox(width: AppSpacing.sm),
        Text(
          'BENIVO',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
            color: theme.colorScheme.primary,
          ),
        ),
      ],
    );
  }
}
