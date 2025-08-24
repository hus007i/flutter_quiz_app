import '../../domain/entities/question.dart';

class QuestionModel {
  final String id;
  final String type;
  final String prompt;
  final List<String> options;
  final int correctAnswerIndex;
  final String category;
  final int difficulty;
  final List<String> tags;
  final String? hint;
  final String? explanation;
  final QuestionMediaModel? media;
  final int? timeLimit;
  final int points;
  final String language;

  QuestionModel({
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
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'] as String,
      type: json['type'] as String,
      prompt: json['prompt'] as String,
      options: List<String>.from(json['options'] as List),
      correctAnswerIndex: json['correctAnswerIndex'] as int,
      category: json['category'] as String,
      difficulty: json['difficulty'] as int,
      tags: List<String>.from(json['tags'] as List),
      hint: json['hint'] as String?,
      explanation: json['explanation'] as String?,
      media: json['media'] != null
          ? QuestionMediaModel.fromJson(json['media'] as Map<String, dynamic>)
          : null,
      timeLimit: json['timeLimit'] as int?,
      points: json['points'] as int? ?? 10,
      language: json['language'] as String? ?? 'en',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'prompt': prompt,
      'options': options,
      'correctAnswerIndex': correctAnswerIndex,
      'category': category,
      'difficulty': difficulty,
      'tags': tags,
      'hint': hint,
      'explanation': explanation,
      'media': media?.toJson(),
      'timeLimit': timeLimit,
      'points': points,
      'language': language,
    };
  }

  QuestionType get questionType {
    switch (type) {
      case 'multipleChoice':
        return QuestionType.multipleChoice;
      case 'trueFalse':
        return QuestionType.trueFalse;
      case 'imageBased':
        return QuestionType.imageBased;
      case 'audioBased':
        return QuestionType.audioBased;
      case 'codeSnippet':
        return QuestionType.codeSnippet;
      case 'mathLaTeX':
        return QuestionType.mathLaTeX;
      default:
        return QuestionType.multipleChoice;
    }
  }

  Question toEntity() {
    return Question(
      id: id,
      type: questionType,
      prompt: prompt,
      options: options,
      correctAnswerIndex: correctAnswerIndex,
      category: category,
      difficulty: difficulty,
      tags: tags,
      hint: hint,
      explanation: explanation,
      media: media?.toEntity(),
      timeLimit: timeLimit,
      points: points,
      language: language,
    );
  }

  factory QuestionModel.fromEntity(Question question) {
    String typeString;
    switch (question.type) {
      case QuestionType.multipleChoice:
        typeString = 'multipleChoice';
        break;
      case QuestionType.trueFalse:
        typeString = 'trueFalse';
        break;
      case QuestionType.imageBased:
        typeString = 'imageBased';
        break;
      case QuestionType.audioBased:
        typeString = 'audioBased';
        break;
      case QuestionType.codeSnippet:
        typeString = 'codeSnippet';
        break;
      case QuestionType.mathLaTeX:
        typeString = 'mathLaTeX';
        break;
    }

    return QuestionModel(
      id: question.id,
      type: typeString,
      prompt: question.prompt,
      options: question.options,
      correctAnswerIndex: question.correctAnswerIndex,
      category: question.category,
      difficulty: question.difficulty,
      tags: question.tags,
      hint: question.hint,
      explanation: question.explanation,
      media: question.media != null
          ? QuestionMediaModel.fromEntity(question.media!)
          : null,
      timeLimit: question.timeLimit,
      points: question.points,
      language: question.language,
    );
  }
}

class QuestionMediaModel {
  final String? imagePath;
  final String? audioPath;
  final String? codeSnippet;
  final String? latexFormula;

  QuestionMediaModel({
    this.imagePath,
    this.audioPath,
    this.codeSnippet,
    this.latexFormula,
  });

  factory QuestionMediaModel.fromJson(Map<String, dynamic> json) {
    return QuestionMediaModel(
      imagePath: json['imagePath'] as String?,
      audioPath: json['audioPath'] as String?,
      codeSnippet: json['codeSnippet'] as String?,
      latexFormula: json['latexFormula'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'imagePath': imagePath,
      'audioPath': audioPath,
      'codeSnippet': codeSnippet,
      'latexFormula': latexFormula,
    };
  }

  QuestionMedia toEntity() {
    return QuestionMedia(
      imagePath: imagePath,
      audioPath: audioPath,
      codeSnippet: codeSnippet,
      latexFormula: latexFormula,
    );
  }

  factory QuestionMediaModel.fromEntity(QuestionMedia media) {
    return QuestionMediaModel(
      imagePath: media.imagePath,
      audioPath: media.audioPath,
      codeSnippet: media.codeSnippet,
      latexFormula: media.latexFormula,
    );
  }
}
