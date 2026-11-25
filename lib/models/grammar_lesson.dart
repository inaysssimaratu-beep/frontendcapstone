enum GrammarLessonStatus {
  completed,
  current,
  locked,
}

class GrammarLesson {
  final String id;
  final String title;
  final String description;
  final String icon;

  const GrammarLesson({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
  });
}