import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../quiz/domain/entities/question.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _waveController;
  late AnimationController _particleController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _waveController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();

    _particleController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _waveController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
                    const Color(0xFF0F172A),
                    const Color(0xFF1E293B),
                    const Color(0xFF334155),
                  ]
                : [
                    const Color(0xFFF1F5F9),
                    const Color(0xFFE2E8F0),
                    const Color(0xFFCBD5E1),
                  ],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // App Bar
              SliverAppBar(
                expandedHeight: 120,
                floating: true,
                pinned: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    'Quiz Universe',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      background: Paint()
                        ..shader = AppTheme.primaryGradient.createShader(
                          const Rect.fromLTWH(0, 0, 200, 50),
                        ),
                    ),
                  ),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: AppTheme.primaryGradient,
                    ),
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined),
                    onPressed: () {},
                  ).animate().fadeIn().slideX(),
                  IconButton(
                    icon: const Icon(Icons.person_outline),
                    onPressed: () {},
                  ).animate().fadeIn().slideX(),
                ],
              ),

              // User Stats Section
              SliverToBoxAdapter(
                child: _buildUserStatsSection(theme, isDark),
              ),

              // Quick Actions
              SliverToBoxAdapter(
                child: _buildQuickActionsSection(theme, isDark),
              ),

              // Quiz Modes Hub
              SliverToBoxAdapter(
                child: _buildQuizModesHub(theme, isDark),
              ),

              // Live Events
              SliverToBoxAdapter(
                child: _buildLiveEventsSection(theme, isDark),
              ),

              // Friends Activity
              SliverToBoxAdapter(
                child: _buildFriendsActivitySection(theme, isDark),
              ),

              // Bottom Padding
              const SliverToBoxAdapter(
                child: SizedBox(height: 100),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserStatsSection(ThemeData theme, bool isDark) {
    return Container(
      margin: const EdgeInsets.all(AppTheme.spacingM),
      padding: const EdgeInsets.all(AppTheme.spacingL),
      decoration: AppTheme.neomorphicDecoration(
        isDark: isDark,
        elevation: 12,
        borderRadius: AppTheme.radiusXL,
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Profile Avatar
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppTheme.primaryGradient,
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryPurple.withOpacity(0.3),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.person,
                  size: 40,
                  color: Colors.white,
                ),
              )
                  .animate(onPlay: (controller) => controller.repeat())
                  .shimmer(duration: 3.seconds),

              const SizedBox(width: AppTheme.spacingL),

              // User Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back, Quiz Master!',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppTheme.spacingS),
                    Text(
                      'Level 42 • 1,337 XP',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppTheme.spacingL),

          // Stats Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem(
                theme,
                'Streak',
                '7 days',
                Icons.local_fire_department,
                AppTheme.primaryOrange,
              ),
              _buildStatItem(
                theme,
                'Accuracy',
                '89%',
                Icons.track_changes,
                AppTheme.primaryGreen,
              ),
              _buildStatItem(
                theme,
                'Rank',
                '#42',
                Icons.emoji_events,
                AppTheme.primaryPurple,
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.3);
  }

  Widget _buildStatItem(
    ThemeData theme,
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(AppTheme.spacingM),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppTheme.radiusL),
          ),
          child: Icon(
            icon,
            color: color,
            size: 24,
          ),
        ),
        const SizedBox(height: AppTheme.spacingS),
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildQuickActionsSection(ThemeData theme, bool isDark) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppTheme.spacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Actions',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppTheme.spacingM),
          Row(
            children: [
              Expanded(
                child: _buildQuickActionCard(
                  theme,
                  isDark,
                  'Lightning Round',
                  '60-second blitz',
                  Icons.flash_on,
                  AppTheme.primaryOrange,
                  () => Navigator.pushNamed(context, '/lightning-round'),
                ),
              ),
              const SizedBox(width: AppTheme.spacingM),
              Expanded(
                child: _buildQuickActionCard(
                  theme,
                  isDark,
                  'Daily Challenge',
                  'New questions daily',
                  Icons.calendar_today,
                  AppTheme.primaryGreen,
                  () {},
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.3, delay: 200.ms);
  }

  Widget _buildQuickActionCard(
    ThemeData theme,
    bool isDark,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppTheme.spacingL),
        decoration: AppTheme.glassmorphismDecoration(
          isDark: isDark,
          borderRadius: AppTheme.radiusL,
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(AppTheme.spacingM),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(AppTheme.radiusM),
              ),
              child: Icon(
                icon,
                color: color,
                size: 32,
              ),
            ),
            const SizedBox(height: AppTheme.spacingM),
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppTheme.spacingXS),
            Text(
              subtitle,
              style: theme.textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    ).animate().scale(duration: 200.ms);
  }

  Widget _buildQuizModesHub(ThemeData theme, bool isDark) {
    final quizModes = [
      {
        'title': '⚡ Lightning Rounds',
        'subtitle': '60-second challenges',
        'icon': Icons.flash_on,
        'color': AppTheme.primaryOrange,
        'route': '/lightning-round',
      },
      {
        'title': '🧭 Adventure Mode',
        'subtitle': 'Story-driven quests',
        'icon': Icons.explore,
        'color': AppTheme.primaryGreen,
        'route': '/adventure-mode',
      },
      {
        'title': '🏆 Tournament Arena',
        'subtitle': 'Competitive battles',
        'icon': Icons.emoji_events,
        'color': AppTheme.primaryPurple,
        'route': '/tournament-arena',
      },
      {
        'title': '📚 Study Mode',
        'subtitle': 'Educational focus',
        'icon': Icons.school,
        'color': AppTheme.primaryBlue,
        'route': '/study-mode',
      },
      {
        'title': '🎭 Creative Mode',
        'subtitle': 'User-generated content',
        'icon': Icons.create,
        'color': AppTheme.primaryPink,
        'route': '/creative-mode',
      },
      {
        'title': '🤖 AI Challenge',
        'subtitle': 'Battle the AI',
        'icon': Icons.smart_toy,
        'color': AppTheme.primaryRed,
        'route': '/ai-challenge',
      },
    ];

    return Container(
      margin: const EdgeInsets.all(AppTheme.spacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quiz Modes Hub',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppTheme.spacingM),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: AppTheme.spacingM,
              mainAxisSpacing: AppTheme.spacingM,
              childAspectRatio: 1.2,
            ),
            itemCount: quizModes.length,
            itemBuilder: (context, index) {
              final mode = quizModes[index];
              return _buildQuizModeCard(
                theme,
                isDark,
                mode['title'] as String,
                mode['subtitle'] as String,
                mode['icon'] as IconData,
                mode['color'] as Color,
                mode['route'] as String,
              );
            },
          ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.3, delay: 400.ms);
  }

  Widget _buildQuizModeCard(
    ThemeData theme,
    bool isDark,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    String route,
  ) {
    return GestureDetector(
      onTap: () {
        // Navigate to quiz mode
        if (route == '/lightning-round') {
          Navigator.pushNamed(context, '/lightning-round');
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('$title coming soon!'),
              backgroundColor: color,
            ),
          );
        }
      },
      child: Container(
        decoration: AppTheme.neomorphicDecoration(
          isDark: isDark,
          elevation: 8,
          borderRadius: AppTheme.radiusL,
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppTheme.radiusL),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withOpacity(0.1),
                color.withOpacity(0.05),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppTheme.spacingL),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(AppTheme.spacingM),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(AppTheme.radiusM),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 24,
                  ),
                ),
                const SizedBox(height: AppTheme.spacingS),
                Text(
                  title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppTheme.spacingXS),
                Text(
                  subtitle,
                  style: theme.textTheme.bodySmall,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate().scale(duration: 200.ms);
  }

  Widget _buildLiveEventsSection(ThemeData theme, bool isDark) {
    return Container(
      margin: const EdgeInsets.all(AppTheme.spacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '🎪 Live Events',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacingM,
                  vertical: AppTheme.spacingS,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.primaryRed.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(AppTheme.radiusM),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppTheme.primaryRed,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: AppTheme.spacingS),
                    Text(
                      'LIVE',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppTheme.primaryRed,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingM),
          SizedBox(
            height: 200,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildLiveEventCard(
                  theme,
                  isDark,
                  'Daily Quiz Show',
                  'Join 1,234 players',
                  'assets/animations/quiz_show.json',
                  AppTheme.primaryPurple,
                ),
                _buildLiveEventCard(
                  theme,
                  isDark,
                  'Celebrity Challenge',
                  'Special guest host',
                  'assets/animations/celebrity.json',
                  AppTheme.primaryOrange,
                ),
                _buildLiveEventCard(
                  theme,
                  isDark,
                  'Tournament Finals',
                  'Grand prize: \$10,000',
                  'assets/animations/tournament.json',
                  AppTheme.primaryGreen,
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.3, delay: 600.ms);
  }

  Widget _buildLiveEventCard(
    ThemeData theme,
    bool isDark,
    String title,
    String subtitle,
    String animationPath,
    Color color,
  ) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: AppTheme.spacingM),
      decoration: AppTheme.glassmorphismDecoration(
        isDark: isDark,
        borderRadius: AppTheme.radiusL,
      ),
      child: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppTheme.radiusL),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    color.withOpacity(0.3),
                    color.withOpacity(0.1),
                  ],
                ),
              ),
              child: Center(
                child: Lottie.asset(
                  animationPath,
                  width: 100,
                  height: 100,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.all(AppTheme.spacingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppTheme.spacingXS),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFriendsActivitySection(ThemeData theme, bool isDark) {
    return Container(
      margin: const EdgeInsets.all(AppTheme.spacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '👥 Friends Activity',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppTheme.spacingM),
          Container(
            padding: const EdgeInsets.all(AppTheme.spacingL),
            decoration: AppTheme.neomorphicDecoration(
              isDark: isDark,
              elevation: 8,
              borderRadius: AppTheme.radiusL,
            ),
            child: Column(
              children: [
                _buildActivityItem(
                  theme,
                  'Sarah just won a Lightning Round!',
                  '2 minutes ago',
                  Icons.flash_on,
                  AppTheme.primaryOrange,
                ),
                const Divider(),
                _buildActivityItem(
                  theme,
                  'Mike reached Level 50',
                  '5 minutes ago',
                  Icons.trending_up,
                  AppTheme.primaryGreen,
                ),
                const Divider(),
                _buildActivityItem(
                  theme,
                  'Emma created a new quiz',
                  '10 minutes ago',
                  Icons.create,
                  AppTheme.primaryBlue,
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.3, delay: 800.ms);
  }

  Widget _buildActivityItem(
    ThemeData theme,
    String message,
    String time,
    IconData icon,
    Color color,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(AppTheme.spacingS),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppTheme.radiusS),
          ),
          child: Icon(
            icon,
            color: color,
            size: 20,
          ),
        ),
        const SizedBox(width: AppTheme.spacingM),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                message,
                style: theme.textTheme.bodyMedium,
              ),
              Text(
                time,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
