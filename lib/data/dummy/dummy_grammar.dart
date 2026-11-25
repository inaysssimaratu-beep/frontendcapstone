
import '../../models/grammar_lesson.dart';

const List<GrammarLesson> dummyGrammarLessons = [
  GrammarLesson(
    id: 'basic_sentence',
    title: 'Basic Sentence',
    description: 'Learn the basics of English sentences.',
    icon: 'sentence',
  ),
  GrammarLesson(
    id: 'to_be',
    title: 'To Be',
    description: 'Learn how to use am, is, and are.',
    icon: 'to_be',
  ),
  GrammarLesson(
    id: 'simple_present',
    title: 'Simple Present',
    description: 'Talk about habits, routines, and general facts.',
    icon: 'present',
  ),
  GrammarLesson(
    id: 'present_continuous',
    title: 'Present Continuous',
    description: 'Talk about actions happening now.',
    icon: 'continuous',
  ),
  GrammarLesson(
    id: 'simple_past',
    title: 'Simple Past',
    description: 'Talk about actions that happened in the past.',
    icon: 'past',
  ),
  GrammarLesson(
    id: 'future_tense',
    title: 'Future Tense',
    description: 'Talk about future plans and events.',
    icon: 'future',
  ),
  GrammarLesson(
    id: 'past_continuous',
    title: 'Past Continuous',
    description: 'Talk about actions happening in the past.',
    icon: 'continuous',
  ),
  GrammarLesson(
    id: 'present_perfect',
    title: 'Present Perfect',
    description: 'Talk about experiences and past actions.',
    icon: 'present',
  ),
  GrammarLesson(
    id: 'modal_verbs',
    title: 'Modal Verbs',
    description: 'Learn how to use can, could, should, and must.',
    icon: 'to_be',
  ),
  GrammarLesson(
    id: 'comparative_superlative',
    title: 'Comparative & Superlative',
    description: 'Compare people, places, and things.',
    icon: 'future',
  ),
];

GrammarLessonStatus getGrammarLessonStatus({
  required GrammarLesson lesson,
  required List<GrammarLesson> lessons,
  required Set<String> completedIds,
}) {
  if (completedIds.contains(lesson.id)) {
    return GrammarLessonStatus.completed;
  }

  for (final item in lessons) {
    if (!completedIds.contains(item.id)) {
      return item.id == lesson.id
          ? GrammarLessonStatus.current
          : GrammarLessonStatus.locked;
    }
  }

  return GrammarLessonStatus.completed;
}
