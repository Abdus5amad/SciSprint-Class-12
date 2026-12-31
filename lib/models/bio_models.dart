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

class BioQuestion {
  final String id;
  final String topicId;
  final String chapterId;
  final QuestionType type;
  final Difficulty difficulty;
  final String prompt;
  final List<String> options; // Used for MCQ (empty for text/reveal types)
  final int correctIndex; // Used for MCQ
  final String answer; // Always holds canonical answer text
  final String explanation;

  const BioQuestion({
    required this.id,
    required this.topicId,
    required this.chapterId,
    required this.type,
    required this.difficulty,
    required this.prompt,
    this.options = const [],
    this.correctIndex = 0,
    required this.answer,
    required this.explanation,
  });

  String get typeLabel => switch (type) {
        QuestionType.mcq => 'MCQ',
        QuestionType.fillBlank => 'Fill in the Blank',
        QuestionType.shortAnswer => 'Short Answer',
        QuestionType.conceptual => 'Conceptual',
        QuestionType.application => 'Application',
      };

  String get difficultyLabel => difficulty == Difficulty.easy ? 'Easy' : 'Medium';
}

class BioFlashcard {
  final String id;
  final String topicId;
  final String chapterId;
  final String front;
  final String back;
  final String hint;

  const BioFlashcard({
    required this.id,
    required this.topicId,
    required this.chapterId,
    required this.front,
    required this.back,
    this.hint = '',
  });
}

class BioTopic {
  final String id;
  final String chapterId;
  final int number;
  final String title;
  final String intro;
  final List<String> quickNotes;
  final String coreConcept;
  final DiagramType? diagram;
  final String diagramCaption;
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
    required this.number,
    required this.title,
    required this.intro,
    required this.quickNotes,
    required this.coreConcept,
    this.diagram,
    this.diagramCaption = '',
    required this.definitions,
    required this.terminology,
    required this.dailyLifeExamples,
    required this.examPoints,
    required this.commonMistakes,
    required this.questions,
    required this.flashcards,
    this.estimatedMinutes = 6,
  });
}

class BioChapter {
  final String id;
  final int ncertNumber;
  final String title;
  final String subtitle;
  final String iconName;
  final int accentColorValue;
  final List<String> onePageSummary;
  final List<BioTopic> topics;

  const BioChapter({
    required this.id,
    required this.ncertNumber,
    required this.title,
    required this.subtitle,
    required this.iconName,
    required this.accentColorValue,
    required this.onePageSummary,
    required this.topics,
  });

  List<BioQuestion> get allQuestions =>
      topics.expand((t) => t.questions).toList(growable: false);

  List<BioFlashcard> get allFlashcards =>
      topics.expand((t) => t.flashcards).toList(growable: false);
}

class DifferencePair {
  final String title;
  final String leftHeader;
  final String rightHeader;
  final List<(String, String)> rows;
  final String chapterId;

  const DifferencePair({
    required this.title,
    required this.leftHeader,
    required this.rightHeader,
    required this.rows,
    required this.chapterId,
  });
}

class ExamQA {
  final String question;
  final String answer;
  final String chapterTitle;
  final bool isLongAnswer;
  final String tag; // e.g., "Practice Question" (never fake PYQ!)

  const ExamQA({
    required this.question,
    required this.answer,
    required this.chapterTitle,
    required this.isLongAnswer,
    this.tag = 'Practice Question (NCERT Based)',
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
  final String title;
  final int totalQuestions;
  final int correct;
  final int incorrect;
  final int secondsTaken;
  final DateTime completedAt;
  final List<String> weakTopicIds;

  const TestResult({
    required this.id,
    required this.title,
    required this.totalQuestions,
    required this.correct,
    required this.incorrect,
    required this.secondsTaken,
    required this.completedAt,
    required this.weakTopicIds,
  });

  double get accuracy =>
      totalQuestions == 0 ? 0 : (correct / totalQuestions) * 100.0;

  Map<String, dynamic> toJson() => {
        'id': id,
        't': title,
        'n': totalQuestions,
        'c': correct,
        'w': incorrect,
        's': secondsTaken,
        'd': completedAt.toIso8601String(),
        'wt': weakTopicIds,
      };

  factory TestResult.fromJson(Map<String, dynamic> json) => TestResult(
        id: (json['id'] as String?) ?? '',
        title: (json['t'] as String?) ?? 'Practice Test',
        totalQuestions: (json['n'] as num?)?.toInt() ?? 0,
        correct: (json['c'] as num?)?.toInt() ?? 0,
        incorrect: (json['w'] as num?)?.toInt() ?? 0,
        secondsTaken: (json['s'] as num?)?.toInt() ?? 0,
        completedAt: DateTime.tryParse((json['d'] as String?) ?? '') ??
            DateTime.now(),
        weakTopicIds: ((json['wt'] as List?) ?? []).cast<String>(),
      );
}
