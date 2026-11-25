class GrammarQuestion {
  final String id;
  final int level;
  final int number;
  final String type;
  final String text;
  final Map<String, String> options;
  final String correctOption;
  final String explanation;
  final String competencyId;
  final String materialId;
  final int? materialLevel;
  final String materialTitle;
  final bool isReviewQuestion;
  final String sourceQuestionId;
  final String origin;
  final String reviewStatus;

  const GrammarQuestion({
    required this.id,
    required this.level,
    required this.number,
    required this.type,
    required this.text,
    required this.options,
    required this.correctOption,
    required this.explanation,
    required this.competencyId,
    required this.materialId,
    required this.materialLevel,
    required this.materialTitle,
    required this.isReviewQuestion,
    required this.sourceQuestionId,
    required this.origin,
    required this.reviewStatus,
  });

  factory GrammarQuestion.fromJson(Map<String, dynamic> json) {
    final rawOptions = Map<String, dynamic>.from(json['options'] as Map);

    return GrammarQuestion(
      id: json['id'] as String,
      level: json['level'] as int,
      number: json['number'] as int,
      type: json['type'] as String,
      text: json['text'] as String,
      options: rawOptions.map(
        (key, value) => MapEntry(key, value.toString()),
      ),
      correctOption: json['correctOption'] as String,
      explanation: json['explanation'] as String,
      competencyId: json['competencyId'] as String,
      materialId: json['materialId'] as String,
      materialLevel: json['materialLevel'] as int?,
      materialTitle: json['materialTitle'] as String,
      isReviewQuestion: json['isReviewQuestion'] as bool,
      sourceQuestionId: json['sourceQuestionId'] as String,
      origin: json['origin'] as String,
      reviewStatus: json['reviewStatus'] as String,
    );
  }
}

/// Satu jawaban pengguna. Struktur ini nantinya dapat dikirim ke backend/ML.
class GrammarAnswer {
  final String questionId;
  final String competencyId;
  final String materialId;
  final String selectedOption;
  final bool isCorrect;

  const GrammarAnswer({
    required this.questionId,
    required this.competencyId,
    required this.materialId,
    required this.selectedOption,
    required this.isCorrect,
  });

  Map<String, dynamic> toJson() => {
        'questionId': questionId,
        'competencyId': competencyId,
        'materialId': materialId,
        'selectedOption': selectedOption,
        'isCorrect': isCorrect,
      };
}
