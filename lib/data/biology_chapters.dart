import '../models/bio_models.dart';
import 'c12_biology_chapters.dart';
import 'c12_chemistry_chapters.dart';
import 'c12_physics_chapters.dart';
import 'ch05_life_processes.dart';
import 'ch06_control_coordination.dart';
import 'ch07_reproduction.dart';
import 'ch08_heredity.dart';
import 'ch13_our_environment.dart';

/// Preserved Class 10 NCERT Biology foundation chapters (zero content removed).
const List<BioChapter> foundationBiologyChapters = [
  BioChapter(
    id: 'ch05',
    subject: BioSubject.biology,
    ncertNumber: 5,
    unitLabel: 'Foundation · NCERT Class 10',
    title: 'Life Processes',
    subtitle: 'Nutrition, Respiration, Transportation & Excretion',
    iconName: 'favorite',
    accentColorValue: 0xFF16A36A,
    onePageSummary: [],
    topics: [],
    isFoundation: true,
  ),
];

/// Full unified curriculum: Class 12 PCB + preserved Biology foundation chapters.
final List<BioChapter> allBiologyChapters = [
  ...class12BiologyChapters,
  ..._markFoundation(const [
    ch05LifeProcesses,
    ch06ControlCoordination,
    ch07Reproduction,
    ch08Heredity,
    ch13OurEnvironment,
  ]),
];

final List<BioChapter> allChemistryChapters = List.unmodifiable(
  class12ChemistryChapters,
);

final List<BioChapter> allPhysicsChapters = List.unmodifiable(
  class12PhysicsChapters,
);

final List<BioChapter> allPcbChapters = [
  ...allBiologyChapters,
  ...allChemistryChapters,
  ...allPhysicsChapters,
];

List<BioChapter> _markFoundation(List<BioChapter> chapters) {
  return chapters
      .map((c) => BioChapter(
            id: c.id,
            subject: BioSubject.biology,
            ncertNumber: c.ncertNumber,
            unitLabel: 'Biology Foundation · Ch ${c.ncertNumber}',
            title: c.title,
            subtitle: c.subtitle,
            iconName: c.iconName,
            accentColorValue: c.accentColorValue,
            onePageSummary: c.onePageSummary,
            topics: c.topics,
            isFoundation: true,
          ))
      .toList(growable: false);
}

List<BioChapter> chaptersForSubject(BioSubject subject) => switch (subject) {
      BioSubject.biology => allBiologyChapters,
      BioSubject.chemistry => allChemistryChapters,
      BioSubject.physics => allPhysicsChapters,
    };

List<BioTopic> topicsForSubject(BioSubject subject) =>
    chaptersForSubject(subject).expand((c) => c.topics).toList(growable: false);

List<BioFlashcard> flashcardsForSubject(BioSubject subject) =>
    chaptersForSubject(subject)
        .expand((c) => c.allFlashcards)
        .toList(growable: false);

List<BioTopic> get allBiologyTopics =>
    allPcbChapters.expand((c) => c.topics).toList(growable: false);

List<BioQuestion> get allBiologyQuestions =>
    allPcbChapters.expand((c) => c.allQuestions).toList(growable: false);

List<BioFlashcard> get allBiologyFlashcards =>
    allPcbChapters.expand((c) => c.allFlashcards).toList(growable: false);

BioTopic? findTopicById(String id) {
  for (final c in allPcbChapters) {
    for (final t in c.topics) {
      if (t.id == id) return t;
    }
  }
  return null;
}

BioChapter? findChapterById(String id) {
  for (final c in allPcbChapters) {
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

/// Deterministic daily MCQ picked from authentic question bank (rotates daily).
BioQuestion getDailyPracticeQuestion() {
  final mcqs = allBiologyQuestions
      .where((q) => q.type == QuestionType.mcq && q.options.length == 4)
      .toList(growable: false);
  final now = DateTime.now();
  final daySeed = now.year * 372 + now.month * 31 + now.day;
  return mcqs[daySeed % mcqs.length];
}
