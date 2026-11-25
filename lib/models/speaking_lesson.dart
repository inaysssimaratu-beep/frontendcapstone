
class SpeakingSentence {
  final String english;
  final String indonesian;

  const SpeakingSentence({
    required this.english,
    required this.indonesian,
  });
}

class SpeakingLesson {
  final int id;
  final String title;
  final String subtitle;
  final String level;
  final int duration;
  final List<SpeakingSentence> sentences;

  const SpeakingLesson({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.level,
    required this.duration,
    required this.sentences,
  });
}
