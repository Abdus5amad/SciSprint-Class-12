import 'package:material_ui/material_ui.dart';

enum BioSubject {
  biology,
  chemistry,
  physics,
}

extension BioSubjectX on BioSubject {
  String get label => switch (this) {
        BioSubject.biology => 'Biology',
        BioSubject.chemistry => 'Chemistry',
        BioSubject.physics => 'Physics',
      };

  String get shortLabel => switch (this) {
        BioSubject.biology => 'BIO',
        BioSubject.chemistry => 'CHEM',
        BioSubject.physics => 'PHY',
      };

  String get code => switch (this) {
        BioSubject.biology => 'biology',
        BioSubject.chemistry => 'chemistry',
        BioSubject.physics => 'physics',
      };

  Color get color => switch (this) {
        BioSubject.biology => const Color(0xFF19C77A),
        BioSubject.chemistry => const Color(0xFF06B6D4),
        BioSubject.physics => const Color(0xFFA855F7),
      };

  IconData get icon => switch (this) {
        BioSubject.biology => Icons.biotech_rounded,
        BioSubject.chemistry => Icons.science_rounded,
        BioSubject.physics => Icons.bolt_rounded,
      };
}

enum DiagramType {
  photosynthesis,
  nutritionAmoeba,
  humanDigestive,
  humanRespiratory,
  humanHeart,
  nephron,
  neuron,
  reflexArc,
  humanBrain,
  flowerReproduction,
  maleReproductive,
  femaleReproductive,
  monohybridCross,
  sexDetermination,
  foodChainPyramid,
}

enum QuestionType {
  mcq,
  fillBlank,
  shortAnswer,
  conceptual,
  application,
}

enum Difficulty { easy, medium }

class BioDefinition {
  final String term;
  final String meaning;
  const BioDefinition(this.term, this.meaning);
}

class ComparisonRow {
  final String left;
  final String right;
  const ComparisonRow(this.left, this.right);
}

class ComparisonTable {
  final String title;
  final String leftHeader;
  final String rightHeader;
  final List<ComparisonRow> rows;
  const ComparisonTable({
    required this.title,
    required this.leftHeader,
    required this.rightHeader,
    required this.rows,
  });
}

class BioQuestion {
  final String id;
  final String topicId;
  final String chapterId;
  final BioSubject subject;
  final QuestionType type;
  final Difficulty difficulty;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String answer;
  final String explanation;
  final String sourceType; // EXACT_PYQ | PYQ_BASED | NCERT_PRACTICE
  final String sourceReference;
  final String verificationStatus;
  final String setId;

  const BioQuestion({
    required this.id,
    required this.topicId,
    required this.chapterId,
    this.subject = BioSubject.biology,
    required this.type,
    required this.difficulty,
    required this.prompt,
    this.options = const [],
    this.correctIndex = 0,
    required this.answer,
    required this.explanation,
    this.sourceType = 'NCERT_PRACTICE',
    this.sourceReference = 'NCERT Class 12 Syllabus',
    this.verificationStatus = 'verified_independently',
    this.setId = '',
  });

  String get sourceLabel => switch (sourceType) {
        'EXACT_PYQ' => 'EXACT PYQ',
        'PYQ_BASED' => 'PYQ-BASED',
        _ => 'NCERT PRACTICE',
      };

  String get typeLabel => switch (type) {
        QuestionType.mcq => 'MCQ',
        QuestionType.fillBlank => 'Fill in the Blank',
        QuestionType.shortAnswer => 'Short Answer',
        QuestionType.conceptual => 'Conceptual',
        QuestionType.application => 'Application',
      };

  String get difficultyLabel => difficulty == Difficulty.easy ? 'Easy' : 'Medium';

  factory BioQuestion.fromJson(
    Map<String, dynamic> json, {
    required BioSubject subject,
  }) {
    final opts = ((json['o'] as List?) ?? const []).cast<String>();
    final ansIdx = (json['a'] as num?)?.toInt() ?? 0;
    return BioQuestion(
      id: (json['id'] as String?) ?? '',
      topicId: (json['t'] as String?) ?? '',
      chapterId: (json['c'] as String?) ?? '',
      subject: subject,
      type: QuestionType.mcq,
      difficulty: (json['d'] as String?) == 'm' ? Difficulty.medium : Difficulty.easy,
      prompt: (json['q'] as String?) ?? '',
      options: opts,
      correctIndex: ansIdx,
      answer: (ansIdx >= 0 && ansIdx < opts.length) ? opts[ansIdx] : '',
      explanation: (json['e'] as String?) ?? '',
      sourceType: (json['st'] as String?) ?? 'NCERT_PRACTICE',
      sourceReference: (json['sr'] as String?) ?? 'NCERT Class 12 Syllabus',
      verificationStatus:
          (json['vs'] as String?) ?? 'verified_independently',
      setId: (json['set'] as String?) ?? '',
    );
  }
}

class BioFlashcard {
  final String id;
  final String topicId;
  final String chapterId;
  final BioSubject subject;
  final String front;
  final String back;
  final String hint;

  const BioFlashcard({
    required this.id,
    required this.topicId,
    required this.chapterId,
    this.subject = BioSubject.biology,
    required this.front,
    required this.back,
    this.hint = '',
  });
}

class BioTopic {
  final String id;
  final String chapterId;
  final BioSubject subject;
  final int number;
  final String title;
  final String intro;
  final List<String> learningObjectives;
  final List<String> quickNotes;
  final String coreConcept;
  final DiagramType? diagram;
  final String diagramCaption;
  final ComparisonTable? table;
  final List<BioDefinition> definitions;
  final List<String> terminology;
  final List<String> dailyLifeExamples;
  final List<String> examPoints;
  final List<String> commonMistakes;
  final List<BioQuestion> questions;
  final List<BioFlashcard> flashcards;
  final int estimatedMinutes;

  const BioTopic({
    required this.id,
    required this.chapterId,
    this.subject = BioSubject.biology,
    required this.number,
    required this.title,
    required this.intro,
    this.learningObjectives = const [],
    required this.quickNotes,
    required this.coreConcept,
    this.diagram,
    this.diagramCaption = '',
    this.table,
    required this.definitions,
    this.terminology = const [],
    this.dailyLifeExamples = const [],
    required this.examPoints,
    required this.commonMistakes,
    required this.questions,
    required this.flashcards,
    this.estimatedMinutes = 6,
  });
}

class BioChapter {
  final String id;
  final BioSubject subject;
  final int ncertNumber;
  final String unitLabel;
  final String title;
  final String subtitle;
  final String iconName;
  final int accentColorValue;
  final List<String> onePageSummary;
  final List<BioTopic> topics;
  final bool isFoundation;

  const BioChapter({
    required this.id,
    this.subject = BioSubject.biology,
    required this.ncertNumber,
    this.unitLabel = 'NCERT',
    required this.title,
    required this.subtitle,
    required this.iconName,
    required this.accentColorValue,
    required this.onePageSummary,
    required this.topics,
    this.isFoundation = false,
  });

  List<BioQuestion> get allQuestions =>
      topics.expand((t) => t.questions).toList(growable: false);

  List<BioFlashcard> get allFlashcards =>
      topics.expand((t) => t.flashcards).toList(growable: false);
}

class MockTestMeta {
  final String id;
  final BioSubject subject;
  final int testNumber;
  final String title;
  final String focus;
  final List<BioQuestion> questions;
  final int durationMinutes;

  const MockTestMeta({
    required this.id,
    required this.subject,
    required this.testNumber,
    required this.title,
    required this.focus,
    required this.questions,
    this.durationMinutes = 20,
  });
}

class DifferencePair {
  final BioSubject subject;
  final String title;
  final String leftHeader;
  final String rightHeader;
  final List<(String, String)> rows;
  final String chapterId;

  const DifferencePair({
    this.subject = BioSubject.biology,
    required this.title,
    required this.leftHeader,
    required this.rightHeader,
    required this.rows,
    required this.chapterId,
  });
}

class ExamQA {
  final BioSubject subject;
  final String question;
  final String answer;
  final String chapterTitle;
  final String topic;
  final String concept;
  final String examNote;
  final Difficulty difficulty;
  final bool isLongAnswer;
  final String tag;

  const ExamQA({
    this.subject = BioSubject.biology,
    required this.question,
    required this.answer,
    required this.chapterTitle,
    this.topic = '',
    this.concept = '',
    this.examNote = '',
    this.difficulty = Difficulty.medium,
    required this.isLongAnswer,
    this.tag = 'NCERT-Based Practice Question',
  });
}

class FlashcardProgress {
  final int repetitions;
  final int intervalDays;
  final double easeFactor;
  final int nextReviewEpochMs;
  final bool needsRevision;

  const FlashcardProgress({
    this.repetitions = 0,
    this.intervalDays = 0,
    this.easeFactor = 2.5,
    this.nextReviewEpochMs = 0,
    this.needsRevision = false,
  });

  bool get isMastered => repetitions >= 2 && !needsRevision;

  Map<String, dynamic> toJson() => {
        'r': repetitions,
        'i': intervalDays,
        'e': easeFactor,
        'n': nextReviewEpochMs,
        'd': needsRevision,
      };

  factory FlashcardProgress.fromJson(Map<String, dynamic> json) =>
      FlashcardProgress(
        repetitions: (json['r'] as num?)?.toInt() ?? 0,
        intervalDays: (json['i'] as num?)?.toInt() ?? 0,
        easeFactor: (json['e'] as num?)?.toDouble() ?? 2.5,
        nextReviewEpochMs: (json['n'] as num?)?.toInt() ?? 0,
        needsRevision: (json['d'] as bool?) ?? false,
      );
}

class TestResult {
  final String id;
  final String setId;
  final String title;
  final String subjectCode;
  final int totalQuestions;
  final int correct;
  final int incorrect;
  final int unattempted;
  final int score;
  final int secondsTaken;
  final DateTime completedAt;
  final List<String> weakTopicIds;

  const TestResult({
    required this.id,
    this.setId = '',
    required this.title,
    this.subjectCode = 'biology',
    required this.totalQuestions,
    required this.correct,
    required this.incorrect,
    this.unattempted = 0,
    int? score,
    required this.secondsTaken,
    required this.completedAt,
    required this.weakTopicIds,
  }) : score = score ?? (correct * 4 - incorrect);

  int get maxScore => totalQuestions * 4;

  double get accuracy =>
      totalQuestions == 0 ? 0 : (correct / totalQuestions) * 100.0;

  Map<String, dynamic> toJson() => {
        'id': id,
        'sid': setId,
        't': title,
        'sc': subjectCode,
        'n': totalQuestions,
        'c': correct,
        'w': incorrect,
        'u': unattempted,
        'mk': score,
        's': secondsTaken,
        'd': completedAt.toIso8601String(),
        'wt': weakTopicIds,
      };

  factory TestResult.fromJson(Map<String, dynamic> json) => TestResult(
        id: (json['id'] as String?) ?? '',
        setId: (json['sid'] as String?) ?? '',
        title: (json['t'] as String?) ?? 'Practice Test',
        subjectCode: (json['sc'] as String?) ?? 'biology',
        totalQuestions: (json['n'] as num?)?.toInt() ?? 0,
        correct: (json['c'] as num?)?.toInt() ?? 0,
        incorrect: (json['w'] as num?)?.toInt() ?? 0,
        unattempted: (json['u'] as num?)?.toInt() ?? 0,
        score: (json['mk'] as num?)?.toInt(),
        secondsTaken: (json['s'] as num?)?.toInt() ?? 0,
        completedAt: DateTime.tryParse((json['d'] as String?) ?? '') ??
            DateTime.now(),
        weakTopicIds: ((json['wt'] as List?) ?? []).cast<String>(),
      );
}
