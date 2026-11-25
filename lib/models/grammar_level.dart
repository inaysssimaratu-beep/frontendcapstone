class GrammarLevel {
  final int number;
  final String title;
  final int materialCount;
  final int questionCount;

  const GrammarLevel({
    required this.number,
    required this.title,
    required this.materialCount,
    required this.questionCount,
  });

  String get description => '$materialCount materi · $questionCount soal';
}
