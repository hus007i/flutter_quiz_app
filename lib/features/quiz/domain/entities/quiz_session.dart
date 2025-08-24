import 'question.dart';

enum QuizMode {
  lightningRound,
  studyMode,
  adventureMode,
  tournament,
  custom,
  liveShow,
  battleRoyale,
  teamBattle,
  storyMode,
  creativeMode,
  aiChallenge,
  arExperience,
  vrImmersion,
}

enum SessionStatus {
  notStarted,
  inProgress,
  paused,
  completed,
  abandoned,
  waitingForPlayers,
  spectating,
  liveStreaming,
}

enum SessionType {
  singlePlayer,
  multiplayer,
  teamBased,
  tournament,
  liveEvent,
  aiVsHuman,
  mixedReality,
}

class QuizSession {
  const QuizSession({
    required this.id,
    required this.mode,
    required this.questions,
    required this.status,
    required this.sessionType,
    this.currentQuestionIndex = 0,
    this.answers = const {},
    this.startTime,
    this.endTime,
    this.totalScore = 0,
    this.correctAnswers = 0,
    this.incorrectAnswers = 0,
    this.skippedAnswers = 0,
    this.streak = 0,
    this.maxStreak = 0,
    this.timeSpent = 0,
    this.powerUpsUsed = const {},
    this.difficulty = QuestionDifficulty.medium,
    this.category,
    this.customQuizId,
    this.players = const [],
    this.teams = const [],
    this.spectators = const [],
    this.liveViewers = 0,
    this.tournamentId,
    this.roundNumber = 1,
    this.maxRounds = 1,
    this.eliminatedPlayers = const [],
    this.winners = const [],
    this.aiOpponent,
    this.storyProgress,
    this.adventureData,
    this.performanceMetrics = const {},
    this.socialFeatures = const {},
    this.rewards = const [],
    this.achievements = const [],
    this.learningInsights = const {},
    this.accessibilitySettings = const {},
    this.metadata = const {},
  });

  final String id;
  final QuizMode mode;
  final List<Question> questions;
  final SessionStatus status;
  final SessionType sessionType;
  final int currentQuestionIndex;
  final Map<String, int> answers; // questionId -> selectedOptionIndex
  final DateTime? startTime;
  final DateTime? endTime;
  final int totalScore;
  final int correctAnswers;
  final int incorrectAnswers;
  final int skippedAnswers;
  final int streak;
  final int maxStreak;
  final int timeSpent; // in seconds
  final Map<String, int> powerUpsUsed; // powerUpType -> count
  final QuestionDifficulty difficulty;
  final String? category;
  final String? customQuizId;
  final List<Player> players;
  final List<Team> teams;
  final List<String> spectators;
  final int liveViewers;
  final String? tournamentId;
  final int roundNumber;
  final int maxRounds;
  final List<String> eliminatedPlayers;
  final List<String> winners;
  final AIOpponent? aiOpponent;
  final StoryProgress? storyProgress;
  final AdventureData? adventureData;
  final Map<String, dynamic> performanceMetrics;
  final Map<String, dynamic> socialFeatures;
  final List<Reward> rewards;
  final List<Achievement> achievements;
  final Map<String, dynamic> learningInsights;
  final Map<String, dynamic> accessibilitySettings;
  final Map<String, dynamic> metadata;

  double get accuracy {
    final totalAnswered = correctAnswers + incorrectAnswers;
    return totalAnswered > 0 ? correctAnswers / totalAnswered : 0.0;
  }

  double get completionRate {
    return questions.isNotEmpty ? answers.length / questions.length : 0.0;
  }

  Question? get currentQuestion {
    if (currentQuestionIndex >= 0 && currentQuestionIndex < questions.length) {
      return questions[currentQuestionIndex];
    }
    return null;
  }

  bool get isCompleted => status == SessionStatus.completed;
  bool get isInProgress => status == SessionStatus.inProgress;
  bool get isMultiplayer => sessionType != SessionType.singlePlayer;
  bool get isLiveEvent => sessionType == SessionType.liveEvent;
  bool get hasAI => aiOpponent != null;
  bool get isStoryMode => mode == QuizMode.storyMode;
  bool get isAdventureMode => mode == QuizMode.adventureMode;

  QuizSession copyWith({
    String? id,
    QuizMode? mode,
    List<Question>? questions,
    SessionStatus? status,
    SessionType? sessionType,
    int? currentQuestionIndex,
    Map<String, int>? answers,
    DateTime? startTime,
    DateTime? endTime,
    int? totalScore,
    int? correctAnswers,
    int? incorrectAnswers,
    int? skippedAnswers,
    int? streak,
    int? maxStreak,
    int? timeSpent,
    Map<String, int>? powerUpsUsed,
    QuestionDifficulty? difficulty,
    String? category,
    String? customQuizId,
    List<Player>? players,
    List<Team>? teams,
    List<String>? spectators,
    int? liveViewers,
    String? tournamentId,
    int? roundNumber,
    int? maxRounds,
    List<String>? eliminatedPlayers,
    List<String>? winners,
    AIOpponent? aiOpponent,
    StoryProgress? storyProgress,
    AdventureData? adventureData,
    Map<String, dynamic>? performanceMetrics,
    Map<String, dynamic>? socialFeatures,
    List<Reward>? rewards,
    List<Achievement>? achievements,
    Map<String, dynamic>? learningInsights,
    Map<String, dynamic>? accessibilitySettings,
    Map<String, dynamic>? metadata,
  }) {
    return QuizSession(
      id: id ?? this.id,
      mode: mode ?? this.mode,
      questions: questions ?? this.questions,
      status: status ?? this.status,
      sessionType: sessionType ?? this.sessionType,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      answers: answers ?? this.answers,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      totalScore: totalScore ?? this.totalScore,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      incorrectAnswers: incorrectAnswers ?? this.incorrectAnswers,
      skippedAnswers: skippedAnswers ?? this.skippedAnswers,
      streak: streak ?? this.streak,
      maxStreak: maxStreak ?? this.maxStreak,
      timeSpent: timeSpent ?? this.timeSpent,
      powerUpsUsed: powerUpsUsed ?? this.powerUpsUsed,
      difficulty: difficulty ?? this.difficulty,
      category: category ?? this.category,
      customQuizId: customQuizId ?? this.customQuizId,
      players: players ?? this.players,
      teams: teams ?? this.teams,
      spectators: spectators ?? this.spectators,
      liveViewers: liveViewers ?? this.liveViewers,
      tournamentId: tournamentId ?? this.tournamentId,
      roundNumber: roundNumber ?? this.roundNumber,
      maxRounds: maxRounds ?? this.maxRounds,
      eliminatedPlayers: eliminatedPlayers ?? this.eliminatedPlayers,
      winners: winners ?? this.winners,
      aiOpponent: aiOpponent ?? this.aiOpponent,
      storyProgress: storyProgress ?? this.storyProgress,
      adventureData: adventureData ?? this.adventureData,
      performanceMetrics: performanceMetrics ?? this.performanceMetrics,
      socialFeatures: socialFeatures ?? this.socialFeatures,
      rewards: rewards ?? this.rewards,
      achievements: achievements ?? this.achievements,
      learningInsights: learningInsights ?? this.learningInsights,
      accessibilitySettings:
          accessibilitySettings ?? this.accessibilitySettings,
      metadata: metadata ?? this.metadata,
    );
  }
}

class Player {
  const Player({
    required this.id,
    required this.name,
    required this.avatar,
    this.score = 0,
    this.correctAnswers = 0,
    this.incorrectAnswers = 0,
    this.streak = 0,
    this.maxStreak = 0,
    this.timeSpent = 0,
    this.powerUpsUsed = const {},
    this.answers = const {},
    this.teamId,
    this.isEliminated = false,
    this.isSpectator = false,
    this.performanceMetrics = const {},
    this.achievements = const [],
    this.rewards = const [],
    this.learningInsights = const {},
  });

  final String id;
  final String name;
  final String avatar;
  final int score;
  final int correctAnswers;
  final int incorrectAnswers;
  final int streak;
  final int maxStreak;
  final int timeSpent;
  final Map<String, int> powerUpsUsed;
  final Map<String, int> answers;
  final String? teamId;
  final bool isEliminated;
  final bool isSpectator;
  final Map<String, dynamic> performanceMetrics;
  final List<Achievement> achievements;
  final List<Reward> rewards;
  final Map<String, dynamic> learningInsights;

  double get accuracy {
    final totalAnswered = correctAnswers + incorrectAnswers;
    return totalAnswered > 0 ? correctAnswers / totalAnswered : 0.0;
  }
}

class Team {
  const Team({
    required this.id,
    required this.name,
    required this.color,
    required this.players,
    this.score = 0,
    this.correctAnswers = 0,
    this.incorrectAnswers = 0,
    this.streak = 0,
    this.maxStreak = 0,
    this.isEliminated = false,
    this.performanceMetrics = const {},
  });

  final String id;
  final String name;
  final String color;
  final List<String> players;
  final int score;
  final int correctAnswers;
  final int incorrectAnswers;
  final int streak;
  final int maxStreak;
  final bool isEliminated;
  final Map<String, dynamic> performanceMetrics;
}

class AIOpponent {
  const AIOpponent({
    required this.id,
    required this.name,
    required this.avatar,
    required this.difficulty,
    required this.personality,
    this.score = 0,
    this.correctAnswers = 0,
    this.incorrectAnswers = 0,
    this.streak = 0,
    this.maxStreak = 0,
    this.answers = const {},
    this.learningPattern = const {},
    this.adaptiveBehavior = const {},
  });

  final String id;
  final String name;
  final String avatar;
  final QuestionDifficulty difficulty;
  final String personality;
  final int score;
  final int correctAnswers;
  final int incorrectAnswers;
  final int streak;
  final int maxStreak;
  final Map<String, int> answers;
  final Map<String, dynamic> learningPattern;
  final Map<String, dynamic> adaptiveBehavior;
}

class StoryProgress {
  const StoryProgress({
    required this.chapterId,
    required this.chapterName,
    required this.progress,
    required this.totalChapters,
    this.currentScene,
    this.choices = const [],
    this.characterProgress = const {},
    this.worldState = const {},
  });

  final String chapterId;
  final String chapterName;
  final double progress;
  final int totalChapters;
  final String? currentScene;
  final List<String> choices;
  final Map<String, dynamic> characterProgress;
  final Map<String, dynamic> worldState;
}

class AdventureData {
  const AdventureData({
    required this.worldId,
    required this.worldName,
    required this.currentLocation,
    required this.exploredAreas,
    required this.collectedItems,
    this.characterLevel = 1,
    this.experience = 0,
    this.skills = const {},
    this.quests = const [],
    this.achievements = const [],
    this.worldState = const {},
  });

  final String worldId;
  final String worldName;
  final String currentLocation;
  final List<String> exploredAreas;
  final List<String> collectedItems;
  final int characterLevel;
  final int experience;
  final Map<String, int> skills;
  final List<String> quests;
  final List<String> achievements;
  final Map<String, dynamic> worldState;
}

class Reward {
  const Reward({
    required this.id,
    required this.type,
    required this.name,
    required this.description,
    required this.value,
    this.icon,
    this.rarity = RewardRarity.common,
    this.expiryDate,
    this.metadata = const {},
  });

  final String id;
  final RewardType type;
  final String name;
  final String description;
  final int value;
  final String? icon;
  final RewardRarity rarity;
  final DateTime? expiryDate;
  final Map<String, dynamic> metadata;
}

enum RewardType {
  coins,
  gems,
  experience,
  powerUp,
  cosmetic,
  achievement,
  certificate,
  realWorld,
}

enum RewardRarity {
  common,
  uncommon,
  rare,
  epic,
  legendary,
  mythical,
}

class Achievement {
  const Achievement({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.rarity,
    this.progress = 0,
    this.maxProgress = 1,
    this.isUnlocked = false,
    this.unlockDate,
    this.rewards = const [],
    this.metadata = const {},
  });

  final String id;
  final String name;
  final String description;
  final String icon;
  final RewardRarity rarity;
  final int progress;
  final int maxProgress;
  final bool isUnlocked;
  final DateTime? unlockDate;
  final List<Reward> rewards;
  final Map<String, dynamic> metadata;

  double get progressPercentage =>
      maxProgress > 0 ? progress / maxProgress : 0.0;
}
