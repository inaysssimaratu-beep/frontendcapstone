class GrammarMaterial {
  final String id;
  final int level;
  final String title;
  final String competencyId;
  final String topic;
  final String introduction;
  final List<String> keyPoints;
  final List<String> examples;
  final List<GrammarCommonMistake> commonMistakes;
  final String toeflTips;

  const GrammarMaterial({
    required this.id,
    required this.level,
    required this.title,
    required this.competencyId,
    required this.topic,
    required this.introduction,
    required this.keyPoints,
    required this.examples,
    required this.commonMistakes,
    required this.toeflTips,
  });

  factory GrammarMaterial.fromJson(Map<String, dynamic> json) {
    return GrammarMaterial(
      id: json['id'] as String,
      level: json['level'] as int,
      title: json['title'] as String,
      competencyId: json['competencyId'] as String,
      topic: json['topic'] as String,
      introduction: json['introduction'] as String,
      keyPoints: List<String>.from(json['keyPoints'] as List),
      examples: List<String>.from(json['examples'] as List),
      commonMistakes: (json['commonMistakes'] as List)
          .map((item) => GrammarCommonMistake.fromJson(
                Map<String, dynamic>.from(item as Map),
              ))
          .toList(),
      toeflTips: json['toeflTips'] as String,
    );
  }
}

class GrammarCommonMistake {
  final String incorrect;
  final String correct;

  const GrammarCommonMistake({
    required this.incorrect,
    required this.correct,
  });

  factory GrammarCommonMistake.fromJson(Map<String, dynamic> json) {
    return GrammarCommonMistake(
      incorrect: json['incorrect'] as String? ?? '',
      correct: json['correct'] as String? ?? '',
    );
  }
}
