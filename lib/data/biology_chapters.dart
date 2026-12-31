import '../models/bio_models.dart';
import 'ch05_life_processes.dart';
import 'ch06_control_coordination.dart';
import 'ch07_reproduction.dart';
import 'ch08_heredity.dart';
import 'ch13_our_environment.dart';

/// Current rationalised NCERT Class 10 Science Biology chapters:
/// Ch 5 (Life Processes), Ch 6 (Control & Coordination),
/// Ch 7 (How do Organisms Reproduce?), Ch 8 (Heredity), Ch 13 (Our Environment).
const List<BioChapter> allBiologyChapters = [
  ch05LifeProcesses,
  ch06ControlCoordination,
  ch07Reproduction,
  ch08Heredity,
  ch13OurEnvironment,
];

List<BioTopic> get allBiologyTopics =>
    allBiologyChapters.expand((c) => c.topics).toList(growable: false);

List<BioQuestion> get allBiologyQuestions =>
    allBiologyChapters.expand((c) => c.allQuestions).toList(growable: false);

List<BioFlashcard> get allBiologyFlashcards =>
    allBiologyChapters.expand((c) => c.allFlashcards).toList(growable: false);

BioTopic? findTopicById(String id) {
  for (final c in allBiologyChapters) {
    for (final t in c.topics) {
      if (t.id == id) return t;
    }
  }
  return null;
}

BioChapter? findChapterById(String id) {
  for (final c in allBiologyChapters) {
    if (c.id == id) return c;
  }
  return null;
}

BioQuestion? findQuestionById(String id) {
  for (final q in allBiologyQuestions) {
    if (q.id == id) return q;
  }
  return null;
}
