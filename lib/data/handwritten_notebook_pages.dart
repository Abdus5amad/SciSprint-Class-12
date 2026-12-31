import '../models/bio_models.dart';
import '../widgets/bio_chem_diagrams.dart';
import 'c12_bio_handwritten_expansion.dart';
import 'c12_chem_handwritten_expansion.dart';
import 'c12_physics_handwritten_expansion.dart';
import 'exam_tools_data.dart';

enum NotebookPageKind {
  summary,
  topic,
  extra,
  diagram,
  definitions,
  formulas,
  tipsAndTricks,
  boardQa,
  flashcards,
}

class NotebookPageSpec {
  final NotebookPageKind kind;
  final String title;
  final BioTopic? topic;
  final ExtraNotebookPage? extra;
  final List<FormulaItem> formulas;
  final List<MemoryTrickItem> tricks;

  const NotebookPageSpec({
    required this.kind,
    required this.title,
    this.topic,
    this.extra,
    this.formulas = const [],
    this.tricks = const [],
  });
}

/// Builds the complete ordered list of genuinely distinct handwritten notebook
/// pages for ALL 37 Class 12 PCB chapters (13 Bio + 10 Chem + 14 Phy).
/// Used by both the reader AND chapter cards so page counts are always exact.
List<NotebookPageSpec> buildChapterNotebookPages(BioChapter ch) {
  final pages = <NotebookPageSpec>[];

  // 1. Overview & Quick Summary
  pages.add(NotebookPageSpec(kind: NotebookPageKind.summary, title: ch.title));

  // 2. Core NCERT Topics
  for (final t in ch.topics) {
    pages.add(NotebookPageSpec(
      kind: NotebookPageKind.topic,
      title: t.title,
      topic: t,
    ));
  }

  // 3. Detailed NCERT Expansion Pages (derivations, named reactions, numericals)
  final extras = switch (ch.subject) {
    BioSubject.chemistry => chemistryExtraNotebookPages[ch.id] ?? const [],
    BioSubject.physics => physicsExtraNotebookPages[ch.id] ?? const [],
    BioSubject.biology => biologyExtraNotebookPages[ch.id] ?? const [],
  };
  for (final ex in extras) {
    pages.add(NotebookPageSpec(
      kind: NotebookPageKind.extra,
      title: ex.title,
      extra: ex,
    ));
  }

  // 4. Dedicated Diagram Page (when chapter has a vector or topic diagram)
  final hasSchematic = chapterSchematicDiagram(ch.id) != null;
  final diagramTopic = ch.topics.cast<BioTopic?>().firstWhere(
        (t) => t?.diagram != null,
        orElse: () => null,
      );
  if (hasSchematic || diagramTopic != null) {
    pages.add(NotebookPageSpec(
      kind: NotebookPageKind.diagram,
      title: 'Important Diagrams & Labelling',
      topic: diagramTopic,
    ));
  }

  // 5. Definitions & Key Terminology Page
  final hasDefs = ch.topics.any((t) => t.definitions.isNotEmpty);
  if (hasDefs) {
    pages.add(const NotebookPageSpec(
      kind: NotebookPageKind.definitions,
      title: 'Important Definitions & Terms',
    ));
  }

  // 6. Formulas, Laws & Equations Page (from verified central Formula Bank)
  final chPrefix = 'Ch ${ch.ncertNumber}';
  final matchingFormulas = formulaBankItems
      .where((f) =>
          f.subject == ch.subject &&
          (f.chapter.startsWith('$chPrefix ') || f.chapter.startsWith('$chPrefix·')))
      .toList(growable: false);
  if (matchingFormulas.isNotEmpty) {
    pages.add(NotebookPageSpec(
      kind: NotebookPageKind.formulas,
      title: 'Formulas, Laws & Equations',
      formulas: matchingFormulas,
    ));
  }

  // 7. Memory Tricks, Exam Tips & Common Mistakes Page
  final matchingTricks = memoryTricksItems
      .where((m) =>
          m.subject == ch.subject &&
          (m.chapter.startsWith('$chPrefix ') || m.chapter.startsWith('$chPrefix·')))
      .toList(growable: false);
  final hasTips = ch.topics.any(
    (t) => t.examPoints.isNotEmpty || t.commonMistakes.isNotEmpty,
  );
  if (matchingTricks.isNotEmpty || hasTips) {
    pages.add(NotebookPageSpec(
      kind: NotebookPageKind.tipsAndTricks,
      title: 'Memory Tricks, Exam Tips & Mistakes',
      tricks: matchingTricks,
    ));
  }

  // 8. Board Practice Q&A Page
  if (ch.allQuestions.isNotEmpty) {
    pages.add(const NotebookPageSpec(
      kind: NotebookPageKind.boardQa,
      title: 'Important Questions & Answers',
    ));
  }

  // 9. Active Recall Flashcards & Self-Check Checklist Page
  if (ch.allFlashcards.isNotEmpty) {
    pages.add(const NotebookPageSpec(
      kind: NotebookPageKind.flashcards,
      title: 'Rapid Recall & Revision Checklist',
    ));
  }

  return pages;
}
