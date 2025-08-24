enum QuestionType {
  multipleChoice,
  trueFalse,
  imageBased,
  audioBased,
  videoBased,
  codeSnippet,
  mathLaTeX,
  dragAndDrop,
  hotspot,
  voiceResponse,
  handwriting,
  gestureRecognition,
  scenarioSimulation,
  logicPuzzle,
  patternRecognition,
  augmentedReality,
  virtualReality,
}

enum QuestionDifficulty {
  beginner(1),
  easy(2),
  medium(3),
  hard(4),
  expert(5);

  const QuestionDifficulty(this.value);
  final int value;
}

enum PowerUpType {
  timeFreeze,
  fiftyFifty,
  audiencePoll,
  aiHint,
  skipQuestion,
  doublePoints,
  streakProtection,
  revealAnswer,
}

class Question {
  const Question({
    required this.id,
    required this.type,
    required this.prompt,
    required this.options,
    required this.correctAnswerIndex,
    required this.category,
    required this.difficulty,
    required this.tags,
    this.hint,
    this.explanation,
    this.media,
    this.timeLimit,
    this.points = 10,
    this.language = 'en',
    this.aiGenerated = false,
    this.creatorId,
    this.rating = 0.0,
    this.ratingCount = 0,
    this.usageCount = 0,
    this.successRate = 0.0,
    this.powerUpsAllowed = const [],
    this.learningObjectives = const [],
    this.cognitiveLoad = 1,
    this.accessibilityFeatures = const [],
    this.metadata = const {},
  });

  final String id;
  final QuestionType type;
  final String prompt;
  final List<String> options;
  final int correctAnswerIndex;
  final String category;
  final QuestionDifficulty difficulty;
  final List<String> tags;
  final String? hint;
  final String? explanation;
  final QuestionMedia? media;
  final int? timeLimit; // in seconds
  final int points;
  final String language;
  final bool aiGenerated;
  final String? creatorId;
  final double rating;
  final int ratingCount;
  final int usageCount;
  final double successRate;
  final List<PowerUpType> powerUpsAllowed;
  final List<String> learningObjectives;
  final int cognitiveLoad; // 1-5 scale
  final List<String> accessibilityFeatures;
  final Map<String, dynamic> metadata;

  @override
  List<Object?> get props => [
        id,
        type,
        prompt,
        options,
        correctAnswerIndex,
        category,
        difficulty,
        tags,
        hint,
        explanation,
        media,
        timeLimit,
        points,
        language,
        aiGenerated,
        creatorId,
        rating,
        ratingCount,
        usageCount,
        successRate,
        powerUpsAllowed,
        learningObjectives,
        cognitiveLoad,
        accessibilityFeatures,
        metadata,
      ];

  Question copyWith({
    String? id,
    QuestionType? type,
    String? prompt,
    List<String>? options,
    int? correctAnswerIndex,
    String? category,
    QuestionDifficulty? difficulty,
    List<String>? tags,
    String? hint,
    String? explanation,
    QuestionMedia? media,
    int? timeLimit,
    int? points,
    String? language,
    bool? aiGenerated,
    String? creatorId,
    double? rating,
    int? ratingCount,
    int? usageCount,
    double? successRate,
    List<PowerUpType>? powerUpsAllowed,
    List<String>? learningObjectives,
    int? cognitiveLoad,
    List<String>? accessibilityFeatures,
    Map<String, dynamic>? metadata,
  }) {
    return Question(
      id: id ?? this.id,
      type: type ?? this.type,
      prompt: prompt ?? this.prompt,
      options: options ?? this.options,
      correctAnswerIndex: correctAnswerIndex ?? this.correctAnswerIndex,
      category: category ?? this.category,
      difficulty: difficulty ?? this.difficulty,
      tags: tags ?? this.tags,
      hint: hint ?? this.hint,
      explanation: explanation ?? this.explanation,
      media: media ?? this.media,
      timeLimit: timeLimit ?? this.timeLimit,
      points: points ?? this.points,
      language: language ?? this.language,
      aiGenerated: aiGenerated ?? this.aiGenerated,
      creatorId: creatorId ?? this.creatorId,
      rating: rating ?? this.rating,
      ratingCount: ratingCount ?? this.ratingCount,
      usageCount: usageCount ?? this.usageCount,
      successRate: successRate ?? this.successRate,
      powerUpsAllowed: powerUpsAllowed ?? this.powerUpsAllowed,
      learningObjectives: learningObjectives ?? this.learningObjectives,
      cognitiveLoad: cognitiveLoad ?? this.cognitiveLoad,
      accessibilityFeatures:
          accessibilityFeatures ?? this.accessibilityFeatures,
      metadata: metadata ?? this.metadata,
    );
  }

  bool get isInteractive =>
      type == QuestionType.dragAndDrop ||
      type == QuestionType.hotspot ||
      type == QuestionType.voiceResponse ||
      type == QuestionType.handwriting ||
      type == QuestionType.gestureRecognition;

  bool get requiresMedia =>
      type == QuestionType.imageBased ||
      type == QuestionType.audioBased ||
      type == QuestionType.videoBased ||
      type == QuestionType.augmentedReality ||
      type == QuestionType.virtualReality;

  bool get isAccessible => accessibilityFeatures.isNotEmpty;
}

class QuestionMedia {
  const QuestionMedia({
    this.imagePath,
    this.audioPath,
    this.videoPath,
    this.codeSnippet,
    this.latexFormula,
    this.arModelPath,
    this.vrScenePath,
    this.hotspots = const [],
    this.dragItems = const [],
    this.gesturePattern,
    this.voiceSample,
    this.handwritingTemplate,
  });

  final String? imagePath;
  final String? audioPath;
  final String? videoPath;
  final String? codeSnippet;
  final String? latexFormula;
  final String? arModelPath;
  final String? vrScenePath;
  final List<Hotspot> hotspots;
  final List<DragItem> dragItems;
  final String? gesturePattern;
  final String? voiceSample;
  final String? handwritingTemplate;
}

class Hotspot {
  const Hotspot({
    required this.id,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
    required this.isCorrect,
    this.tooltip,
  });

  final String id;
  final double x;
  final double y;
  final double width;
  final double height;
  final bool isCorrect;
  final String? tooltip;
}

class DragItem {
  const DragItem({
    required this.id,
    required this.content,
    required this.targetZone,
    this.isCorrect = false,
  });

  final String id;
  final String content;
  final String targetZone;
  final bool isCorrect;
}
