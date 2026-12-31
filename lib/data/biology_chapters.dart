import '../models/bio_models.dart';
import 'c12_biology_chapters.dart';
import 'c12_biology_extra.dart';
import 'c12_chemistry_chapters.dart';
import 'c12_chemistry_extra.dart';
import 'c12_physics_chapters.dart';
import 'c12_physics_extra.dart';
import 'extra_flashcards.dart';

/// Central validated Class 12 CBSE / NCERT rationalised PCB curriculum catalogue.
/// Biology: 13 chapters · Chemistry: 10 chapters · Physics: 14 chapters.
final List<BioChapter> allBiologyChapters = List.unmodifiable(
  [...class12BiologyChapters, ...class12BiologyExtraChapters]
    ..sort((a, b) => a.ncertNumber.compareTo(b.ncertNumber)),
);

final List<BioChapter> allChemistryChapters = List.unmodifiable(
  [...class12ChemistryChapters, ...class12ChemistryExtraChapters]
    ..sort((a, b) => a.ncertNumber.compareTo(b.ncertNumber)),
);

final List<BioChapter> allPhysicsChapters = List.unmodifiable(
  [...class12PhysicsChapters, ...class12PhysicsExtraChapters]
    ..sort((a, b) => a.ncertNumber.compareTo(b.ncertNumber)),
);

final List<BioChapter> allPcbChapters = List.unmodifiable([
  ...allBiologyChapters,
  ...allChemistryChapters,
  ...allPhysicsChapters,
]);

List<BioChapter> chaptersForSubject(BioSubject subject) => switch (subject) {
      BioSubject.biology => allBiologyChapters,
      BioSubject.chemistry => allChemistryChapters,
      BioSubject.physics => allPhysicsChapters,
    };

List<BioTopic> topicsForSubject(BioSubject subject) =>
    chaptersForSubject(subject).expand((c) => c.topics).toList(growable: false);

List<BioFlashcard> flashcardsForSubject(BioSubject subject) => List.unmodifiable([
      ...chaptersForSubject(subject).expand((c) => c.allFlashcards),
      ...extraPcbFlashcards.where((fc) => fc.subject == subject),
    ]);

List<BioTopic> get allBiologyTopics =>
    allPcbChapters.expand((c) => c.topics).toList(growable: false);

List<BioQuestion> get allBiologyQuestions =>
    allPcbChapters.expand((c) => c.allQuestions).toList(growable: false);

List<BioFlashcard> get allBiologyFlashcards => List.unmodifiable([
      ...allPcbChapters.expand((c) => c.allFlashcards),
      ...extraPcbFlashcards,
    ]);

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

/// Deterministic daily MCQ picked exclusively from Class 12 PCB questions.
BioQuestion getDailyPracticeQuestion() {
  final mcqs = allBiologyQuestions
      .where((q) => q.type == QuestionType.mcq && q.options.length == 4)
      .toList(growable: false);
  final now = DateTime.now();
  final daySeed = now.year * 372 + now.month * 31 + now.day;
  return mcqs[daySeed % mcqs.length];
}
