import 'package:equatable/equatable.dart';

import '../../../../core/result/result.dart';
import '../entities/question.dart';
import '../entities/quiz_session.dart';

abstract class QuizRepository extends Equatable {
  const QuizRepository();

  // Question operations
  Future<Result<List<Question>>> getQuestions({
    String? category,
    int? difficulty,
    List<String>? tags,
    int? limit,
    String? language,
  });

  Future<Result<Question>> getQuestionById(String id);

  Future<Result<List<Question>>> getRandomQuestions({
    required int count,
    String? category,
    int? difficulty,
    List<String>? tags,
    String? language,
  });

  Future<Result<List<String>>> getCategories();
  Future<Result<List<String>>> getTags();
  Future<Result<List<int>>> getDifficulties();

  // Session operations
  Future<Result<QuizSession>> createSession({
    required QuizMode mode,
    required List<Question> questions,
    int? difficulty,
    String? category,
    String? customQuizId,
  });

  Future<Result<QuizSession>> getSessionById(String id);
  Future<Result<List<QuizSession>>> getSessions({
    QuizMode? mode,
    SessionStatus? status,
    int? limit,
  });

  Future<Result<QuizSession>> updateSession(QuizSession session);
  Future<Result<void>> deleteSession(String id);

  // Answer operations
  Future<Result<bool>> submitAnswer({
    required String sessionId,
    required String questionId,
    required int selectedOptionIndex,
    int? timeSpent,
  });

  Future<Result<QuizSession>> completeSession(String sessionId);

  // Study mode operations
  Future<Result<List<Question>>> getDueQuestions({
    required String userId,
    int? limit,
  });

  Future<Result<void>> updateSpacedRepetition({
    required String userId,
    required String questionId,
    required int quality, // 0-5 scale
  });

  // Custom quiz operations
  Future<Result<String>> saveCustomQuiz({
    required String title,
    required String description,
    required List<Question> questions,
    required String creatorId,
  });

  Future<Result<List<Map<String, dynamic>>>> getCustomQuizzes({
    String? creatorId,
    int? limit,
  });

  Future<Result<void>> deleteCustomQuiz(String quizId);

  // Analytics operations
  Future<Result<Map<String, dynamic>>> getAnalytics({
    required String userId,
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<Result<void>> saveAnalytics({
    required String userId,
    required Map<String, dynamic> data,
  });
}
