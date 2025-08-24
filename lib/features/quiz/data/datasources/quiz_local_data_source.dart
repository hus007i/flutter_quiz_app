import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';

import '../models/question_model.dart';

abstract class QuizLocalDataSource {
  Future<List<QuestionModel>> getQuestions({
    String? category,
    int? difficulty,
    List<String>? tags,
    int? limit,
    String? language,
  });

  Future<QuestionModel?> getQuestionById(String id);

  Future<List<QuestionModel>> getRandomQuestions({
    required int count,
    String? category,
    int? difficulty,
    List<String>? tags,
    String? language,
  });

  Future<List<String>> getCategories();
  Future<List<String>> getTags();
  Future<List<int>> getDifficulties();
}

class QuizLocalDataSourceImpl implements QuizLocalDataSource {
  static const String _questionsEnPath = 'assets/seeds/questions_en.json';
  static const String _questionsArPath = 'assets/seeds/questions_ar.json';

  List<QuestionModel>? _cachedQuestions;
  final Random _random = Random();

  @override
  Future<List<QuestionModel>> getQuestions({
    String? category,
    int? difficulty,
    List<String>? tags,
    int? limit,
    String? language = 'en',
  }) async {
    final questions = await _loadQuestions(language);

    var filteredQuestions = questions;

    // Apply filters
    if (category != null) {
      filteredQuestions =
          filteredQuestions.where((q) => q.category == category).toList();
    }

    if (difficulty != null) {
      filteredQuestions =
          filteredQuestions.where((q) => q.difficulty == difficulty).toList();
    }

    if (tags != null && tags.isNotEmpty) {
      filteredQuestions = filteredQuestions
          .where((q) => tags.any((tag) => q.tags.contains(tag)))
          .toList();
    }

    if (limit != null && limit > 0) {
      filteredQuestions = filteredQuestions.take(limit).toList();
    }

    return filteredQuestions;
  }

  @override
  Future<QuestionModel?> getQuestionById(String id) async {
    final questions = await _loadQuestions();
    try {
      return questions.firstWhere((q) => q.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<QuestionModel>> getRandomQuestions({
    required int count,
    String? category,
    int? difficulty,
    List<String>? tags,
    String? language = 'en',
  }) async {
    final questions = await getQuestions(
      category: category,
      difficulty: difficulty,
      tags: tags,
      language: language,
    );

    if (questions.length <= count) {
      return questions;
    }

    final shuffled = List<QuestionModel>.from(questions);
    shuffled.shuffle(_random);
    return shuffled.take(count).toList();
  }

  @override
  Future<List<String>> getCategories() async {
    final questions = await _loadQuestions();
    final categories = questions.map((q) => q.category).toSet().toList();
    categories.sort();
    return categories;
  }

  @override
  Future<List<String>> getTags() async {
    final questions = await _loadQuestions();
    final tags = <String>{};
    for (final question in questions) {
      tags.addAll(question.tags);
    }
    final sortedTags = tags.toList();
    sortedTags.sort();
    return sortedTags;
  }

  @override
  Future<List<int>> getDifficulties() async {
    final questions = await _loadQuestions();
    final difficulties = questions.map((q) => q.difficulty).toSet().toList();
    difficulties.sort();
    return difficulties;
  }

  Future<List<QuestionModel>> _loadQuestions([String language = 'en']) async {
    if (_cachedQuestions != null) {
      return _cachedQuestions!;
    }

    try {
      final path = language == 'ar' ? _questionsArPath : _questionsEnPath;
      final jsonString = await rootBundle.loadString(path);
      final jsonList = json.decode(jsonString) as List<dynamic>;

      _cachedQuestions = jsonList
          .map((json) => QuestionModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return _cachedQuestions!;
    } catch (e) {
      // Return fallback questions if asset loading fails
      return _getFallbackQuestions();
    }
  }

  List<QuestionModel> _getFallbackQuestions() {
    return [
      QuestionModel(
        id: 'q_001',
        type: 'multipleChoice',
        prompt: 'What is the capital of France?',
        options: ['London', 'Berlin', 'Paris', 'Madrid'],
        correctAnswerIndex: 2,
        category: 'Geography',
        difficulty: 1,
        tags: ['capitals', 'europe'],
        language: 'en',
      ),
      QuestionModel(
        id: 'q_002',
        type: 'multipleChoice',
        prompt: 'Which planet is closest to the Sun?',
        options: ['Venus', 'Mars', 'Mercury', 'Earth'],
        correctAnswerIndex: 2,
        category: 'Science',
        difficulty: 1,
        tags: ['planets', 'solar-system'],
        language: 'en',
      ),
      QuestionModel(
        id: 'q_003',
        type: 'trueFalse',
        prompt: 'The Earth is flat.',
        options: ['True', 'False'],
        correctAnswerIndex: 1,
        category: 'Science',
        difficulty: 1,
        tags: ['earth', 'basic'],
        language: 'en',
      ),
    ];
  }
}
