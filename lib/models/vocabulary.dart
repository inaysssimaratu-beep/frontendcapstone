class Vocabulary {
  final int id;
  final int categoryId;
  final String word;
  final String translation;
  final String pronunciation;
  final String example;
  final String partOfSpeech;

  const Vocabulary({
    required this.id,
    required this.categoryId,
    required this.word,
    required this.translation,
    required this.pronunciation,
    required this.example,
    this.partOfSpeech = 'noun',
  });
}