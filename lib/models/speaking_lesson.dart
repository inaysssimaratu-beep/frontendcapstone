class SpeakingParagraph {
  final String text;

  const SpeakingParagraph({
    required this.text,
  });
}

class SpeakingLesson {
  final int id;
  final String title;
  final String subtitle;
  final String level;
  final int duration;
  final int wordCount;
  final List<SpeakingParagraph> paragraphs;

  const SpeakingLesson({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.level,
    required this.duration,
    required this.wordCount,
    required this.paragraphs,
  });
}
