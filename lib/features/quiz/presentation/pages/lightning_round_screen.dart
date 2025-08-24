import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/question.dart';

class LightningRoundScreen extends StatefulWidget {
  const LightningRoundScreen({super.key});

  @override
  State<LightningRoundScreen> createState() => _LightningRoundScreenState();
}

class _LightningRoundScreenState extends State<LightningRoundScreen>
    with TickerProviderStateMixin {
  late AnimationController _timerController;
  late AnimationController _pulseController;
  late AnimationController _shakeController;
  
  Timer? _questionTimer;
  int _currentQuestionIndex = 0;
  int _score = 0;
  int _streak = 0;
  int _maxStreak = 0;
  int _timeRemaining = 60;
  bool _isAnswered = false;
  bool _isCorrect = false;
  bool _isGameOver = false;

  // Sample questions for demonstration
  final List<Question> _questions = [
    Question(
      id: '1',
      type: QuestionType.multipleChoice,
      prompt: 'What is the capital of France?',
      options: ['London', 'Berlin', 'Paris', 'Madrid'],
      correctAnswerIndex: 2,
      category: 'Geography',
      difficulty: QuestionDifficulty.easy,
      tags: ['geography', 'capitals', 'europe'],
      timeLimit: 10,
      points: 10,
    ),
    Question(
      id: '2',
      type: QuestionType.multipleChoice,
      prompt: 'Which planet is known as the Red Planet?',
      options: ['Venus', 'Mars', 'Jupiter', 'Saturn'],
      correctAnswerIndex: 1,
      category: 'Science',
      difficulty: QuestionDifficulty.easy,
      tags: ['science', 'planets', 'space'],
      timeLimit: 10,
      points: 10,
    ),
    Question(
      id: '3',
      type: QuestionType.multipleChoice,
      prompt: 'What is the largest ocean on Earth?',
      options: ['Atlantic', 'Indian', 'Arctic', 'Pacific'],
      correctAnswerIndex: 3,
      category: 'Geography',
      difficulty: QuestionDifficulty.medium,
      tags: ['geography', 'oceans', 'earth'],
      timeLimit: 8,
      points: 15,
    ),
    Question(
      id: '4',
      type: QuestionType.multipleChoice,
      prompt: 'Who painted the Mona Lisa?',
      options: ['Van Gogh', 'Da Vinci', 'Picasso', 'Rembrandt'],
      correctAnswerIndex: 1,
      category: 'Art',
      difficulty: QuestionDifficulty.medium,
      tags: ['art', 'painting', 'renaissance'],
      timeLimit: 8,
      points: 15,
    ),
    Question(
      id: '5',
      type: QuestionType.multipleChoice,
      prompt: 'What is the chemical symbol for gold?',
      options: ['Ag', 'Au', 'Fe', 'Cu'],
      correctAnswerIndex: 1,
      category: 'Science',
      difficulty: QuestionDifficulty.hard,
      tags: ['science', 'chemistry', 'elements'],
      timeLimit: 6,
      points: 20,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _timerController = AnimationController(
      duration: const Duration(seconds: 60),
      vsync: this,
    );

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _startGame();
  }

  @override
  void dispose() {
    _timerController.dispose();
    _pulseController.dispose();
    _shakeController.dispose();
    _questionTimer?.cancel();
    super.dispose();
  }

  void _startGame() {
    _timerController.forward();
    _startQuestionTimer();
  }

  void _startQuestionTimer() {
    _questionTimer?.cancel();
    _questionTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _timeRemaining--;
        });

        if (_timeRemaining <= 0) {
          _endGame();
          timer.cancel();
        }
      }
    });
  }

  void _answerQuestion(int selectedIndex) {
    if (_isAnswered) return;

    final currentQuestion = _questions[_currentQuestionIndex];
    final isCorrect = selectedIndex == currentQuestion.correctAnswerIndex;

    setState(() {
      _isAnswered = true;
      _isCorrect = isCorrect;
    });

    // Visual feedback
    if (isCorrect) {
      _pulseController.forward();
    } else {
      _shakeController.forward();
    }

    // Update score and streak
    if (isCorrect) {
      final basePoints = currentQuestion.points;
      final streakBonus = (_streak * 0.1).round();
      final timeBonus = (_timeRemaining * 0.5).round();
      final totalPoints = basePoints + streakBonus + timeBonus;

      setState(() {
        _score += totalPoints;
        _streak++;
        if (_streak > _maxStreak) {
          _maxStreak = _streak;
        }
      });
    } else {
      setState(() {
        _streak = 0;
      });
    }

    // Show result for 2 seconds, then next question
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted && !_isGameOver) {
        _nextQuestion();
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _isAnswered = false;
        _isCorrect = false;
      });
      _startQuestionTimer();
    } else {
      _endGame();
    }
  }

  void _endGame() {
    setState(() {
      _isGameOver = true;
    });
    _questionTimer?.cancel();
    _timerController.stop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    if (_isGameOver) {
      return _buildGameOverScreen(theme, isDark);
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.primaryPurple.withOpacity(0.1),
              AppTheme.primaryBlue.withOpacity(0.1),
              AppTheme.primaryGreen.withOpacity(0.1),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header with timer and score
              _buildHeader(theme, isDark),

              // Question section
              Expanded(
                child: _buildQuestionSection(theme, isDark),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingM),
      decoration: AppTheme.glassmorphismDecoration(
        isDark: isDark,
        borderRadius: AppTheme.radiusL,
      ),
      child: Row(
        children: [
          // Timer
          Expanded(
            child: Column(
              children: [
                Text(
                  'Time Remaining',
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: AppTheme.spacingS),
                CircularPercentIndicator(
                  radius: 30,
                  lineWidth: 4,
                  percent: _timeRemaining / 60,
                  center: Text(
                    '$_timeRemaining',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: _timeRemaining <= 10 ? AppTheme.primaryRed : null,
                    ),
                  ),
                  progressColor: _timeRemaining <= 10
                      ? AppTheme.primaryRed
                      : AppTheme.primaryGreen,
                  backgroundColor: theme.colorScheme.onSurface.withOpacity(0.1),
                )
                    .animate(target: _timeRemaining <= 10 ? 1 : 0)
                    .scale(duration: 500.ms)
                    .then()
                    .scale(duration: 500.ms, begin: const Offset(1, 1)),
              ],
            ),
          ),

          // Score
          Expanded(
            child: Column(
              children: [
                Text(
                  'Score',
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: AppTheme.spacingS),
                Text(
                  '$_score',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    background: Paint()
                      ..shader = AppTheme.primaryGradient.createShader(
                        const Rect.fromLTWH(0, 0, 100, 50),
                      ),
                  ),
                ),
              ],
            ),
          ),

          // Streak
          Expanded(
            child: Column(
              children: [
                Text(
                  'Streak',
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: AppTheme.spacingS),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.local_fire_department,
                      color: AppTheme.primaryOrange,
                      size: 24,
                    ),
                    const SizedBox(width: AppTheme.spacingXS),
                    Text(
                      '$_streak',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryOrange,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: -0.3);
  }

  Widget _buildQuestionSection(ThemeData theme, bool isDark) {
    final currentQuestion = _questions[_currentQuestionIndex];

    return Container(
      margin: const EdgeInsets.all(AppTheme.spacingM),
      child: Column(
        children: [
          // Question card
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppTheme.spacingXL),
              decoration: AppTheme.glassmorphismDecoration(
                isDark: isDark,
                borderRadius: AppTheme.radiusXL,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Difficulty indicator
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.spacingM,
                      vertical: AppTheme.spacingS,
                    ),
                    decoration: BoxDecoration(
                      gradient: AppTheme.getDifficultyGradient(
                          currentQuestion.difficulty),
                      borderRadius: BorderRadius.circular(AppTheme.radiusM),
                    ),
                    child: Text(
                      currentQuestion.difficulty.name.toUpperCase(),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppTheme.spacingL),

                  // Question text
                  Text(
                    currentQuestion.prompt,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppTheme.spacingL),

                  // Question number
                  Text(
                    'Question ${_currentQuestionIndex + 1} of ${_questions.length}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
          ).animate().fadeIn().slideY(begin: 0.3, delay: 400.ms),

          const SizedBox(height: AppTheme.spacingL),

          // Answer options
          Expanded(
            flex: 3,
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppTheme.spacingM,
                mainAxisSpacing: AppTheme.spacingM,
                childAspectRatio: 1.5,
              ),
              itemCount: currentQuestion.options.length,
              itemBuilder: (context, index) {
                return _buildAnswerOption(
                  theme,
                  isDark,
                  currentQuestion,
                  index,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnswerOption(
    ThemeData theme,
    bool isDark,
    Question question,
    int optionIndex,
  ) {
    final option = question.options[optionIndex];
    final isCorrect = optionIndex == question.correctAnswerIndex;
    final isSelected =
        _isAnswered && optionIndex == question.correctAnswerIndex;
    final isWrong =
        _isAnswered && !isCorrect && optionIndex == question.correctAnswerIndex;

    Color backgroundColor;
    Color borderColor;
    Color textColor;

    if (_isAnswered) {
      if (isCorrect) {
        backgroundColor = AppTheme.primaryGreen.withOpacity(0.2);
        borderColor = AppTheme.primaryGreen;
        textColor = AppTheme.primaryGreen;
      } else if (isWrong) {
        backgroundColor = AppTheme.primaryRed.withOpacity(0.2);
        borderColor = AppTheme.primaryRed;
        textColor = AppTheme.primaryRed;
      } else {
        backgroundColor = theme.colorScheme.onSurface.withOpacity(0.1);
        borderColor = Colors.transparent;
        textColor = theme.colorScheme.onSurface;
      }
    } else {
      backgroundColor = theme.colorScheme.onSurface.withOpacity(0.05);
      borderColor = Colors.transparent;
      textColor = theme.colorScheme.onSurface;
    }

    return GestureDetector(
      onTap: _isAnswered ? null : () => _answerQuestion(optionIndex),
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(AppTheme.radiusL),
          border: Border.all(
            color: borderColor,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: borderColor.withOpacity(0.3),
              blurRadius: _isAnswered ? 10 : 0,
              spreadRadius: _isAnswered ? 2 : 0,
            ),
          ],
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppTheme.spacingM),
            child: Text(
              option,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    )
        .animate(target: _isAnswered && isCorrect ? 1 : 0)
        .scale(
            duration: 300.ms,
            begin: const Offset(1, 1),
            end: const Offset(1.05, 1.05))
        .then()
        .scale(
            duration: 300.ms,
            begin: const Offset(1.05, 1.05),
            end: const Offset(1, 1));
  }

  Widget _buildGameOverScreen(ThemeData theme, bool isDark) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: AppTheme.primaryGradient,
        ),
        child: SafeArea(
          child: Center(
            child: Container(
              margin: const EdgeInsets.all(AppTheme.spacingL),
              padding: const EdgeInsets.all(AppTheme.spacingXL),
              decoration: AppTheme.glassmorphismDecoration(
                isDark: isDark,
                borderRadius: AppTheme.radiusXXL,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Trophy icon
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      gradient: AppTheme.primaryGradient,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryPurple.withOpacity(0.3),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.emoji_events,
                      size: 50,
                      color: Colors.white,
                    ),
                  )
                      .animate()
                      .scale(duration: 1.seconds, curve: AppTheme.bounceCurve),

                  const SizedBox(height: AppTheme.spacingXL),

                  // Game over title
                  Text(
                    'Game Over!',
                    style: theme.textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      background: Paint()
                        ..shader = AppTheme.primaryGradient.createShader(
                          const Rect.fromLTWH(0, 0, 200, 50),
                        ),
                    ),
                  ).animate().fadeIn().slideY(begin: 0.3, delay: 300.ms),

                  const SizedBox(height: AppTheme.spacingL),

                  // Final score
                  Text(
                    'Final Score: $_score',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn().slideY(begin: 0.3, delay: 500.ms),

                  const SizedBox(height: AppTheme.spacingM),

                  // Stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildFinalStat(theme, 'Max Streak', '$_maxStreak',
                          Icons.local_fire_department),
                      _buildFinalStat(theme, 'Questions',
                          '${_questions.length}', Icons.quiz),
                      _buildFinalStat(theme, 'Time', '${60 - _timeRemaining}s',
                          Icons.timer),
                    ],
                  ).animate().fadeIn().slideY(begin: 0.3, delay: 700.ms),

                  const SizedBox(height: AppTheme.spacingXL),

                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primaryPurple,
                            padding: const EdgeInsets.symmetric(
                                vertical: AppTheme.spacingL),
                          ),
                          child: const Text('Play Again'),
                        ),
                      ),
                      const SizedBox(width: AppTheme.spacingM),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                vertical: AppTheme.spacingL),
                          ),
                          child: const Text('Home'),
                        ),
                      ),
                    ],
                  ).animate().fadeIn().slideY(begin: 0.3, delay: 900.ms),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFinalStat(
      ThemeData theme, String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppTheme.primaryPurple,
          size: 24,
        ),
        const SizedBox(height: AppTheme.spacingS),
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}
