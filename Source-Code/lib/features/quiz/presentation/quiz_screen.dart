import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/info_badge.dart';

/// Friendly Blue & White interactive quiz to help citizens check what they
/// learned about government schemes, documents, and procedures.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _completed = false;

  static const List<_QuizQuestion> _questions = [
    _QuizQuestion(
      category: 'Passport Renewal',
      question:
          'What is a smart step right after submitting a passport renewal form online?',
      options: [
        'Save a PDF copy and confirmation number',
        'Discard the appointment receipt',
        'Skip checking your name spelling',
      ],
      correctIndex: 0,
      explanation:
          'Keeping a copy of the submitted form and confirmation number makes office verification faster and easier.',
    ),
    _QuizQuestion(
      category: 'Documents',
      question:
          'Which document is commonly accepted as proof of current residential address?',
      options: [
        'An old cinema ticket',
        'A recent utility bill or lease agreement',
        'A handwritten note',
      ],
      correctIndex: 1,
      explanation:
          'Official agencies accept verifiable records like a utility bill, bank statement, or signed lease showing your name and address.',
    ),
    _QuizQuestion(
      category: 'Safe Applying',
      question:
          'Where should you complete final government application submissions and fee payments?',
      options: [
        'Through unknown chat links',
        'Directly on the official government portal',
        'By sharing passwords with strangers',
      ],
      correctIndex: 1,
      explanation:
          'Always submit forms and pay official fees only on the verified government website or authorized office.',
    ),
    _QuizQuestion(
      category: 'Health Benefits',
      question:
          'Before uploading income and ID documents for a health benefit scheme, what should you check first?',
      options: [
        'Your household eligibility',
        'The office paint color',
        'Tomorrow’s movie listings',
      ],
      correctIndex: 0,
      explanation:
          'Checking eligibility first saves time and helps you gather only the documents needed for your household.',
    ),
  ];

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      if (index == _questions[_currentIndex].correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      setState(() {
        _completed = true;
      });
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _completed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick Quiz'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: _completed
            ? [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      children: [
                        Container(
                          width: 88,
                          height: 88,
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.primaryContainerDark
                                : AppColors.primarySoft,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.emoji_events_rounded,
                            size: 46,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'Great Job!',
                          style: theme.textTheme.headlineMedium,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          'You answered $_score out of ${_questions.length} correctly.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          _score == _questions.length
                              ? 'You are well prepared to navigate government procedures confidently.'
                              : 'Review the guides anytime and try again to strengthen your score.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: _restartQuiz,
                            icon: const Icon(Icons.replay_rounded),
                            label: const Text('Try Quiz Again'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ]
            : [
                // Progress summary card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Question ${_currentIndex + 1} of ${_questions.length}',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            InfoBadge(
                              icon: Icons.star_rounded,
                              label: 'Score: $_score',
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm + 2),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: (_currentIndex + 1) / _questions.length,
                            minHeight: 9,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md + 4),

                // Question card
                Builder(builder: (context) {
                  final question = _questions[_currentIndex];
                  final answered = _selectedOption != null;
                  final isCorrect = _selectedOption == question.correctIndex;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InfoBadge(label: question.category),
                              const SizedBox(height: AppSpacing.md),
                              Text(
                                question.question,
                                style: theme.textTheme.titleLarge?.copyWith(
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Option tiles
                      ...List.generate(question.options.length, (idx) {
                        final isThisSelected = _selectedOption == idx;
                        final isThisCorrect = idx == question.correctIndex;

                        Color borderColor = isDark
                            ? AppColors.borderDark
                            : AppColors.borderLight;
                        Color bgColor =
                            theme.cardTheme.color ?? Colors.transparent;
                        IconData leadingIcon = Icons.circle_outlined;
                        Color iconColor = theme.colorScheme.primary;

                        if (answered && isThisCorrect) {
                          borderColor = AppColors.success;
                          bgColor = isDark
                              ? const Color(0xFF14332B)
                              : AppColors.successSoft;
                          leadingIcon = Icons.check_circle_rounded;
                          iconColor = AppColors.success;
                        } else if (answered &&
                            isThisSelected &&
                            !isThisCorrect) {
                          borderColor = AppColors.error;
                          bgColor = isDark
                              ? const Color(0xFF3A1D1F)
                              : AppColors.errorSoft;
                          leadingIcon = Icons.cancel_rounded;
                          iconColor = AppColors.error;
                        }

                        return Padding(
                          padding:
                              const EdgeInsets.only(bottom: AppSpacing.sm + 2),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color: bgColor,
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusCard),
                              border: Border.all(
                                color: borderColor,
                                width: answered &&
                                        (isThisCorrect || isThisSelected)
                                    ? 1.6
                                    : 1,
                              ),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusCard),
                              clipBehavior: Clip.antiAlias,
                              child: InkWell(
                                onTap: () => _selectOption(idx),
                                child: Padding(
                                  padding: const EdgeInsets.all(AppSpacing.md),
                                  child: Row(
                                    children: [
                                      Icon(
                                        leadingIcon,
                                        color: iconColor,
                                        size: 24,
                                      ),
                                      const SizedBox(width: AppSpacing.sm + 4),
                                      Expanded(
                                        child: Text(
                                          question.options[idx],
                                          style: theme.textTheme.bodyLarge
                                              ?.copyWith(
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }),

                      // Instant friendly explanation
                      if (answered) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          decoration: BoxDecoration(
                            color: isCorrect
                                ? (isDark
                                    ? const Color(0xFF14332B)
                                    : AppColors.successSoft)
                                : (isDark
                                    ? AppColors.primaryContainerDark
                                    : AppColors.primarySoft),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusCard),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                isCorrect
                                    ? Icons.check_circle_rounded
                                    : Icons.lightbulb_rounded,
                                color: isCorrect
                                    ? AppColors.success
                                    : theme.colorScheme.primary,
                              ),
                              const SizedBox(width: AppSpacing.sm + 4),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      isCorrect ? 'Correct!' : 'Good to know',
                                      style:
                                          theme.textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: isCorrect
                                            ? AppColors.success
                                            : theme.colorScheme.primary,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      question.explanation,
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        FilledButton.icon(
                          onPressed: _nextQuestion,
                          iconAlignment: IconAlignment.end,
                          icon: Icon(
                            _currentIndex < _questions.length - 1
                                ? Icons.arrow_forward_rounded
                                : Icons.flag_rounded,
                          ),
                          label: Text(
                            _currentIndex < _questions.length - 1
                                ? 'Next Question'
                                : 'See Results',
                          ),
                        ),
                      ],
                    ],
                  );
                }),
              ],
      ),
    );
  }
}

class _QuizQuestion {
  const _QuizQuestion({
    required this.category,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String category;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}
