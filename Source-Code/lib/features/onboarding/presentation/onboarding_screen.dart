import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/benivo_logo.dart';
import '../../../shared/widgets/info_badge.dart';
import '../../../state/app_state_provider.dart';

/// Three-screen Blue & White onboarding walkthrough covering:
/// 1. Government Scheme Information
/// 2. Step-by-Step Government Procedures
/// 3. Learning Through Examples & Testing Knowledge Through Quizzes
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const List<_OnboardingSlide> _slides = [
    _OnboardingSlide(
      icon: Icons.volunteer_activism_rounded,
      accent: AppColors.primary,
      badgeLabel: 'Scheme Information',
      title: 'Understand Schemes\nClearly',
      description:
          'Explore government schemes, benefits, and eligibility rules written '
          'in simple, everyday language so you always know what support you can receive.',
      highlights: [
        _SlideHighlight(
          icon: Icons.verified_rounded,
          label: 'Who can apply',
        ),
        _SlideHighlight(
          icon: Icons.card_giftcard_rounded,
          label: 'Key benefits',
        ),
        _SlideHighlight(
          icon: Icons.translate_rounded,
          label: 'Plain language',
        ),
      ],
      previewCaption: 'Example: Health Card • Scholarships • Senior Benefits',
    ),
    _OnboardingSlide(
      icon: Icons.format_list_numbered_rounded,
      accent: AppColors.secondary,
      badgeLabel: 'Step-by-Step Procedures',
      title: 'Follow Simple\nProcedures',
      description:
          'Every government process is broken down into clear, numbered steps '
          'with a ready-to-use document checklist so nothing gets missed.',
      highlights: [
        _SlideHighlight(
          icon: Icons.looks_one_rounded,
          label: 'Numbered steps',
        ),
        _SlideHighlight(
          icon: Icons.fact_check_rounded,
          label: 'Document list',
        ),
        _SlideHighlight(
          icon: Icons.lightbulb_rounded,
          label: 'Helpful tips',
        ),
      ],
      previewCaption: 'Step 1: Prepare ID → Step 2: Apply → Step 3: Verify',
    ),
    _OnboardingSlide(
      icon: Icons.quiz_rounded,
      accent: AppColors.accentIndigo,
      badgeLabel: 'Examples & Quizzes',
      title: 'Learn with Examples\n& Quizzes',
      description:
          'Practice with real-life citizen examples and test your knowledge '
          'through short, friendly quizzes before you submit your application.',
      highlights: [
        _SlideHighlight(
          icon: Icons.menu_book_rounded,
          label: 'Real examples',
        ),
        _SlideHighlight(
          icon: Icons.quiz_outlined,
          label: 'Quick quizzes',
        ),
        _SlideHighlight(
          icon: Icons.emoji_events_rounded,
          label: 'Build confidence',
        ),
      ],
      previewCaption: 'Learn → Try a quick quiz → Apply with zero confusion',
    ),
  ];

  bool get _isLastPage => _currentPage == _slides.length - 1;

  Future<void> _finishOnboarding() async {
    await context.read<AppStateProvider>().completeOnboarding(asGuest: false);
    if (!mounted) return;
    context.go(AppRoutes.home);
  }

  void _onNext() {
    if (!_isLastPage) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    } else {
      _finishOnboarding();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: isDark
              ? const LinearGradient(
                  colors: [AppColors.backgroundDark, Color(0xFF0E1D34)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                )
              : const LinearGradient(
                  colors: [Colors.white, AppColors.backgroundLight],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.lg,
            ),
            child: Column(
              children: [
                // Top bar with BENIVO logo and Skip button
                Row(
                  children: [
                    const BrandedWordmark(),
                    const Spacer(),
                    TextButton(
                      onPressed: _finishOnboarding,
                      style: TextButton.styleFrom(
                        foregroundColor: theme.colorScheme.primary,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                      ),
                      child: const Text(
                        'Skip',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),

                // Three onboarding pages
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _slides.length,
                    onPageChanged: (index) {
                      setState(() => _currentPage = index);
                    },
                    itemBuilder: (context, index) {
                      final slide = _slides[index];
                      return SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.md,
                        ),
                        child: _OnboardingCard(
                          slide: slide,
                          stepIndex: index + 1,
                          totalSteps: _slides.length,
                        ),
                      );
                    },
                  ),
                ),

                // Animated page indicator dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_slides.length, (index) {
                    final active = index == _currentPage;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 240),
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      width: active ? 30 : 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: active
                            ? theme.colorScheme.primary
                            : (isDark
                                ? AppColors.primaryContainerDark
                                : AppColors.primary.withValues(alpha: 0.2)),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: AppSpacing.lg),

                // Next (screens 1 & 2) / Continue (screen 3) primary button
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _onNext,
                    iconAlignment: IconAlignment.end,
                    icon: Icon(
                      _isLastPage
                          ? Icons.check_circle_outline_rounded
                          : Icons.arrow_forward_rounded,
                    ),
                    label: Text(_isLastPage ? 'Continue' : 'Next'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingCard extends StatelessWidget {
  const _OnboardingCard({
    required this.slide,
    required this.stepIndex,
    required this.totalSteps,
  });

  final _OnboardingSlide slide;
  final int stepIndex;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accent = isDark ? AppColors.primaryOnDark : slide.accent;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: AppColors.primaryDark.withValues(alpha: 0.06),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.xl,
        ),
        child: Column(
          children: [
            // Step badge
            InfoBadge(
              label: '$stepIndex of $totalSteps • ${slide.badgeLabel}',
              backgroundColor: isDark
                  ? AppColors.primaryContainerDark
                  : accent.withValues(alpha: 0.1),
              foregroundColor: accent,
            ),
            const SizedBox(height: AppSpacing.lg),

            // Large rounded icon emblem
            Container(
              width: 118,
              height: 118,
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.primaryContainerDark
                    : accent.withValues(alpha: 0.1),
                shape: BoxShape.circle,
                border: Border.all(
                  color: accent.withValues(alpha: 0.2),
                  width: 2,
                ),
              ),
              child: Icon(
                slide.icon,
                size: 58,
                color: accent,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Title & plain-language description
            Text(
              slide.title,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              slide.description,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.textTheme.bodyMedium?.color,
                height: 1.5,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Visual highlights row
            Wrap(
              alignment: WrapAlignment.center,
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: slide.highlights
                  .map(
                    (item) => InfoBadge(
                      icon: item.icon,
                      label: item.label,
                      backgroundColor: isDark
                          ? AppColors.surfaceElevatedDark
                          : AppColors.primaryUltraSoft,
                      foregroundColor: accent,
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Helpful preview strip
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.primaryContainerDark.withValues(alpha: 0.6)
                    : AppColors.primarySoft.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: Text(
                slide.previewCaption,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.primaryDark,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.icon,
    required this.accent,
    required this.badgeLabel,
    required this.title,
    required this.description,
    required this.highlights,
    required this.previewCaption,
  });

  final IconData icon;
  final Color accent;
  final String badgeLabel;
  final String title;
  final String description;
  final List<_SlideHighlight> highlights;
  final String previewCaption;
}

class _SlideHighlight {
  const _SlideHighlight({required this.icon, required this.label});

  final IconData icon;
  final String label;
}
