class AppConstants {
  // App Information
  static const String appName = 'Quiz Universe';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'The Future of Learning';
  
  // Quiz Configuration
  static const int maxQuestionsPerQuiz = 50;
  static const int minQuestionsPerQuiz = 5;
  static const int defaultTimePerQuestion = 30; // seconds
  static const int lightningRoundTime = 60; // seconds
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 400);
  static const Duration longAnimation = Duration(milliseconds: 800);
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  static const double buttonHeight = 56.0;
  
  // Storage Keys
  static const String userPrefsKey = 'user_preferences';
  static const String quizHistoryKey = 'quiz_history';
  static const String achievementsKey = 'achievements';
  static const String questionsBoxKey = 'questions';
  static const String sessionsBoxKey = 'sessions';
  static const String customQuizzesBoxKey = 'custom_quizzes';
  static const String profilesBoxKey = 'profiles';
  static const String analyticsBoxKey = 'analytics';
  static const String settingsBoxKey = 'settings';
  
  // Quiz Categories
  static const List<String> quizCategories = [
    'Science',
    'History',
    'Geography',
    'Literature',
    'Mathematics',
    'Technology',
    'Sports',
    'Entertainment',
    'Art',
    'Music',
  ];
  
  // Difficulty Levels
  static const List<String> difficultyLevels = [
    'Beginner',
    'Intermediate',
    'Advanced',
    'Expert',
    'Master',
  ];
  
  // Quiz Modes
  static const List<String> quizModes = [
    'Lightning Round',
    'Study Mode',
    'Adventure Mode',
    'Tournament',
  ];
  
  // Achievement Types
  static const List<String> achievementTypes = [
    'First Quiz',
    'Perfect Score',
    'Speed Demon',
    'Knowledge Master',
    'Social Butterfly',
    'Creator',
    'Streak Master',
    'Tournament Champion',
  ];
  
  // Social Features
  static const int maxFriends = 1000;
  static const int maxClubs = 10;
  static const int maxClubMembers = 100;
  
  // Monetization
  static const double premiumPrice = 9.99;
  static const double creatorProPrice = 19.99;
  static const double enterprisePrice = 99.99;
  
  // Analytics Events
  static const String quizStartedEvent = 'quiz_started';
  static const String quizCompletedEvent = 'quiz_completed';
  static const String achievementUnlockedEvent = 'achievement_unlocked';
  static const String socialInteractionEvent = 'social_interaction';
  static const String purchaseEvent = 'purchase';
  
  // Privacy Policy
  static const String privacyPolicyUrl = 'https://quizuniverse.com/privacy';
  static const String termsOfServiceUrl = 'https://quizuniverse.com/terms';
  static const String supportEmail = 'support@quizuniverse.com';
  
  // Feature Flags
  static const bool enableAR = true;
  static const bool enableVoiceCommands = true;
  static const bool enableAIStudyBuddy = true;
  static const bool enableMetaverse = false;
  static const bool enableNeuroAdaptive = false;
}
